#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
《钢铁萌心》（Adorable Heart）脚本化条件与效果 全量扫描与本地检索工具
零第三方依赖（仅 Python 3 标准库），支持 Windows GBK/UTF-8 终端无乱码输出。

常用示例：
  python 工具/ai脚本速查表/query_scripted.py --rebuild
  python 工具/ai脚本速查表/query_scripted.py --search 顺从度 造核
  python 工具/ai脚本速查表/query_scripted.py --global --domain economy_ubs
  python 工具/ai脚本速查表/query_scripted.py --tag WUH
  python 工具/ai脚本速查表/query_scripted.py --tag DEN
  python 工具/ai脚本速查表/query_scripted.py --show adorable_heart_prompt_alert_operation
  python 工具/ai脚本速查表/query_scripted.py --dups
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any, Dict, List, Optional, Set, Tuple

# 强制 Windows / GBK 环境下标准输出与错误流采用 UTF-8（无法编码字符安全替换，避免 UnicodeEncodeError）
if hasattr(sys.stdout, "reconfigure"):
    try:
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    except Exception:
        pass
if hasattr(sys.stderr, "reconfigure"):
    try:
        sys.stderr.reconfigure(encoding="utf-8", errors="replace")
    except Exception:
        pass


# ==============================================================================
# 1. 常量与权威分类规则
# ==============================================================================

SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_MOD_ROOT = SCRIPT_DIR.parent.parent
INDEX_FILENAME = "scripted_index.json"
GLOBAL_MD_FILENAME = "通用全量清单.md"
TAG_MD_FILENAME = "TAG专属全量清单.md"

# 10 大通用功能域定义（与《AI脚本条件与效果检索指南.md》对齐）
DOMAINS: Dict[str, Dict[str, Any]] = {
    "territory_region": {
        "order": 1,
        "name_zh": "省份控制 / 归属 / 盟友 / 地缘大区判定",
        "keywords": "省份 州 领土 控制 拥有 归属 盟友 大区 区域 地理 欧洲 亚洲 德国 法国 俄国 巴尔干 地中海 波罗的海 斯堪的纳维亚 state territory region control owner",
    },
    "integration_core": {
        "order": 2,
        "name_zh": "顺从度造核与整合 / 抵抗系统",
        "keywords": "顺从度 造核 核心 整合 抵抗 警报 进度条 compliance core integration resistance alert",
    },
    "annex_puppet": {
        "order": 3,
        "name_zh": "命运吞并 / 释放傀儡 / 领土转交系统",
        "keywords": "命运 吞并 释放 傀儡 附庸 占领 惩罚 转交 宣称 核心 annex annexation release puppet subject transfer occupy claim",
    },
    "economy_ubs": {
        "order": 4,
        "name_zh": "UBS 银行 / 财政经济 / 经济阵营系统",
        "keywords": "银行 存款 负债 国债 财政 经济 经济阵营 扣款 印钞 赤字 收入 支出 结算 GDP UBS banknote loan load deficit economy faction wto comecon",
    },
    "ui_events_tag": {
        "order": 5,
        "name_zh": "超事件 / 右下角弹窗 / 开局欢迎 UI / 换 TAG 与音乐",
        "keywords": "超事件 弹窗 提示 右下角 欢迎 开局 介绍 新闻 换TAG 切国 重载国策树 音乐 super event prompt alert welcome window news change tag reload focus music",
    },
    "character_faction": {
        "order": 6,
        "name_zh": "人物退场与内阁 / 国家与阵营身份判定",
        "keywords": "人物 角色 死亡 退休 退场 领袖 顾问 内阁 阵营 身份 标签 妖精 精灵 战车道 伊比利亚 character dead retire role advisor leader faction tag",
    },
    "laws_tech_sp": {
        "order": 7,
        "name_zh": "法案 / 州等级 / 科技复制 / 特殊工程 / 特种兵 / 源翠石与核打击",
        "keywords": "法案 经济法 征兵法 贸易法 州等级 科技 复制 回形针 特殊工程 特种兵 伞兵 海军陆战队 源翠石 能源 魔法 核弹 核打击 law manpower trade state category tech copy paperclip special project forces originium magic nuclear",
    },
    "diplomacy_war_ai": {
        "order": 8,
        "name_zh": "外交全局门控 / 和平退盟 / AI 宣战准备与强弱判定",
        "keywords": "外交 宣战 战争 和平 白和 退盟 解体 傀儡 附庸 禁运 志愿军 强弱 军事力量 准备 军援 diplomacy war peace embargo volunteer ai attack stronger vulnerable",
    },
    "rank_buff_legacy": {
        "order": 9,
        "name_zh": "修正总览排行 / 阵营科研共享 / 原版及 R56 通用工具",
        "keywords": "修正 总览 排行 科研共享 阵营增益 原版 R56 通用 杂项 buff rank modifier tech sharing legacy",
    },
    "regional_shared": {
        "order": 10,
        "name_zh": "跨国共享区域与专题系统（南美换装 / 中国 / 北美 / 北欧 / 基沃托斯 / 中美加勒比）",
        "keywords": "跨国 共享 区域 南美 换装 衣橱 立绘 中国 北美 语种 北欧 联盟 基沃托斯 中美 加勒比 wardrobe portrait china north america nordic kivotos acuba",
    },
}

REGION_LABELS: Dict[str, str] = {
    "SOUTH_AMERICA": "南美多国领袖/副领袖换装系统（AH_SA_portrait_wardrobe）",
    "CHINA": "中国区多国通用系统（china_scripted_triggers）",
    "NORTH_AMERICA": "北美多国语种顺从度造核系统（NA_scripted_*）",
    "NORDIC": "北欧联盟跨国共享系统（NORDIC_*）",
    "KIVOTOS": "基沃托斯多学园共享系统（kivotos_*）",
    "ACUBA": "中美/加勒比共享系统（ACUBA_*，注意与 NORDIC 重名覆盖）",
}

# 全局系统文件（所有条目均为 global）
GLOBAL_TRIGGER_FILES: Set[str] = {
    "00_scripted_triggers.txt",
    "_region_scripted_triggers.txt",
    "annex_scripted_triggers.txt",
    "Generic_scripted_triggers.txt",
    "GD_territorial_mark.txt",
    "diplomacy_scripted_triggers.txt",
    "00_resistance_initiate_triggers.txt",
    "00_resistance_triggers.txt",
}

GLOBAL_EFFECT_FILES: Set[str] = {
    "00_adorable_heart_scripted_effects.txt",
    "00_scripted_effects.txt",
    "00_integration_scripted_effects.txt",
    "00_alert_scripted_effects.txt",
    "adorable_heart_faction_buff.txt",
    "adorable_heart_paperclip_effect.txt",
    "adorable_heart_prompt_alert_scripted_effect.txt",
    "adorable_heart_super_event.txt",
    "AH_buff_rank_effects.txt",
    "AHM_economy_scripted_effects.txt",
    "UBS_scripted_effects.txt",
    "annex_scripted_effects.txt",
    "hidden_state_core.txt",
    "SP_scripted_effects.txt",
}

# 跨国共享区域文件（整文件归 regional，另有混合文件按条目拆分）
REGIONAL_WHOLE_FILES: Dict[str, str] = {
    "AH_SA_portrait_wardrobe_scripted_triggers.txt": "SOUTH_AMERICA",
    "AH_SA_portrait_wardrobe_scripted_effects.txt": "SOUTH_AMERICA",
    "china_scripted_triggers.txt": "CHINA",
    "NA_scripted_triggers.txt": "NORTH_AMERICA",
    "NA_scripted_effects.txt": "NORTH_AMERICA",
    "kivotos_scripted_triggers.txt": "KIVOTOS",
    "ACUBA_scripted_triggers.txt": "ACUBA",
}

# adorable_heart_scripted_effects.txt 里的通用部分
ADORABLE_HEART_GLOBAL_EFFECTS: Dict[str, str] = {
    "magicworld": "laws_tech_sp",
    "subject_state_tranfer_to_ROOT": "annex_puppet",
    "subject_state_tranfer_to_PREV": "annex_puppet",
    "change_tag_from_ROOT": "ui_events_tag",
    "change_tag_from_PREV": "ui_events_tag",
    "AI_setting_get_army_division_template": "diplomacy_war_ai",
    "AI_setting_get_army": "diplomacy_war_ai",
    "AI_setting_clr_army": "diplomacy_war_ai",
}

# 寄生在国家/区域文件中的全局通用 API（显式标出 cross_hosted_global = True）
# key: (kind, filename, item_name) -> (domain, host_tag_override_or_None, note)
CROSS_HOSTED_GLOBAL_RULES: Dict[Tuple[str, str, str], Tuple[str, Optional[str]]] = {
    # FRA_scripted_effects.txt
    ("effect", "FRA_scripted_effects.txt", "COST_800_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_500_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_400_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_300_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_200_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_150_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_100_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_50_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "COST_20_UBS_LOAD"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "WSDO_effect"): ("economy_ubs", "FRA"),
    ("effect", "FRA_scripted_effects.txt", "Build_or_add_to_third_international_westline"): ("diplomacy_war_ai", "FRA"),
    # SOV_scripted_triggers.txt
    ("trigger", "SOV_scripted_triggers.txt", "is_stronger_than_ROOT_and_not_vulnerable"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "faction_leader_is_stronger_than_ROOT_and_not_vulnerable"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "faction_leader_is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "overlord_is_stronger_than_ROOT_and_not_vulnerable"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "overlord_is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "default_attack_AI_trigger_FROM"): ("diplomacy_war_ai", "SOV"),
    ("trigger", "SOV_scripted_triggers.txt", "default_attack_AI_trigger_FROM_consider_naval_strength"): ("diplomacy_war_ai", "SOV"),
    # 各国经济阵营计算与核心接口
    ("effect", "ENG_scripted_effects.txt", "wto_effect"): ("economy_ubs", "ENG"),
    ("effect", "ENG_scripted_effects.txt", "Wto_leader_modifier_effect"): ("economy_ubs", "ENG"),
    ("effect", "SOV_scripted_effects.txt", "comecon_effect"): ("economy_ubs", "SOV"),
    ("effect", "SOV_scripted_effects.txt", "comecon_leader_modifier_effect"): ("economy_ubs", "SOV"),
    ("effect", "DVL_scripted_effects.txt", "DVL_Berlin_Economic_Agreement_effect"): ("economy_ubs", "DVL"),
    ("effect", "GER_scripted_effects.txt", "Vienna_Convention_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "Customs_Union_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "Rose_International_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "GEU_Rose_International_modifier_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "European_Community_leader_modifier_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "European_Community_effect"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "join_European_Community_economy_faction"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "found_European_Community_economy_faction"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "upgrade_European_Community_economy_faction"): ("economy_ubs", "GER"),
    ("effect", "GER_scripted_effects.txt", "sync_European_Community_faction_members"): ("economy_ubs", "GER"),
    ("effect", "CHI_scripted_effects.txt", "China_tribute_system_effect"): ("economy_ubs", "CHI"),
    ("effect", "CHI_scripted_effects.txt", "China_tribute_system_leader_modifier_effect"): ("economy_ubs", "CHI"),
    ("effect", "JAP_scripted_effects.txt", "Greater_East_Asia_Coprosperity_Sphere_effect"): ("economy_ubs", "JAP"),
    ("effect", "NFA_scripted_effects.txt", "American_Economic_Union_effect"): ("economy_ubs", "NFA"),
    ("effect", "ELF_scripted_effects.txt", "FourSeasons_effect"): ("economy_ubs", "ELF"),
    ("effect", "ROC_scripted_effects.txt", "Shanghai_Cooperation_Organization_effect"): ("economy_ubs", "ROC"),
    ("effect", "ROC_scripted_effects.txt", "Shanghai_Cooperation_Organization_leader_modifier_effect"): ("economy_ubs", "ROC"),
    ("effect", "Middle_East_scripted_effects.txt", "AH_init_ankara_agreement"): ("economy_ubs", "TUR"),
    ("effect", "Middle_East_scripted_effects.txt", "AH_join_ankara_agreement"): ("economy_ubs", "TUR"),
    ("effect", "Middle_East_scripted_effects.txt", "ankara_agreement_effect"): ("economy_ubs", "TUR"),
    ("effect", "ROP_scripted_effects.txt", "Friendship_mutual_aid_faction"): ("economy_ubs", "ROP"),
    ("effect", "ONM_scripted_effects.txt", "onm_eco_system_effect"): ("economy_ubs", "ONM"),
    ("effect", "ONM_scripted_effects.txt", "onm_eco_system_leader_modifier_effect"): ("economy_ubs", "ONM"),
    ("effect", "YSS_scripted_effects.txt", "African_Front_leader_modifier_effect"): ("economy_ubs", "YSS"),
    ("effect", "YSS_scripted_effects.txt", "African_Front_effect"): ("economy_ubs", "YSS"),
    ("effect", "YSS_scripted_effects.txt", "join_African_Front_economy_faction"): ("economy_ubs", "YSS"),
    ("effect", "YSS_scripted_effects.txt", "found_African_Front_economy_faction"): ("economy_ubs", "YSS"),
    ("effect", "YSS_scripted_effects.txt", "upgrade_African_Front_economy_faction"): ("economy_ubs", "YSS"),
    ("effect", "YSS_scripted_effects.txt", "sync_African_Front_faction_members"): ("economy_ubs", "YSS"),
    # 核打击全局 Raid 效果（寄生于 GER_scripted_effects.txt）
    ("effect", "GER_scripted_effects.txt", "bathe_in_hellfire_nuclear"): ("laws_tech_sp", "GER"),
    ("effect", "GER_scripted_effects.txt", "bathe_in_hellfire_thermonuclear"): ("laws_tech_sp", "GER"),
    # 跨国军援通用效果
    ("effect", "SOV_scripted_effects.txt", "gain_comintern_arms_aid"): ("diplomacy_war_ai", "SOV"),
    ("effect", "PRC_scripted_effects.txt", "gain_comintern_arms_aid_from_FROM"): ("diplomacy_war_ai", "PRC"),
}

# 显式跨文件 TAG 归属覆盖（避免按文件名前缀误判）
EXPLICIT_TAG_OVERRIDES: Dict[Tuple[str, str, str], Tuple[str, List[str]]] = {
    # adorable_heart_scripted_effects.txt
    ("effect", "adorable_heart_scripted_effects.txt", "kaicai_feiyong_up"): ("SAU", []),
    ("effect", "adorable_heart_scripted_effects.txt", "kaicai_feiyong_donw"): ("SAU", []),
    # NORDIC_scripted_effects.txt
    ("effect", "NORDIC_scripted_effects.txt", "gain_DVL_arms_aid"): ("DEN", ["DVL"]),
    # Middle_East_scripted_effects.txt
    ("effect", "Middle_East_scripted_effects.txt", "DEBUG_OTT"): ("OTT", []),
    # GER_scripted_triggers.txt (GER 领土判定保持 GER，仅 AUS 宣传槽归 AUS)
    ("trigger", "GER_scripted_triggers.txt", "AUS_propaganda_poster_slot_available"): ("AUS", ["GER"]),
    ("trigger", "GER_scripted_triggers.txt", "AUS_Occupied_by_foreign_countries"): ("GER", ["AUS"]),
    ("trigger", "GER_scripted_triggers.txt", "BYA_Occupied_by_foreign_countries"): ("GER", ["BAY"]),
    ("trigger", "GER_scripted_triggers.txt", "RHI_Occupied_by_foreign_countries"): ("GER", ["RHI"]),
    ("trigger", "GER_scripted_triggers.txt", "RHI_Occupied_by_FRA"): ("GER", ["RHI", "FRA"]),
    # GER_scripted_effects.txt
    ("effect", "GER_scripted_effects.txt", "AUS_set_pubilcity_slot"): ("AUS", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "AUS_clr_pubilcity_slot"): ("AUS", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "BAY_Improve_economic_situation"): ("BAY", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "BAY_Improve_political_situation"): ("BAY", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "GEU_Improve_political_situation"): ("GEU", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "clr_all_GEU_Deputy_Leader"): ("GEU", ["GER"]),
    ("effect", "GER_scripted_effects.txt", "RHI_Alleviate_Great_Depression"): ("RHI", ["GER"]),
    # SOV_scripted_effects.txt
    ("effect", "SOV_scripted_effects.txt", "POL_obtaining_the_general_of_Eltolia"): ("POL", ["SOV"]),
    # ENG_scripted_effects.txt
    ("effect", "ENG_scripted_effects.txt", "JAP_bomb_surrender"): ("JAP", ["ENG"]),
    # FRA_scripted_effects.txt
    ("effect", "FRA_scripted_effects.txt", "ALG_remove_all_ideas"): ("ALG", ["FRA"]),
    # NPT_scripted_effects.txt (伊比利亚内战子 TAG + MOR)
    ("effect", "NPT_scripted_effects.txt", "BLA_obtain_troops_civil_war"): ("BLA", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "BLA_gain_charater_from_NPT"): ("BLA", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "BLA_gain_charater_Ghiolar"): ("BLA", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "ARF_obtain_troops_civil_war"): ("ARF", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "ARF_gain_equipment_civil_war"): ("ARF", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "ARF_gain_charater_from_NPT"): ("ARF", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "ARF_imprison_Ghiolar_bandits"): ("ARF", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "ARF_pay_x_num_ubs"): ("ARF", ["NPT"]),
    ("effect", "NPT_scripted_effects.txt", "MOR_recover_country_super_event"): ("MOR", ["NPT"]),
    # WUH_scripted_effects.txt（湖广无政府重建 PRC 线，由 WUH 专属调用）
    ("effect", "WUH_scripted_effects.txt", "PRC_check_anarchy_reunification"): ("WUH", ["PRC"]),
    # PAM_scripted_effects.txt（PAM 国策调用刷 ZDW 亡灵部队）
    ("effect", "PAM_scripted_effects.txt", "ZDW_creat_unit_wl"): ("PAM", ["ZDW"]),
    # TAM_scripted_effects.txt
    ("effect", "TAM_scripted_effects.txt", "AFG_win_civwar"): ("AFG", ["TAM"]),
    # YSS_scripted_effects.txt
    ("effect", "YSS_scripted_effects.txt", "YSE_clear_arrogant_army_ideas"): ("YSE", ["YSS"]),
    # CHI_scripted_effects.txt（中国统战对日媾和）
    ("effect", "CHI_scripted_effects.txt", "JAP_peace_with_unit_font"): ("CHI", ["JAP"]),
    # CHI_scripted_triggers.txt（旧 WTT 遗留，与 Generic 重名被覆盖，归 CHI）
    ("trigger", "CHI_scripted_triggers.txt", "GER_will_support"): ("CHI", ["GER"]),
    ("trigger", "CHI_scripted_triggers.txt", "SOV_will_support"): ("CHI", ["SOV"]),
    ("trigger", "CHI_scripted_triggers.txt", "ENG_will_support"): ("CHI", ["ENG"]),
    ("trigger", "CHI_scripted_triggers.txt", "FRA_will_support"): ("CHI", ["FRA"]),
    ("trigger", "CHI_scripted_triggers.txt", "USA_will_support"): ("CHI", ["USA"]),
    ("trigger", "CHI_scripted_triggers.txt", "JAP_will_support"): ("CHI", ["JAP"]),
}

# 常用 TAG 精准中文名（兜底/修正多意识形态本地化歧义）
CURATED_TAG_NAMES: Dict[str, str] = {
    "ABY": "阿拜多斯高等学校",
    "AFG": "摩登军政府",
    "ALG": "阿斯拉",
    "ARF": "犯罪神反抗军",
    "AST": "学园都市",
    "AUS": "奥地利帝国",
    "BAL": "吉斯塔特军政府",
    "BAY": "巴伐利亚",
    "BEL": "比利时",
    "BLA": "三女神统一战线",
    "BUL": "保加利亚",
    "CAN": "晴空王国",
    "CHI": "神州帝国",
    "CON": "刚果（原版占位）",
    "CUB": "生命之树",
    "CZE": "巴哈斯公国",
    "DEN": "杜伦布国",
    "DVL": "魔导国",
    "ELF": "艾尔芙盟约",
    "ENG": "圣杯国",
    "ETH": "阿克苏姆",
    "FIN": "索米共和国",
    "FOR": "台湾行都（东南苦行山流亡）",
    "FRA": "幻想乡",
    "FRG": "齐亚德联邦",
    "GER": "德意志帝国",
    "GEU": "德意志国",
    "GRE": "黎那汐塔",
    "GXC": "桂系军阀",
    "HUN": "宝石王国",
    "ICE": "冰岛",
    "INS": "东葛朗特王国",
    "ITA": "意呆莉王国",
    "JAP": "樱花幕府",
    "JSZ": "江浙军阀",
    "KMK": "红魔馆",
    "KMS": "帝国海军部",
    "KOR": "朝鲜王国",
    "LAN": "阿斯特莱雅王国",
    "LFC": "露斯契亚远征军",
    "LHS": "野火革命军",
    "MAN": "辽满政府",
    "MGU": "魔法少女联盟",
    "MON": "安北都指挥使司",
    "MOR": "黎博利国",
    "NFA": "法兰西第二王国",
    "NGD": "远洋共和国",
    "NOR": "特恩佩斯特联邦",
    "NPT": "超次元游汐联邦（蕾伊）",
    "ONM": "平安京",
    "OTT": "奥斯曼帝国",
    "PAJ": "废墟图书馆",
    "PAL": "卡兹戴尔",
    "PAM": "莉兰迪亚王国",
    "PAN": "魂天之乡",
    "PAQ": "阿德莱希帝国",
    "PAS": "艾冯",
    "PAU": "莉兰迪亚军团",
    "PAW": "翁法罗斯",
    "PER": "晓之王国",
    "PHI": "菲律宾",
    "POL": "执念共和国",
    "PRC": "中华苏维埃共和国（中国）",
    "RAJ": "艾恩葛朗特",
    "RHI": "莱茵兰",
    "RIS": "罗德岛制药公司",
    "RJE": "真日本帝国",
    "ROC": "中华民国",
    "ROP": "艾尔孚利登王国",
    "RUS": "俄罗斯帝国",
    "SAU": "沙特阿拉伯王国",
    "SIA": "暹罗",
    "SOV": "苏联（苏维埃社会主义共和国联盟）",
    "SWE": "瑞典王国",
    "SWI": "瑞士",
    "TAM": "特雷森独立州",
    "TRB": "海尔维第亚",
    "TRY": "圣三一综合学园",
    "TUR": "土耳其联邦",
    "UKR": "乌克兰",
    "USA": "精灵圣教国",
    "WUH": "湖广（武汉镇守府）",
    "YSE": "圣杯东非干涉军",
    "YSS": "阿克苏姆-索维耶特联盟",
    "YUN": "云贵总督府辖区",
}

# 核心全局接口中文精准说明（提升中文检索命中率与清单可读性）
CURATED_SUMMARIES: Dict[str, str] = {
    # 顺从度造核与整合
    "enable_country_integration_50_compliance": "在目标国作用域调用（外层 PREV 为整合方）：开启对目标国全部核心州达50%顺从度自动造核",
    "enable_country_integration_80_compliance": "在目标国作用域调用（外层 PREV 为整合方）：开启对目标国全部核心州达80%顺从度自动造核",
    "enable_country_integration": "底层函数：在目标国作用域按 integration_threshold 开启对其全部核心州的顺从度整合造核",
    "disable_country_integration": "在目标国作用域调用（外层 PREV 为整合方）：关闭对目标国全部核心州的顺从度整合造核",
    "enable_state_integration_50_compliance": "在州作用域调用（外层 PREV 为整合方）：开启当前州达50%顺从度自动造核",
    "enable_state_integration_80_compliance": "在州作用域调用（外层 PREV 为整合方）：开启当前州达80%顺从度自动造核",
    "enable_state_integration": "底层函数：在州作用域按 integration_threshold 开启当前州顺从度整合造核",
    "disable_state_integration": "在州作用域调用（外层 PREV 为整合方）：关闭当前州的顺从度整合造核",
    "enable_state_integration_50_tooltip": "仅显示50%顺从度造核提示（Tooltip）",
    "enable_state_integration_80_tooltip": "仅显示80%顺从度造核提示（Tooltip）",
    "state_integration_tooltip": "顺从度整合造核通用提示（50%）",
    "state_integration_tooltip_80": "顺从度整合造核通用提示（80%）",
    "copy_integration_of_TARGET": "复制 target 国的全部顺从度造核权限（需前置 temp variable: target）",
    "add_state_core_upon_reaching_compliance_threshold": "顺从度达标后自动添加核心并清理整合抵抗状态（State作用域）",
    "start_state_integration_resistance": "为整合中的州启动顺从度追踪抵抗机制（State作用域）",
    "clear_state_integration_resistance": "清理州的顺从度整合追踪状态（State作用域）",
    "can_integrate_state": "判定当前州是否处于整合队列中（State作用域，检查 can_integrate_@FROM）",
    "clear_integration_alert": "清理顺从度整合进度警报弹窗",
    "update_integration_progressbar": "刷新顺从度整合进度条 UI",
    # 超事件 / 弹窗 / 开局UI / 换TAG
    "adorable_heart_fire_super_event": "触发萌心超事件弹窗与配乐（需前置设置 adorable_heart_super_event_var 编号）",
    "adorable_heart_clr_super_event_flag": "关闭超事件窗口并清除 adorable_heart_super_event_var 与显示旗标",
    "adorable_heart_fire_super_event_music": "播放当前 adorable_heart_super_event_var 对应的超事件配乐",
    "fire_super_event_note_music": "播放超事件回看记录（superevents_note_array_id）对应配乐",
    "SOV_DVL_WAR_super_event": "触发苏魔战争超事件（编号 5）",
    "adorable_heart_prompt_alert_operation": "触发右下角自定义提示弹窗（需前置数组 adorable_heart_prompt_alert_operations[^0=编号,^1~^5=参数]，可选 temp_tag/temp_tag2）",
    "adorable_heart_test": "右下角自定义提示弹窗官方调用示例/测试脚本",
    "Adorable_Heart_Welcome_Winodw_Production_Team_Announcement": "开局欢迎窗口标签页：制作组公告（注意原词拼写 Winodw）",
    "Adorable_Heart_Welcome_Winodw_Country_History": "开局欢迎窗口标签页：国家历史（注意原词拼写 Winodw）",
    "Adorable_Heart_Welcome_Winodw_Local_History": "开局欢迎窗口标签页：地区历史（注意原词拼写 Winodw）",
    "Adorable_Heart_Welcome_Winodw_World_History": "开局欢迎窗口标签页：世界背景（注意原词拼写 Winodw）",
    "Adorable_Heart_Welcome_Winodw_Route_Guide": "开局欢迎窗口标签页：路线指引（注意原词拼写 Winodw）",
    "wants_world_news": "判定玩家是否开启世界新闻弹窗（全局开关）",
    "change_tag_from_ROOT": "玩家由 ROOT 切换至当前作用域国家并重置开局欢迎界面变量",
    "change_tag_from_PREV": "玩家由 PREV 切换至当前作用域国家并重置开局欢迎界面变量",
    "reload_focus_tree": "重新加载当前国家的国策树（刷新分支/动态国策）",
    "every_country_reload_focus_tree": "全体国家重新加载国策树",
    "ah_music_start": "触发萌心自定义背景音乐播放",
    # 吞并 / 释放傀儡 / 转交
    "is_valid_annexation_state": "判定当前州是否为有效待处置吞并州（State作用域）",
    "release_targeted_tag": "命运吞并核心：释放 event_target:tag 对应傀儡国并移交领土",
    "puppet_released_tag": "将释放的 event_target:tag 设为 ROOT 傀儡并套用常规傀儡政体",
    "puppet_released_tag_and_old_govern": "将释放的 event_target:tag 设为 ROOT 傀儡并保留其旧政体与领导人",
    "subject_state_transfer_to_ROOT": "将当前州移交 ROOT：若由 ROOT/附庸/盟友控制则 transfer_state，否则仅设 owner（State作用域，拼写 transfer）",
    "subject_state_tranfer_to_ROOT": "仅当当前州归属 ROOT 附庸时直接 transfer_state_to ROOT（State作用域，注意拼写 tranfer！）",
    "subject_state_tranfer_to_PREV": "仅当当前州归属 PREV 附庸时直接 transfer_state_to PREV（State作用域，注意拼写 tranfer！）",
    "transfer_state_without_overriding_occupation": "移交州所有权但不覆盖战时控制权（注意同文件 L255/L441 重名！）",
    "check_potential_annexations": "检查并派发所有待触发的命运吞并决议/事件",
    "recheck_annexations": "延迟重检命运吞并状态",
    "recheck_annexations_immediate": "立即重检命运吞并状态",
    "occupy_tiny_country": "吞并强占惩罚（极小国：轻度稳定度/战争支持度惩罚）",
    "occupy_small_country": "吞并强占惩罚（小国）",
    "occupy_medium_country": "吞并强占惩罚（中等国）",
    "occupy_large_country": "吞并强占惩罚（大国）",
    "occupy_huge_country": "吞并强占惩罚（巨型国）",
    "occupy_massive_country": "吞并强占惩罚（超巨型国）",
    # UBS 银行与经济阵营
    "AH_UBS_fiscal_deficit": "财政赤字转负债底层函数（需前置 UBS_temp_var 应扣额；将差额计入 ubs_load 并将 ubs_save 归零）",
    "Load_list_of_economy_faction_members": "加载 FROM 所属经济阵营成员列表并按 GDP 排序",
    "generic_economy_faction_effect": "通用经济阵营成员数组、人数与 GDP 刷新",
    "AHES_compute_global_gdp": "计算全球各国 GDP、排名及各大经济阵营 GDP 占比",
    "compute_global_gdp": "刷新全球 GDP 与经济阵营收入占比入口",
    "econmic_debuff_calculation": "计算 UBS 负债率并切换对应国债负面民族精神（注意原拼写 econmic）",
    "AHES_Refresh_income_and_outcome": "完整刷新当前国家 UBS 财政收支面板与图标帧",
    "wto_effect": "刷新世界贸易组织（WTO）经济阵营成员与 GDP（跨文件寄生于 ENG）",
    "Wto_leader_modifier_effect": "刷新 WTO 经济阵营盟主动态修正（跨文件寄生于 ENG）",
    "comecon_effect": "刷新经互会（CMEA）经济阵营成员与 GDP（跨文件寄生于 SOV）",
    "comecon_leader_modifier_effect": "刷新经互会（CMEA）盟主动态修正（跨文件寄生于 SOV）",
    "DVL_Berlin_Economic_Agreement_effect": "刷新柏林经济协定经济阵营成员与 GDP（跨文件寄生于 DVL）",
    "Vienna_Convention_effect": "刷新维也纳公约经济阵营成员与 GDP（跨文件寄生于 GER）",
    "Customs_Union_effect": "刷新关税同盟经济阵营成员与 GDP（跨文件寄生于 GER）",
    "Rose_International_effect": "刷新玫瑰国际经济阵营成员与 GDP（跨文件寄生于 GER）",
    "European_Community_effect": "刷新欧共体经济阵营成员与 GDP（跨文件寄生于 GER）",
    "China_tribute_system_effect": "刷新中华朝贡体系经济阵营成员与 GDP（跨文件寄生于 CHI）",
    "China_tribute_system_leader_modifier_effect": "刷新中华朝贡体系盟主动态修正（跨文件寄生于 CHI）",
    "Greater_East_Asia_Coprosperity_Sphere_effect": "刷新大东亚共荣圈经济阵营成员与 GDP（跨文件寄生于 JAP）",
    "American_Economic_Union_effect": "刷新美洲经济联盟经济阵营成员与 GDP（跨文件寄生于 NFA）",
    "FourSeasons_effect": "刷新四季协定经济阵营成员与 GDP（跨文件寄生于 ELF）",
    "WSDO_effect": "刷新世界社会发展组织（WSDO）经济阵营成员与 GDP（跨文件寄生于 FRA）",
    "Shanghai_Cooperation_Organization_effect": "刷新上海合作组织经济阵营成员与 GDP（跨文件寄生于 ROC）",
    "Shanghai_Cooperation_Organization_leader_modifier_effect": "刷新上海合作组织盟主动态修正（跨文件寄生于 ROC）",
    "AH_init_ankara_agreement": "初始化安卡拉协定经济阵营（跨文件寄生于 Middle_East）",
    "AH_join_ankara_agreement": "加入安卡拉协定经济阵营（跨文件寄生于 Middle_East）",
    "ankara_agreement_effect": "刷新安卡拉协定经济阵营成员与 GDP（跨文件寄生于 Middle_East）",
    "Friendship_mutual_aid_faction": "刷新友好互助经济阵营成员与 GDP（跨文件寄生于 ROP）",
    "onm_eco_system_effect": "刷新平安京经济阵营成员与 GDP（跨文件寄生于 ONM）",
    "onm_eco_system_leader_modifier_effect": "刷新平安京经济阵营盟主动态修正（跨文件寄生于 ONM）",
    "African_Front_effect": "刷新非洲阵线经济阵营成员与 GDP（跨文件寄生于 YSS）",
    "African_Front_leader_modifier_effect": "刷新非洲阵线经济阵营盟主动态修正（跨文件寄生于 YSS）",
    # 人物 / 法案 / 科技 / 战争 AI
    "character_dead": "人物死亡退场（Character作用域：显示死亡提示并 retire = yes）",
    "character_retire": "人物退休退场（Character作用域：显示退休提示并 retire = yes）",
    "AH_remove_character_all_country_leader_role": "移除当前国家领导人的全部意识形态领袖角色（实为 Country 作用域！源码注释误标 character scope）",
    "kzlldy_state": "判定控制 512/278/301/279/845 五州（实为 Country 作用域！源码注释误标 State scope）",
    "this_character_remove_all_role": "移除人物全部职务角色（领导人/顾问/将领，Character作用域）",
    "remove_any_country_role_from_character": "移除人物所有国家领导人与内阁角色（Character作用域）",
    "Economy_act_level_up": "提升一级经济法案（含封顶兜底补偿）",
    "Economy_act_level_down": "降低一级经济法案",
    "Manpower_act_level_up": "提升一级征兵法案（含封顶兜底补偿）",
    "Manpower_act_level_down": "降低一级征兵法案",
    "Trade_act_level_up": "提升一级贸易法案",
    "Trade_act_level_down": "降低一级贸易法案",
    "state_category_level_up": "提升当前州类型等级一级（State作用域）",
    "state_category_level_down": "降低当前州类型等级一级（State作用域）",
    "increase_state_category_by_one_level": "按槽位梯度提升当前州类型等级一级（State作用域）",
    "reduce_state_category_by_one_level": "按槽位梯度降低当前州类型等级一级（State作用域）",
    "copy_missing_tech_TARGET": "从 target 国家复制本国缺失的全部科技（需前置 temp variable: target）",
    "copy_missing_tech_ROOT": "从 ROOT 复制本国缺失科技",
    "copy_missing_tech_PREV": "从 PREV 复制本国缺失科技",
    "copy_missing_tech_FROM": "从 FROM 复制本国缺失科技",
    "setup_decision_attack_AI": "激活 AI 对目标国的战争准备与战线集结（配合宣战决议使用）",
    "clear_decision_attack_AI": "清理 AI 对目标国的战争准备标记",
    "THIS_country_is_defender_and_ROOT_is_accacker": "设置进攻方 ROOT 与防守方 THIS 的开战预警（注意原拼写 accacker！）",
    "FROM_country_is_defender_and_ROOT_is_accacker": "设置进攻方 ROOT 与防守方 FROM 的开战预警（注意原拼写 accacker！）",
    "white_peace_with_every_enemy_country": "与所有交战敌国签订白和协议",
    "end_puppet_this": "解除当前国家的附庸/傀儡地位",
    "clear_embargo_TARGET": "解除与 target 国家的双向禁运（需前置 temp variable: target）",
    "faction_collapse_member_peace_effect": "阵营解体时强制成员停战并善后",
    "is_stronger_than_ROOT_and_not_vulnerable": "AI宣战强弱判定：目标国强于 ROOT 且未陷入危局（跨文件寄生于 SOV）",
    "default_attack_AI_trigger_FROM": "AI宣战标准门控：综合判断 FROM/盟主/宗主强弱（跨文件寄生于 SOV）",
    "Build_or_add_to_third_international_westline": "创建或加入第三国际西线阵营（跨文件寄生于 FRA）",
    "magicworld": "解锁灵装步枪科技（magic_weapons0/1）、创建“灵装突击师”编制并赠予200套强袭魔女装备",
    "bathe_in_hellfire_nuclear": "常规核打击 Raid 结算效果（跨文件寄生于 GER）",
    "bathe_in_hellfire_thermonuclear": "热核打击 Raid 结算效果（跨文件寄生于 GER）",
}


# ==============================================================================
# 2. Paradox 顶层 Scripted Block 解析器
# ==============================================================================

_CODE_COMMENT_PAT = re.compile(
    r"^(?:[{}]+|[A-Za-z0-9_@.\-]+\s*=\s*(?:\{|yes|no|\d+|\"|\[)|example|trigger\s*=|effect\s*=|limit\s*=|if\s*=|else|OR\s*=|AND\s*=|NOT\s*=)",
    re.IGNORECASE,
)


def _clean_comment_line(raw: str) -> str:
    """去除前导 # 与装饰符，过滤纯分隔线和被注释掉的 Paradox 脚本代码。"""
    s = raw.strip()
    if not s.startswith("#"):
        return ""
    s = s.strip("#").strip()
    # 过滤纯装饰分割线
    if not s or re.fullmatch(r"[-=_*~+/\\|.#\s]+", s):
        return ""
    # 过滤明显是被注释掉的脚本语句（除非含中文说明）
    if not re.search(r"[\u4e00-\u9fff]", s) and _CODE_COMMENT_PAT.match(s):
        return ""
    return s


def strip_comment_preserve_quotes(line: str) -> Tuple[str, str]:
    """拆分一行中的代码段与行尾注释（正确忽略引号内的 #）。"""
    in_quote = False
    escaped = False
    for idx, ch in enumerate(line):
        if escaped:
            escaped = False
            continue
        if ch == "\\" and in_quote:
            escaped = True
            continue
        if ch == '"':
            in_quote = not in_quote
            continue
        if ch == "#" and not in_quote:
            return line[:idx], line[idx:]
    return line, ""


def count_braces_outside_quotes(code: str) -> Tuple[int, int]:
    """统计代码段中引号外的 { 和 } 数量。"""
    in_quote = False
    escaped = False
    opens = 0
    closes = 0
    for ch in code:
        if escaped:
            escaped = False
            continue
        if ch == "\\" and in_quote:
            escaped = True
            continue
        if ch == '"':
            in_quote = not in_quote
            continue
        if not in_quote:
            if ch == "{":
                opens += 1
            elif ch == "}":
                closes += 1
    return opens, closes


def parse_scripted_file(path: Path, mod_root: Path, kind: str) -> Dict[str, Any]:
    """解析单个 scripted_triggers 或 scripted_effects 文件的所有顶层定义。"""
    raw_bytes = path.read_bytes()
    has_bom = raw_bytes.startswith(b"\xef\xbb\xbf")
    text = raw_bytes.decode("utf-8-sig", errors="replace")
    lines = text.splitlines()
    rel_path = path.relative_to(mod_root).as_posix()

    items: List[Dict[str, Any]] = []
    anomalies: List[str] = []

    depth = 0
    current: Optional[Dict[str, Any]] = None
    pending_name: Optional[Tuple[str, int, str]] = None  # 处理 name = \n { 换行写法

    header_re = re.compile(r"^\s*([A-Za-z0-9_@.\-]+)\s*=\s*\{")
    header_split_re = re.compile(r"^\s*([A-Za-z0-9_@.\-]+)\s*=\s*$")

    for line_no, raw_line in enumerate(lines, start=1):
        code, comment = strip_comment_preserve_quotes(raw_line)
        opens, closes = count_braces_outside_quotes(code)

        if depth == 0:
            if pending_name is not None:
                if code.strip().startswith("{"):
                    name, start_ln, inline_cmt = pending_name
                    pending_name = None
                    pre_cmts = _collect_pre_comments(lines, start_ln)
                    current = {
                        "name": name,
                        "start_line": start_ln,
                        "end_line": line_no,
                        "pre_comments": pre_cmts,
                        "inline_comment": inline_cmt or _clean_comment_line(comment),
                        "body_lines": [raw_line],
                    }
                    depth += opens - closes
                    if depth <= 0:
                        current["end_line"] = line_no
                        items.append(current)
                        current = None
                        depth = 0
                    continue
                elif code.strip():
                    pending_name = None

            m = header_re.match(code)
            if m:
                name = m.group(1)
                pre_cmts = _collect_pre_comments(lines, line_no)
                current = {
                    "name": name,
                    "start_line": line_no,
                    "end_line": line_no,
                    "pre_comments": pre_cmts,
                    "inline_comment": _clean_comment_line(comment),
                    "body_lines": [raw_line],
                }
                depth += opens - closes
                if depth <= 0:
                    current["end_line"] = line_no
                    items.append(current)
                    current = None
                    depth = 0
            else:
                m2 = header_split_re.match(code)
                if m2:
                    pending_name = (m2.group(1), line_no, _clean_comment_line(comment))
                elif code.strip() and (opens or closes):
                    anomalies.append(f"L{line_no}: unexpected brace at depth 0: {code.strip()[:60]}")
        else:
            assert current is not None
            current["body_lines"].append(raw_line)
            depth += opens - closes
            if depth <= 0:
                if depth < 0:
                    anomalies.append(f"L{line_no}: negative brace depth ({depth}) in {current['name']}")
                current["end_line"] = line_no
                items.append(current)
                current = None
                depth = 0

    if current is not None:
        anomalies.append(f"EOF: unclosed block {current['name']} starting at L{current['start_line']}")
        current["end_line"] = len(lines)
        items.append(current)

    return {
        "kind": kind,
        "file": path.name,
        "rel_path": rel_path,
        "size": len(raw_bytes),
        "lines": len(lines),
        "has_bom": has_bom,
        "count": len(items),
        "is_empty": len(items) == 0,
        "anomalies": anomalies,
        "raw_items": items,
    }


def _collect_pre_comments(lines: List[str], start_line: int) -> List[str]:
    """收集定义行上方紧邻的连续有效注释（向上遇到空行或代码行即停止）。"""
    collected: List[str] = []
    idx = start_line - 2  # 0-based index of line above start_line
    while idx >= 0:
        line = lines[idx]
        stripped = line.strip()
        if not stripped:
            break
        if not stripped.startswith("#"):
            break
        cleaned = _clean_comment_line(stripped)
        if cleaned:
            collected.append(cleaned)
        idx -= 1
    collected.reverse()
    return collected[:5]


def _extract_inner_comments(body_lines: List[str]) -> List[str]:
    """提取块内前 15 行的有意义注释。"""
    out: List[str] = []
    for raw in body_lines[1:16]:
        _, cmt = strip_comment_preserve_quotes(raw)
        if cmt:
            cleaned = _clean_comment_line(cmt)
            if cleaned and cleaned not in out:
                out.append(cleaned)
                if len(out) >= 3:
                    break
    return out


# ==============================================================================
# 3. 作用域推断与变量/依赖提取
# ==============================================================================

TRANSPARENT_BLOCKS: Set[str] = {
    "if", "else", "else_if", "limit", "or", "and", "not", "nand", "nor",
    "hidden_effect", "hidden_trigger", "custom_trigger_tooltip", "custom_effect_tooltip",
    "effect_tooltip", "meta_effect", "meta_trigger", "text", "switch_case",
    "count_triggers", "calc_true_if", "random", "random_list", "for_loop_effect",
    "while_loop_effect", "for_each_loop", "all_of", "any_of",
}

STATE_TOKENS: Set[str] = {
    "state", "is_core_of", "is_owned_by", "is_controlled_by", "is_claimed_by",
    "is_fully_controlled_by", "is_owned_and_controlled_by", "add_core_of", "remove_core_of",
    "add_claim_by", "remove_claim_by", "transfer_state_to", "set_state_owner_to",
    "set_state_controller_to", "set_state_flag", "has_state_flag", "clr_state_flag",
    "compliance", "resistance", "has_resistance", "start_resistance", "cancel_resistance",
    "set_state_category", "has_state_category", "add_building_construction",
    "add_extra_state_shared_building_slots", "region", "is_on_continent", "state_population",
    "set_demilitarized_zone", "owner", "controller", "is_capital", "is_coastal",
    "is_in_home_area", "set_state_name", "is_valid_annexation_state",
    "is_controlled_by_root_or_subject", "is_owned_by_root_or_subject",
    "state_is_fully_controlled_by_root_or_subject", "enable_state_integration_50_compliance",
    "enable_state_integration_80_compliance", "enable_state_integration",
    "disable_state_integration", "can_integrate_state", "is_core_or_compliance_60",
    "has_resources_amount", "add_resource", "set_building_level", "damage_building",
    "add_compliance", "add_resistance", "force_enable_resistance", "force_disable_resistance",
    "is_demilitarized_zone", "impassable", "is_island_state", "is_in_array",
}

CHARACTER_TOKENS: Set[str] = {
    "retire", "is_character", "is_country_leader", "is_unit_leader", "is_field_marshal",
    "is_corps_commander", "is_admiral", "is_advisor", "has_character_flag",
    "set_character_flag", "clr_character_flag", "set_portraits", "add_trait", "remove_trait",
    "has_trait", "promote_leader", "demote_leader", "set_nationality",
    "is_hired_as_advisor", "is_assigned", "unit_leader_event", "can_be_country_leader",
    "add_unit_leader_trait", "remove_unit_leader_trait", "set_character_name",
    "character_dead", "character_retire", "this_character_remove_all_role",
    "ah_remove_character_all_country_leader_role", "remove_any_country_role_from_character",
}

ROLE_AMBIGUOUS_TOKENS: Set[str] = {
    "add_country_leader_role", "add_advisor_role", "add_corps_commander_role",
    "add_field_marshal_role", "add_naval_commander_role",
    "remove_country_leader_role", "remove_advisor_role", "remove_unit_leader_role",
}

COUNTRY_TOKENS: Set[str] = {
    "tag", "original_tag", "has_government", "has_idea", "has_ideas", "add_ideas",
    "remove_ideas", "swap_ideas", "has_country_flag", "set_country_flag", "clr_country_flag",
    "has_completed_focus", "country_event", "has_war", "has_war_with", "is_in_faction",
    "is_faction_leader", "is_subject", "is_subject_of", "is_puppet", "overlord",
    "owns_state", "controls_state", "every_owned_state", "any_owned_state",
    "random_owned_state", "every_controlled_state", "any_controlled_state",
    "every_core_state", "any_core_state", "add_political_power", "add_stability",
    "add_war_support", "add_command_power", "add_equipment_to_stockpile",
    "add_offsite_building", "load_focus_tree", "set_cosmetic_tag", "drop_cosmetic_tag",
    "annex_country", "puppet", "release", "release_puppet", "white_peace",
    "declare_war_on", "create_wargoal", "add_to_faction", "create_faction",
    "leave_faction", "dismantle_faction", "set_politics", "add_popularity",
    "recruit_character", "retire_character", "has_character", "is_ai", "exists",
    "is_major", "num_of_factories", "has_tech", "set_technology", "add_tech_bonus",
    "set_autonomy", "diplomatic_relation", "send_equipment", "delete_unit_template_and_units",
    "division_template", "create_country_leader", "capital_scope", "has_country_leader",
    "add_dynamic_modifier", "remove_dynamic_modifier", "has_dynamic_modifier",
    "add_timed_idea", "add_opinion_modifier", "remove_opinion_modifier",
    "has_decision", "activate_decision", "activate_mission", "remove_mission",
    "complete_national_focus", "unlock_national_focus", "uncomplete_national_focus",
    "add_research_slot", "add_war_score", "is_neighbor_of", "is_ally_with",
    "is_in_faction_with", "has_guaranteed", "give_guarantee", "give_military_access",
    "has_military_access_to", "num_divisions", "has_army_manpower", "has_navy_size",
    "has_deployed_air_force_size", "is_in_coalition_with", "set_rule", "has_capitulated",
    "surrender_progress", "has_war_together_with", "has_offensive_war_with",
    "has_defensive_war_with", "set_country_leader_portrait", "has_country_leader_with_trait",
    "add_power_balance_value", "set_power_balance", "power_balance_value",
    "has_power_balance", "has_active_mission", "create_corps_commander",
    "add_named_threat", "has_full_control_of_state", "every_owned_controlled_state",
    "enable_country_integration_50_compliance", "enable_country_integration_80_compliance",
}

SCOPE_CHANGER_RE = re.compile(
    r"^(?:every_|any_|random_|owner|controller|overlord|faction_leader|capital_scope|"
    r"ROOT|FROM|PREV|event_target:|var:|[A-Z]{3}|\d+)$"
)


def infer_scope(
    name: str,
    rel_path: str,
    body_lines: List[str],
    pre_comments: List[str],
    inline_comment: str,
    inner_comments: List[str],
) -> Tuple[str, List[str]]:
    """分析入口作用域（跳过嵌套作用域切换块），并提取是否引用 ROOT/FROM/PREV。"""
    # 0. 检查显式注释标注（修正源码中已知注释与代码矛盾的条目）
    known_scope_fixes = {
        "AH_remove_character_all_country_leader_role": "country",
        "kzlldy_state": "country",
    }
    all_cmt = " ".join(pre_comments + ([inline_comment] if inline_comment else []) + inner_comments).lower()
    explicit_scope: Optional[str] = known_scope_fixes.get(name)
    if explicit_scope is None:
        if re.search(r"\bcharacter\s+scope\b|used in character scope", all_cmt):
            explicit_scope = "character"
        elif re.search(r"\bstate\s+scope\b|used in state scope", all_cmt):
            explicit_scope = "state"
        elif re.search(r"\bcountry\s+scope\b|used in country scope", all_cmt):
            explicit_scope = "country"
        elif re.search(r"\bglobal\s+scope\b", all_cmt):
            explicit_scope = "global/country"

    # 提取块内所有语句（去掉第一行头部与最后一行 }），追踪“当前是否仍在入口作用域”
    scores = Counter({"country": 0, "state": 0, "character": 0})
    scope_refs: Set[str] = set()

    # 简单栈：每个嵌套 `{` 记录该块是否保持入口作用域（bool）
    stack: List[bool] = [True]
    kv_re = re.compile(r"([A-Za-z0-9_@.\-:]+)\s*(?:=|<|>)\s*(\{)?")

    full_body = "\n".join(body_lines)
    for ref in ("ROOT", "FROM", "PREV"):
        if re.search(rf"(?<![A-Za-z0-9_]){ref}(?![A-Za-z0-9_])", full_body):
            scope_refs.add(ref)

    for idx, raw in enumerate(body_lines):
        code, _ = strip_comment_preserve_quotes(raw)
        if idx == 0:
            # 去掉顶层 `name = {`
            pos = code.find("{")
            if pos >= 0:
                code = code[pos + 1 :]
        if not code.strip():
            continue

        # 逐字符/token 扫描代码中的键值对与花括号，维持精确的入口作用域栈
        i = 0
        n = len(code)
        while i < n:
            ch = code[i]
            if ch == '"':
                # 跳过字符串
                i += 1
                while i < n:
                    if code[i] == "\\" and i + 1 < n:
                        i += 2
                    elif code[i] == '"':
                        i += 1
                        break
                    else:
                        i += 1
                continue
            if ch == "}":
                if len(stack) > 1:
                    stack.pop()
                i += 1
                continue
            if ch == "{":
                stack.append(stack[-1])
                i += 1
                continue

            m = kv_re.match(code, i)
            if m:
                key = m.group(1)
                opens_block = m.group(2) == "{"
                key_low = key.lower()
                in_entry = stack[-1]

                if in_entry:
                    if key_low in STATE_TOKENS and key_low != "is_in_array":
                        scores["state"] += 3
                    elif key_low in CHARACTER_TOKENS:
                        scores["character"] += 4
                    elif key_low in ROLE_AMBIGUOUS_TOKENS:
                        # 块内含 `character = <id>` 为 Country 作用域，否则为 Character 作用域
                        if re.search(r"\bcharacter\s*=", full_body):
                            scores["country"] += 3
                        else:
                            scores["character"] += 4
                    elif key_low in COUNTRY_TOKENS:
                        scores["country"] += 2
                    elif key_low in ("every_country", "any_country", "random_country", "news_event", "set_global_flag"):
                        # 全局可执行，往往也在 country 作用域调用
                        scores["country"] += 1

                if opens_block:
                    if in_entry and key_low in TRANSPARENT_BLOCKS:
                        stack.append(True)
                    elif in_entry and key_low in ("add_dynamic_modifier", "remove_dynamic_modifier", "has_dynamic_modifier", "set_variable", "add_to_variable", "check_variable", "set_temp_variable", "add_to_temp_variable", "add_to_array", "remove_from_array", "is_in_array"):
                        # 仅参数块，不视为新的入口语句
                        stack.append(False)
                    else:
                        stack.append(False)
                i = m.end()
                continue
            i += 1

    if explicit_scope:
        return explicit_scope, sorted(scope_refs)

    # 特殊文件名强提示
    base = rel_path.split("/")[-1]
    if base in ("_region_scripted_triggers.txt", "GD_territorial_mark.txt"):
        return "state", sorted(scope_refs)
    if base == "diplomacy_scripted_triggers.txt":
        return "country", sorted(scope_refs)
    if base == "hidden_state_core.txt":
        return "country", sorted(scope_refs)
    if base == "annex_scripted_triggers.txt":
        if name in ("is_valid_annexation_state", "is_core_of_ROOT_or_ally", "is_claimed_by_ROOT_or_ally"):
            return "state", sorted(scope_refs)
        if scores["state"] > scores["country"]:
            return "state", sorted(scope_refs)
        return "country", sorted(scope_refs)

    # 基于命名强特征兜底
    name_low = name.lower()
    if scores["character"] > 0 and scores["character"] >= scores["country"] and scores["character"] >= scores["state"]:
        return "character", sorted(scope_refs)
    if scores["state"] > 0 and scores["state"] > scores["country"] and scores["state"] >= scores["character"]:
        return "state", sorted(scope_refs)
    if scores["country"] > 0 and scores["country"] >= scores["state"]:
        return "country", sorted(scope_refs)

    # 如果块内只调变量/或包装其他函数
    if any(k in name_low for k in ("_state", "state_is_", "is_state_", "_area", "_states")):
        if not name_low.startswith(("has_", "owns_", "controls_")):
            return "state", sorted(scope_refs)
    if "character" in name_low and "recruit" not in name_low and "retire_character" not in name_low:
        return "character", sorted(scope_refs)
    return "country", sorted(scope_refs)


_META_PARAM_RE = re.compile(r"\$([A-Za-z0-9_]+)\$")
_EVENT_TARGET_RE = re.compile(r"event_target:([A-Za-z0-9_@.\-]+)")
_VAR_COLON_RE = re.compile(r"\bvar:([A-Za-z0-9_@.\-]+)")
_SET_TEMP_RE = re.compile(r"\bset_temp_variable\s*=\s*\{\s*([A-Za-z0-9_@.\-]+)")
_READ_VAR_RE = re.compile(
    r"\b(?:check_variable|has_variable)\s*=\s*\{\s*(?:var\s*=\s*)?(?:temp_var:)?([A-Za-z0-9_@.\-]+)"
)
_READ_VAR_SIMPLE_RE = re.compile(r"\bhas_variable\s*=\s*(?:temp_var:)?([A-Za-z0-9_@.\-]+)")
_WRITE_VAR_RE = re.compile(
    r"\b(?:set_variable|add_to_variable|subtract_from_variable|multiply_variable|divide_variable|clamp_variable)\s*=\s*\{\s*(?:var\s*=\s*)?([A-Za-z0-9_@.\-]+)"
)
_ARRAY_KEY_RE = re.compile(r"\barray\s*=\s*([A-Za-z0-9_@.\-]+)")
_ARRAY_OP_RE = re.compile(
    r"\b(?:add_to_array|remove_from_array|clear_array|is_in_array)\s*=\s*\{\s*(?:array\s*=\s*)?([A-Za-z0-9_@.\-]+)"
)
_ARRAY_CLEAR_SIMPLE_RE = re.compile(r"\bclear_array\s*=\s*([A-Za-z0-9_@.\-]+)")
_FLAG_CHECK_RE = re.compile(
    r"\bhas_(?:country|state|global|character)_flag\s*=\s*(?:\{\s*flag\s*=\s*)?([A-Za-z0-9_@.\-]+)"
)
_REQ_TEMP_CMT_RE = re.compile(r"(?:requires|expects?)\s+(?:a\s+)?(?:temp\s+)?variable\s+([A-Za-z0-9_]+)", re.IGNORECASE)


def extract_dependencies(body_lines: List[str], pre_comments: List[str], inline_comment: str) -> Dict[str, List[str]]:
    """提取变量/参数/event_target/数组/flag 依赖。"""
    code_lines = [strip_comment_preserve_quotes(ln)[0] for ln in body_lines]
    code_text = "\n".join(code_lines)
    cmt_text = " ".join(pre_comments + ([inline_comment] if inline_comment else []))

    params = sorted(set(_META_PARAM_RE.findall(code_text)))
    event_targets = sorted(set(_EVENT_TARGET_RE.findall(code_text)))[:12]

    temp_defined = set(_SET_TEMP_RE.findall(code_text))
    # 收集外部读入的变量（var:xxx、注释要求变量、或在未 set_temp_variable 前读取的变量）
    input_vars_set: Set[str] = set()
    for v in _REQ_TEMP_CMT_RE.findall(cmt_text):
        input_vars_set.add(v)
    for v in _VAR_COLON_RE.findall(code_text):
        base_v = v.split(".")[-1]
        if base_v not in temp_defined and v not in temp_defined:
            input_vars_set.add(v)
    for v in _READ_VAR_RE.findall(code_text):
        if v not in temp_defined and v not in ("tooltip", "value", "compare"):
            input_vars_set.add(v)
    for v in _READ_VAR_SIMPLE_RE.findall(code_text):
        if v not in temp_defined:
            input_vars_set.add(v)

    vars_written_set: Set[str] = set()
    for v in _WRITE_VAR_RE.findall(code_text):
        if v not in ("tooltip", "value", "min", "max"):
            vars_written_set.add(v)

    arrays_set: Set[str] = set()
    for a in _ARRAY_KEY_RE.findall(code_text):
        arrays_set.add(a)
    for a in _ARRAY_OP_RE.findall(code_text):
        if a not in ("value", "index"):
            arrays_set.add(a)
    for a in _ARRAY_CLEAR_SIMPLE_RE.findall(code_text):
        arrays_set.add(a)

    flags_set = set(_FLAG_CHECK_RE.findall(code_text))

    return {
        "params": params[:10],
        "input_vars": sorted(input_vars_set)[:12],
        "vars_written": sorted(vars_written_set)[:12],
        "event_targets": event_targets,
        "arrays": sorted(arrays_set)[:10],
        "flags_checked": sorted(flags_set)[:10],
    }


# ==============================================================================
# 4. 精准分类（通用 vs 跨国共享 vs TAG 专属）与功能域归类
# ==============================================================================

def load_valid_tags_and_names(mod_root: Path) -> Tuple[Set[str], Dict[str, str]]:
    """读取 mod 所有合法 3 字母 TAG 及其本地化中文名。"""
    valid_tags: Set[str] = set()
    tags_dir = mod_root / "common" / "country_tags"
    if tags_dir.is_dir():
        tag_re = re.compile(r'^\s*([A-Z0-9]{3})\s*=\s*"([^"]+)"')
        for p in sorted(tags_dir.glob("*.txt")):
            for line in p.read_text(encoding="utf-8-sig", errors="replace").splitlines():
                m = tag_re.match(line)
                if m:
                    valid_tags.add(m.group(1))

    tag_names: Dict[str, str] = {}
    prio: Dict[str, int] = {}
    loc_dir = mod_root / "localisation"
    if loc_dir.is_dir():
        loc_re = re.compile(
            r'^\s*([A-Z0-9]{3})(?:_(neutrality|democratic|communism|fascism))?(?::\d*)?\s*"([^"]+)"'
        )
        for root, _, files in os.walk(loc_dir):
            is_rep = "replace" in root.lower()
            for fn in sorted(files):
                if not fn.endswith(".yml"):
                    continue
                is_countries = "countr" in fn.lower()
                p = Path(root) / fn
                try:
                    content = p.read_text(encoding="utf-8-sig", errors="replace")
                except Exception:
                    continue
                for line in content.splitlines():
                    m = loc_re.match(line)
                    if not m:
                        continue
                    t, ideol, val = m.group(1), m.group(2), m.group(3).strip()
                    if t not in valid_tags or not val or "$" in val or "[" in val:
                        continue
                    score = (
                        (10 if is_rep else 0)
                        + (5 if is_countries else 0)
                        + (4 if ideol is None else (3 if ideol == "neutrality" else 1))
                    )
                    if score > prio.get(t, -1):
                        prio[t] = score
                        tag_names[t] = val

    # 用人工核对过的精准中文名覆盖歧义项
    tag_names.update(CURATED_TAG_NAMES)
    return valid_tags, tag_names


def infer_global_domain(kind: str, filename: str, name: str) -> str:
    """为全局文件条目归入 9 大全局功能域之一。"""
    nl = name.lower()

    if filename in ("_region_scripted_triggers.txt", "GD_territorial_mark.txt"):
        return "territory_region"
    if filename in (
        "00_integration_scripted_effects.txt",
        "00_resistance_triggers.txt",
        "00_resistance_initiate_triggers.txt",
        "00_alert_scripted_effects.txt",
        "hidden_state_core.txt",
    ):
        return "integration_core"
    if filename in ("annex_scripted_effects.txt",):
        return "annex_puppet"
    if filename == "annex_scripted_triggers.txt":
        if name in (
            "is_valid_annexation_state",
            "is_core_of_ROOT_or_ally",
            "is_claimed_by_ROOT_or_ally",
            "is_owned_by_ROOT_or_ally",
            "is_controlled_by_ROOT_or_ally",
            "is_owned_and_controlled_by_ROOT_or_ally",
            "is_claimed_by_ROOT_or_subject",
            "is_core_of_ROOT_or_subject",
        ):
            return "territory_region"
        return "annex_puppet"
    if filename in ("UBS_scripted_effects.txt", "AHM_economy_scripted_effects.txt"):
        return "economy_ubs"
    if filename in ("adorable_heart_super_event.txt", "adorable_heart_prompt_alert_scripted_effect.txt"):
        return "ui_events_tag"
    if filename in ("SP_scripted_effects.txt", "adorable_heart_paperclip_effect.txt"):
        return "laws_tech_sp"
    if filename == "diplomacy_scripted_triggers.txt":
        return "diplomacy_war_ai"
    if filename in ("AH_buff_rank_effects.txt", "adorable_heart_faction_buff.txt"):
        return "rank_buff_legacy"

    # Generic_scripted_triggers.txt
    if filename == "Generic_scripted_triggers.txt":
        if "jingji" in nl or "economy_faction" in nl:
            return "economy_ubs"
        if nl == "wants_world_news":
            return "ui_events_tag"
        if nl.endswith("_will_support"):
            return "diplomacy_war_ai"
        return "character_faction"

    # 00_scripted_triggers.txt
    if filename == "00_scripted_triggers.txt":
        if "welcome_winodw" in nl or "music" in nl:
            return "ui_events_tag"
        if "general_advisor" in nl or "specialist_level" in nl or "expert_level" in nl or "genius_level" in nl:
            return "character_faction"
        if "special_forces" in nl or "_sf_doctrine" in nl or "academy" in nl or "air_force_command" in nl:
            return "laws_tech_sp"
        if "compliance" in nl:
            return "integration_core"
        if any(
            k in nl
            for k in (
                "wargoal",
                "border_conflict",
                "border_incident",
                "peace_target",
                "at_peace",
                "has_war_with",
                "r56_script_",
                "anti_submarine",
                "should_usa_invade",
                "save_pp_for_manpower",
                "naval_treaty",
                "large_ally_not_pick",
            )
        ):
            return "diplomacy_war_ai"
        if any(
            k in nl
            for k in (
                "controlled_by",
                "owns_or_subject",
                "controls_or_subject",
                "state_is_",
                "_state",
                "kzlldy_state",
                "has_root_at_least_1_div",
                "is_csa_state",
                "is_alpine_state",
                "is_danish_belt",
                "is_scandinavian",
            )
        ):
            return "territory_region"
        if any(
            k in nl
            for k in (
                "is_jap_or_ally",
                "is_free_or_subject",
                "has_same_ideology",
                "is_latin_american",
                "is_league_of_nations",
                "is_major_not_original",
                "is_organization_of_african",
                "has_any_byz",
                "is_lwny",
                "is_zzjd",
            )
        ):
            return "character_faction"
        return "rank_buff_legacy"

    # 00_adorable_heart_scripted_effects.txt
    if filename == "00_adorable_heart_scripted_effects.txt":
        if any(k in nl for k in ("hcp_", "ubs", "economy_faction")):
            return "economy_ubs"
        if any(k in nl for k in ("reload_focus_tree", "ah_music_start")):
            return "ui_events_tag"
        if any(k in nl for k in ("character_", "_character_")):
            return "character_faction"
        if "puppet_released_tag" in nl:
            return "annex_puppet"
        if "add_core_of_root" in nl:
            return "integration_core"
        if any(
            k in nl
            for k in (
                "economy_act",
                "manpower_act",
                "trade_act",
                "check_economy_law",
                "change_to_war_economy",
                "state_category",
                "oem_",
                "copy_missing_tech",
                "transfer_int_upgrade",
            )
        ):
            return "laws_tech_sp"
        if any(
            k in nl
            for k in (
                "white_peace",
                "faction_collapse",
                "clear_volunteers",
                "accacker",
                "incoming_war",
                "decision_attack_ai",
                "end_puppet",
                "clear_embargo",
                "remove_all_ai_templates",
                "destroy_all_ships",
            )
        ):
            return "diplomacy_war_ai"
        return "rank_buff_legacy"

    # 00_scripted_effects.txt
    if filename == "00_scripted_effects.txt":
        if "remove_any_country_role_from_character" in nl:
            return "character_faction"
        if "instantiate_collaboration_government" in nl or "abandon_colony_tag" in nl:
            return "annex_puppet"
        if any(
            k in nl
            for k in (
                "special_forces",
                "sf_para",
                "sf_marine",
                "upgrade_economy_law",
                "agency_upgrade",
                "bba_",
                "replace_civ_with_arms",
                "sabotaged_resources",
            )
        ):
            return "laws_tech_sp"
        if any(
            k in nl
            for k in (
                "inherit_current_scope_wars",
                "alliance_match",
                "join_allies",
                "naval_treaty",
                "civil_war_anti_exploiter",
                "leave_the_league",
            )
        ):
            return "diplomacy_war_ai"
        return "rank_buff_legacy"

    return "rank_buff_legacy"


def classify_item(
    kind: str,
    filename: str,
    name: str,
    valid_tags: Set[str],
) -> Dict[str, Any]:
    """
    严格区分 scope_tier:
      - 'global': 全局通用（含 cross_hosted_global = True 的寄生全局 API）
      - 'regional': 跨国共享区域/专题系统（归入通用大类）
      - 'tag': TAG 专属（精确归属到真实 owner_tag，标出 cross_hosted_tag）
    """
    m_file_tag = re.match(r"^([A-Z]{3})_", filename)
    host_tag: Optional[str] = m_file_tag.group(1) if (m_file_tag and m_file_tag.group(1) in valid_tags) else None

    # 1. 寄生在国家/区域文件中的全局通用 API
    if (kind, filename, name) in CROSS_HOSTED_GLOBAL_RULES:
        dom, override_host = CROSS_HOSTED_GLOBAL_RULES[(kind, filename, name)]
        return {
            "scope_tier": "global",
            "domain": dom,
            "region": None,
            "owner_tag": None,
            "host_tag": override_host or host_tag,
            "related_tags": [override_host or host_tag] if (override_host or host_tag) else [],
            "cross_hosted_global": True,
            "cross_hosted_tag": False,
        }

    # 2. 整文件全局系统
    if (kind == "trigger" and filename in GLOBAL_TRIGGER_FILES) or (
        kind == "effect" and filename in GLOBAL_EFFECT_FILES
    ):
        return {
            "scope_tier": "global",
            "domain": infer_global_domain(kind, filename, name),
            "region": None,
            "owner_tag": None,
            "host_tag": None,
            "related_tags": [],
            "cross_hosted_global": False,
            "cross_hosted_tag": False,
        }

    # 3. adorable_heart_scripted_effects.txt 混合文件
    if filename == "adorable_heart_scripted_effects.txt":
        if name in ADORABLE_HEART_GLOBAL_EFFECTS:
            return {
                "scope_tier": "global",
                "domain": ADORABLE_HEART_GLOBAL_EFFECTS[name],
                "region": None,
                "owner_tag": None,
                "host_tag": None,
                "related_tags": [],
                "cross_hosted_global": False,
                "cross_hosted_tag": False,
            }
        # 其余归 AST / SAU
        if (kind, filename, name) in EXPLICIT_TAG_OVERRIDES:
            otag, rtags = EXPLICIT_TAG_OVERRIDES[(kind, filename, name)]
        else:
            m_pre = re.match(r"^([A-Z]{3})_", name)
            otag = m_pre.group(1) if (m_pre and m_pre.group(1) in valid_tags) else "SAU"
            rtags = []
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": None,
            "related_tags": rtags,
            "cross_hosted_global": False,
            "cross_hosted_tag": True,
        }

    # 4. 跨国共享区域整文件
    if filename in REGIONAL_WHOLE_FILES:
        region = REGIONAL_WHOLE_FILES[filename]
        related: List[str] = []
        if filename == "china_scripted_triggers.txt":
            if name.startswith("ROC_"):
                related = ["ROC"]
            elif name.startswith("CHI_"):
                related = ["CHI"]
        return {
            "scope_tier": "regional",
            "domain": "regional_shared",
            "region": region,
            "owner_tag": None,
            "host_tag": None,
            "related_tags": related,
            "cross_hosted_global": False,
            "cross_hosted_tag": False,
        }

    # 5. SWE_scripted_triggers.txt 中的 NORDIC_other_country（跨文件寄生区域共享）
    if filename == "SWE_scripted_triggers.txt" and name == "NORDIC_other_country":
        return {
            "scope_tier": "regional",
            "domain": "regional_shared",
            "region": "NORDIC",
            "owner_tag": None,
            "host_tag": "SWE",
            "related_tags": ["SWE"],
            "cross_hosted_global": True,
            "cross_hosted_tag": False,
        }

    # 6. NORDIC_scripted_triggers / NORDIC_scripted_effects 混合文件
    if filename in ("NORDIC_scripted_triggers.txt", "NORDIC_scripted_effects.txt"):
        if name.startswith("NORDIC_") or name == "is_nordic_country":
            return {
                "scope_tier": "regional",
                "domain": "regional_shared",
                "region": "NORDIC",
                "owner_tag": None,
                "host_tag": None,
                "related_tags": [],
                "cross_hosted_global": False,
                "cross_hosted_tag": False,
            }
        if (kind, filename, name) in EXPLICIT_TAG_OVERRIDES:
            otag, rtags = EXPLICIT_TAG_OVERRIDES[(kind, filename, name)]
        else:
            m_pre = re.match(r"^([A-Z]{3})_", name)
            otag = m_pre.group(1) if (m_pre and m_pre.group(1) in valid_tags) else "DEN"
            rtags = []
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": None,
            "related_tags": rtags,
            "cross_hosted_global": False,
            "cross_hosted_tag": True,
        }

    # 7. Kivotos_scripted_effects.txt（TRY / ABY）
    if filename == "Kivotos_scripted_effects.txt":
        m_pre = re.match(r"^([A-Z]{3})_", name)
        otag = m_pre.group(1) if (m_pre and m_pre.group(1) in valid_tags) else "TRY"
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": None,
            "related_tags": [],
            "cross_hosted_global": False,
            "cross_hosted_tag": True,
        }

    # 8. Middle_East_scripted_triggers / effects（LAN/TUR/GRE/PAL/RIS/OTT/BUL）
    if filename in ("Middle_East_scripted_triggers.txt", "Middle_East_scripted_effects.txt"):
        if (kind, filename, name) in EXPLICIT_TAG_OVERRIDES:
            otag, rtags = EXPLICIT_TAG_OVERRIDES[(kind, filename, name)]
        else:
            m_pre = re.match(r"^([A-Z]{3})_", name)
            otag = m_pre.group(1) if (m_pre and m_pre.group(1) in valid_tags) else "TUR"
            rtags = []
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": None,
            "related_tags": rtags,
            "cross_hosted_global": False,
            "cross_hosted_tag": True,
        }

    # 9. 其余国家专属文件（处理显式跨文件覆盖 + 自动检测跨文件 TAG 前缀）
    if (kind, filename, name) in EXPLICIT_TAG_OVERRIDES:
        otag, rtags = EXPLICIT_TAG_OVERRIDES[(kind, filename, name)]
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": host_tag,
            "related_tags": rtags,
            "cross_hosted_global": False,
            "cross_hosted_tag": (otag != host_tag),
        }

    # 自动识别跨文件 TAG（如 UKR_scripted_effects.txt 中的 RUS_*）
    m_pre = re.match(r"^([A-Z]{3})_", name)
    if m_pre and m_pre.group(1) in valid_tags and host_tag and m_pre.group(1) != host_tag:
        # 仅当明确是跨文件宿主时才切换 owner_tag
        otag = m_pre.group(1)
        return {
            "scope_tier": "tag",
            "domain": "tag_exclusive",
            "region": None,
            "owner_tag": otag,
            "host_tag": host_tag,
            "related_tags": [host_tag],
            "cross_hosted_global": False,
            "cross_hosted_tag": True,
        }

    final_tag = host_tag or filename.split("_")[0].upper()
    return {
        "scope_tier": "tag",
        "domain": "tag_exclusive",
        "region": None,
        "owner_tag": final_tag,
        "host_tag": host_tag,
        "related_tags": [],
        "cross_hosted_global": False,
        "cross_hosted_tag": False,
    }


def synthesize_summary(
    name: str,
    kind: str,
    filename: str,
    cls: Dict[str, Any],
    pre_comments: List[str],
    inline_comment: str,
    inner_comments: List[str],
    tag_names: Dict[str, str],
) -> Tuple[str, str]:
    """生成可读摘要 summary 及中文增强检索词 search_keywords。"""
    kw_parts: List[str] = []

    if cls["domain"] in DOMAINS:
        kw_parts.append(DOMAINS[cls["domain"]]["name_zh"])
        kw_parts.append(DOMAINS[cls["domain"]]["keywords"])
    if cls["region"] and cls["region"] in REGION_LABELS:
        kw_parts.append(REGION_LABELS[cls["region"]])
    if cls["owner_tag"]:
        t = cls["owner_tag"]
        kw_parts.append(t)
        if t in tag_names:
            kw_parts.append(tag_names[t])
    for rt in cls.get("related_tags", []):
        kw_parts.append(rt)
        if rt in tag_names:
            kw_parts.append(tag_names[rt])

    # 1. 优先人工精准摘要
    if name in CURATED_SUMMARIES:
        summary = CURATED_SUMMARIES[name]
    else:
        # 2. 模式化精准中文摘要
        m_cost = re.match(r"^COST_(\d+)_UBS_LOAD$", name)
        m_hcp_add = re.match(r"^HCP_add_banknote_(\d+)$", name)
        m_hcp_sub = re.match(r"^HCP_subtract_banknote_(\d+)$", name)
        m_hcp_print = re.match(r"^HCP_banknote_printing_(\w+)$", name)
        m_can_rel = re.match(r"^can_release_(.+)$", name)
        m_should_rel = re.match(r"^should_release_(.+)_first$", name)
        m_core_hidden = re.match(r"^([A-Z]{3})_state_country_core$", name)

        if m_cost:
            amt = m_cost.group(1)
            summary = f"扣除 {amt} 亿 UBS 存款，余额不足部分自动转为国债负债（跨文件寄生于 FRA）"
            kw_parts.append("UBS 扣款 存款 负债 国债 银行")
        elif m_hcp_add:
            amt = m_hcp_add.group(1)
            summary = f"增加 {amt} 亿 UBS 银行存款（ubs_save += {amt}）"
            kw_parts.append("UBS 存款 增加 银行 收入")
        elif m_hcp_sub:
            amt = m_hcp_sub.group(1)
            summary = f"扣减 {amt} 亿 UBS 存款，余额不足时经 AH_UBS_fiscal_deficit 将差额转为国债负债 ubs_load"
            kw_parts.append("UBS 存款 扣减 银行 负债 国债")
        elif m_hcp_print:
            sz = m_hcp_print.group(1)
            summary = f"印钞增发纸币（规模：{sz}）"
            kw_parts.append("UBS 印钞 通胀 银行")
        elif m_can_rel:
            tgt = m_can_rel.group(1)
            tzh = tag_names.get(tgt.upper(), tgt)
            summary = f"命运吞并判定：是否满足释放 {tgt}（{tzh}）的条件"
            kw_parts.append(f"命运 吞并 释放 傀儡 {tgt} {tzh}")
        elif m_should_rel:
            tgt = m_should_rel.group(1)
            tzh = tag_names.get(tgt.upper(), tgt)
            summary = f"命运吞并优先级判定：是否应优先释放 {tgt}（{tzh}）"
            kw_parts.append(f"命运 吞并 优先 释放 傀儡 {tgt} {tzh}")
        elif m_core_hidden:
            t = m_core_hidden.group(1)
            tzh = tag_names.get(t, t)
            summary = f"为 {t}（{tzh}）批量执行隐藏州核心造核"
            kw_parts.append(f"造核 隐藏 核心 {t} {tzh}")
        elif filename.startswith("AH_SA_portrait_wardrobe_"):
            summary = "南美多国领袖/副领袖立绘换装衣橱条件/效果"
            kw_parts.append("换装 衣橱 立绘 皮肤 肖像 南美 领袖 副领袖")
        else:
            # 3. 提取源文件注释（优先中文注释）
            cmts = []
            for c in pre_comments + ([inline_comment] if inline_comment else []) + inner_comments:
                if c and c not in cmts:
                    cmts.append(c)
            zh_cmts = [c for c in cmts if re.search(r"[\u4e00-\u9fff]", c)]
            chosen = zh_cmts[0] if zh_cmts else (cmts[0] if cmts else "")
            if chosen:
                summary = chosen[:110]
            else:
                summary = _auto_hint_from_name(name, kind, filename)

    return summary, " ".join(kw_parts)


def _auto_hint_from_name(name: str, kind: str, filename: str) -> str:
    """无源码注释时，根据文件名与命名规律给出轻量语义提示。"""
    nl = name.lower()
    if filename == "_region_scripted_triggers.txt":
        return f"地缘大区省份归属判定（{name}）"
    if filename == "GD_territorial_mark.txt":
        return f"领土区域标记判定（{name}）"
    if filename == "diplomacy_scripted_triggers.txt":
        return f"外交动作引擎硬编码门控（{name}）"
    if "remove_all" in nl and "idea" in nl:
        return "批量清除相关民族精神"
    if "clamp" in nl:
        return "限制变量数值上下界"
    if "icon_frame" in nl or "_gui" in nl or "renovate_" in nl:
        return "刷新自定义 GUI 界面状态/图标帧"
    if "super_event" in nl:
        return "触发国家专属超事件"
    if "propaganda" in nl or "pubilcity" in nl:
        return "宣传海报槽位管理"
    if "civil_war" in nl or "civwar" in nl:
        return "内战事件/部队/结算脚本"
    if "portrait" in nl or "wardrobe" in nl:
        return "人物立绘/换装切换"
    if "economy" in nl or "economic" in nl:
        return "经济指标/危机修正更新"
    if "core" in nl:
        return "核心领土添加/清理判定"
    return "条件判定" if kind == "trigger" else "脚本效果"


# ==============================================================================
# 5. 全仓调用频次扫描
# ==============================================================================

CALL_TOKEN_RE = re.compile(r"(?<![A-Za-z0-9_])([A-Za-z_][A-Za-z0-9_.\-]*)\s*=\s*(?:yes|no|\{)")


def scan_call_frequencies(
    mod_root: Path,
    items: List[Dict[str, Any]],
) -> Dict[str, Dict[str, Any]]:
    """
    全仓扫描 common/ + events/ + history/ + interface/ 的所有 .txt/.gui 文件，
    统计每个 scripted_trigger / scripted_effect 的精确调用次数与调用来源文件。
    """
    # 建 lowercase -> canonical names 索引
    known_lower: Set[str] = {it["name"].lower() for it in items}
    # 排除定义头所在行，避免把定义本身算作调用
    def_headers: Set[Tuple[str, int]] = {
        (it["rel_path"].lower(), it["start_line"]) for it in items
    }

    counts: Counter[str] = Counter()
    file_counts: Dict[str, Counter[str]] = defaultdict(Counter)

    scan_dirs = ("common", "events", "history", "interface")
    for sub in scan_dirs:
        base = mod_root / sub
        if not base.is_dir():
            continue
        for root, _, files in os.walk(base):
            for fn in files:
                if not (fn.endswith(".txt") or fn.endswith(".gui")):
                    continue
                p = Path(root) / fn
                rel = p.relative_to(mod_root).as_posix()
                rel_low = rel.lower()
                try:
                    raw = p.read_text(encoding="utf-8-sig", errors="replace")
                except Exception:
                    continue
                for line_no, line in enumerate(raw.splitlines(), start=1):
                    if "=" not in line:
                        continue
                    code, _ = strip_comment_preserve_quotes(line)
                    if "=" not in code:
                        continue
                    for m in CALL_TOKEN_RE.finditer(code):
                        tok_low = m.group(1).lower()
                        if tok_low not in known_lower:
                            continue
                        if (rel_low, line_no) in def_headers:
                            continue
                        counts[tok_low] += 1
                        file_counts[tok_low][rel] += 1

    result: Dict[str, Dict[str, Any]] = {}
    for tok_low in known_lower:
        fc = file_counts.get(tok_low)
        if fc:
            top_files = [f for f, _ in sorted(fc.items(), key=lambda kv: (-kv[1], kv[0]))[:5]]
            result[tok_low] = {
                "call_count": counts[tok_low],
                "call_files_count": len(fc),
                "sample_callers": top_files,
            }
        else:
            result[tok_low] = {
                "call_count": 0,
                "call_files_count": 0,
                "sample_callers": [],
            }
    return result


# ==============================================================================
# 6. 全量索引构建与 Markdown 清单生成（UTF-8 无 BOM + CRLF）
# ==============================================================================

_PDX_DIFF_TOKEN_RE = re.compile(r'"(?:\\.|[^"\\])*"|[{}]|<=|>=|[=<>]|[^\s{}=<>"]+')


def _normalize_body_for_diff(body_lines: List[str]) -> str:
    """按 Paradox 词法 token 规范化（忽略注释、跨行换行与运算符周边空白差异，保留引号字符串）。"""
    tokens: List[str] = []
    for ln in body_lines:
        code, _ = strip_comment_preserve_quotes(ln)
        if code.strip():
            tokens.extend(_PDX_DIFF_TOKEN_RE.findall(code))
    return " ".join(tokens)


def build_index(mod_root: Path, out_dir: Path) -> Dict[str, Any]:
    """扫描源目录、构建完整索引并输出 JSON 与两份全量 Markdown 清单。"""
    valid_tags, tag_names = load_valid_tags_and_names(mod_root)

    triggers_dir = mod_root / "common" / "scripted_triggers"
    effects_dir = mod_root / "common" / "scripted_effects"

    if not triggers_dir.is_dir() or not effects_dir.is_dir():
        raise FileNotFoundError(f"未找到 scripted_triggers/effects 目录：{mod_root}")

    # HOI4 引擎按小写文件名排序加载（后加载覆盖先加载）
    trigger_paths = sorted(triggers_dir.glob("*.txt"), key=lambda p: p.name.lower())
    effect_paths = sorted(effects_dir.glob("*.txt"), key=lambda p: p.name.lower())

    parsed_files: Dict[str, List[Dict[str, Any]]] = {"triggers": [], "effects": []}
    empty_files: List[Dict[str, Any]] = []
    all_items: List[Dict[str, Any]] = []
    raw_bodies_map: Dict[Tuple[str, str, int], str] = {}
    parse_anomalies: List[str] = []

    for kind, paths, plural in (
        ("trigger", trigger_paths, "triggers"),
        ("effect", effect_paths, "effects"),
    ):
        for path in paths:
            finfo = parse_scripted_file(path, mod_root, kind)
            if finfo["anomalies"]:
                parse_anomalies.extend([f"{finfo['rel_path']}: {a}" for a in finfo["anomalies"]])
            parsed_files[plural].append(
                {
                    "file": finfo["file"],
                    "rel_path": finfo["rel_path"],
                    "size": finfo["size"],
                    "lines": finfo["lines"],
                    "has_bom": finfo["has_bom"],
                    "count": finfo["count"],
                    "is_empty": finfo["is_empty"],
                }
            )
            if finfo["is_empty"]:
                m_t = re.match(r"^([A-Z]{3})_", finfo["file"])
                et = m_t.group(1) if (m_t and m_t.group(1) in valid_tags) else None
                empty_files.append(
                    {
                        "kind": kind,
                        "file": finfo["file"],
                        "rel_path": finfo["rel_path"],
                        "size": finfo["size"],
                        "tag": et,
                        "note": "0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删）",
                    }
                )
            for raw_it in finfo["raw_items"]:
                name = raw_it["name"]
                body_lines = raw_it["body_lines"]
                pre_cmts = raw_it["pre_comments"]
                inline_cmt = raw_it["inline_comment"]
                inner_cmts = _extract_inner_comments(body_lines)

                scope, scope_refs = infer_scope(
                    name, finfo["rel_path"], body_lines, pre_cmts, inline_cmt, inner_cmts
                )
                deps = extract_dependencies(body_lines, pre_cmts, inline_cmt)
                cls = classify_item(kind, finfo["file"], name, valid_tags)
                summary, search_kw = synthesize_summary(
                    name, kind, finfo["file"], cls, pre_cmts, inline_cmt, inner_cmts, tag_names
                )

                raw_bodies_map[(kind, finfo["rel_path"], raw_it["start_line"])] = _normalize_body_for_diff(
                    body_lines
                )

                all_items.append(
                    {
                        "name": name,
                        "kind": kind,
                        "file": finfo["file"],
                        "rel_path": finfo["rel_path"],
                        "start_line": raw_it["start_line"],
                        "end_line": raw_it["end_line"],
                        "line_count": raw_it["end_line"] - raw_it["start_line"] + 1,
                        "scope_tier": cls["scope_tier"],
                        "domain": cls["domain"],
                        "region": cls["region"],
                        "owner_tag": cls["owner_tag"],
                        "host_tag": cls["host_tag"],
                        "related_tags": cls["related_tags"],
                        "cross_hosted_global": cls["cross_hosted_global"],
                        "cross_hosted_tag": cls["cross_hosted_tag"],
                        "scope": scope,
                        "scope_refs": scope_refs,
                        "params": deps["params"],
                        "input_vars": deps["input_vars"],
                        "vars_written": deps["vars_written"],
                        "event_targets": deps["event_targets"],
                        "arrays": deps["arrays"],
                        "flags_checked": deps["flags_checked"],
                        "call_count": 0,
                        "call_files_count": 0,
                        "sample_callers": [],
                        "is_duplicate": False,
                        "duplicate_winner": True,
                        "comments": {
                            "pre": pre_cmts,
                            "inline": inline_cmt,
                            "inner": inner_cmts,
                        },
                        "summary": summary,
                        "search_keywords": search_kw,
                    }
                )

    # 识别重名定义及覆盖顺序（由于已按小写文件名顺序 + 行号顺序遍历，列表最后一个即最终生效版本）
    grouped: Dict[Tuple[str, str], List[Dict[str, Any]]] = defaultdict(list)
    for it in all_items:
        grouped[(it["kind"], it["name"])].append(it)

    duplicates: List[Dict[str, Any]] = []
    for (kind, name), defs in sorted(grouped.items(), key=lambda kv: (kv[0][0], kv[0][1].lower())):
        if len(defs) > 1:
            bodies = [raw_bodies_map[(kind, d["rel_path"], d["start_line"])] for d in defs]
            bodies_identical = len(set(bodies)) == 1
            same_file = len({d["rel_path"] for d in defs}) == 1
            def_entries = []
            for idx, d in enumerate(defs):
                is_win = idx == len(defs) - 1
                d["is_duplicate"] = True
                d["duplicate_winner"] = is_win
                def_entries.append(
                    {
                        "file": d["file"],
                        "rel_path": d["rel_path"],
                        "start_line": d["start_line"],
                        "end_line": d["end_line"],
                        "is_winner": is_win,
                    }
                )
            winner_d = defs[-1]
            duplicates.append(
                {
                    "name": name,
                    "kind": kind,
                    "count": len(defs),
                    "same_file": same_file,
                    "bodies_identical": bodies_identical,
                    "winner": f"{winner_d['rel_path']}:{winner_d['start_line']}",
                    "definitions": def_entries,
                }
            )

    # 全仓调用频次扫描
    call_stats = scan_call_frequencies(mod_root, all_items)
    for it in all_items:
        cs = call_stats.get(it["name"].lower(), {})
        it["call_count"] = cs.get("call_count", 0)
        it["call_files_count"] = cs.get("call_files_count", 0)
        it["sample_callers"] = cs.get("sample_callers", [])

    # 统计域信息与 TAG 信息
    domain_stats: Dict[str, Dict[str, Any]] = {}
    for slug, meta in sorted(DOMAINS.items(), key=lambda kv: kv[1]["order"]):
        dom_items = [it for it in all_items if it["domain"] == slug]
        domain_stats[slug] = {
            "order": meta["order"],
            "name_zh": meta["name_zh"],
            "triggers": sum(1 for it in dom_items if it["kind"] == "trigger"),
            "effects": sum(1 for it in dom_items if it["kind"] == "effect"),
            "total": len(dom_items),
        }

    # TAG 元数据统计（包含有 TAG 专属条目的 TAG，以及仅寄生全局接口的宿主 TAG）
    tags_meta: Dict[str, Dict[str, Any]] = {}
    all_seen_tags: Set[str] = set()
    for it in all_items:
        if it["owner_tag"]:
            all_seen_tags.add(it["owner_tag"])
        if it["cross_hosted_global"] and it["host_tag"]:
            all_seen_tags.add(it["host_tag"])

    for t in sorted(all_seen_tags):
        owned = [it for it in all_items if it["scope_tier"] == "tag" and it["owner_tag"] == t]
        hosted_global = [
            it for it in all_items if it["cross_hosted_global"] and it["host_tag"] == t
        ]
        files_set = sorted({it["file"] for it in owned})
        cross_files = sorted({it["file"] for it in owned if it["cross_hosted_tag"]})
        tags_meta[t] = {
            "tag": t,
            "name_zh": tag_names.get(t, ""),
            "triggers": sum(1 for it in owned if it["kind"] == "trigger"),
            "effects": sum(1 for it in owned if it["kind"] == "effect"),
            "total": len(owned),
            "files": files_set,
            "cross_hosted_files": cross_files,
            "hosted_global_count": len(hosted_global),
            "hosted_global_apis": [
                {"name": it["name"], "kind": it["kind"], "file": it["file"], "start_line": it["start_line"]}
                for it in hosted_global
            ],
        }

    trig_total = sum(1 for it in all_items if it["kind"] == "trigger")
    eff_total = sum(1 for it in all_items if it["kind"] == "effect")
    global_cnt = sum(1 for it in all_items if it["scope_tier"] == "global")
    regional_cnt = sum(1 for it in all_items if it["scope_tier"] == "regional")
    tag_cnt = sum(1 for it in all_items if it["scope_tier"] == "tag")
    dup_trig = sum(1 for d in duplicates if d["kind"] == "trigger")
    dup_eff = sum(1 for d in duplicates if d["kind"] == "effect")

    index_obj: Dict[str, Any] = {
        "schema_version": "1.0",
        "mod_root_name": mod_root.name,
        "stats": {
            "trigger_files_total": len(parsed_files["triggers"]),
            "trigger_files_non_empty": sum(1 for f in parsed_files["triggers"] if not f["is_empty"]),
            "trigger_files_empty": sum(1 for f in parsed_files["triggers"] if f["is_empty"]),
            "effect_files_total": len(parsed_files["effects"]),
            "effect_files_non_empty": sum(1 for f in parsed_files["effects"] if not f["is_empty"]),
            "effect_files_empty": sum(1 for f in parsed_files["effects"] if f["is_empty"]),
            "total_files": len(parsed_files["triggers"]) + len(parsed_files["effects"]),
            "total_triggers": trig_total,
            "total_effects": eff_total,
            "total_items": len(all_items),
            "global_items": global_cnt,
            "regional_items": regional_cnt,
            "universal_items": global_cnt + regional_cnt,
            "tag_items": tag_cnt,
            "cross_hosted_global_items": sum(1 for it in all_items if it["cross_hosted_global"]),
            "cross_hosted_tag_items": sum(1 for it in all_items if it["cross_hosted_tag"]),
            "duplicate_trigger_names": dup_trig,
            "duplicate_effect_names": dup_eff,
            "duplicate_total_names": len(duplicates),
            "active_tag_count": sum(1 for tm in tags_meta.values() if tm["total"] > 0),
            "total_tag_entries": len(tags_meta),
            "parse_anomalies": parse_anomalies,
        },
        "files": parsed_files,
        "empty_files": empty_files,
        "domains": domain_stats,
        "tags": tags_meta,
        "duplicates": duplicates,
        "items": all_items,
    }

    out_dir.mkdir(parents=True, exist_ok=True)

    # 写入 scripted_index.json（UTF-8 无 BOM + LF/标准 JSON，幂等排序）
    json_path = out_dir / INDEX_FILENAME
    json_text = json.dumps(index_obj, ensure_ascii=False, indent=2) + "\n"
    json_path.write_bytes(json_text.encode("utf-8"))

    # 写入 通用全量清单.md（UTF-8 无 BOM + CRLF）
    global_md = render_global_markdown(index_obj)
    (out_dir / GLOBAL_MD_FILENAME).write_bytes(global_md.replace("\r\n", "\n").replace("\n", "\r\n").encode("utf-8"))

    # 写入 TAG专属全量清单.md（UTF-8 无 BOM + CRLF）
    tag_md = render_tag_markdown(index_obj)
    (out_dir / TAG_MD_FILENAME).write_bytes(tag_md.replace("\r\n", "\n").replace("\n", "\r\n").encode("utf-8"))

    return index_obj


def _esc_md(s: str) -> str:
    """转义 Markdown 表格单元中的管道符与换行符。"""
    return s.replace("|", "\\|").replace("\r", " ").replace("\n", " ").strip()


def _format_var_hint(it: Dict[str, Any]) -> str:
    """精炼拼装作用域与前置变量/目标/数组提示。"""
    parts: List[str] = [it["scope"]]
    if it["params"]:
        parts.append("参数:" + ",".join(f"${p}$" for p in it["params"][:3]))
    if it["input_vars"]:
        parts.append("入参:" + ",".join(it["input_vars"][:3]))
    if it["event_targets"]:
        parts.append("目标:" + ",".join(it["event_targets"][:2]))
    if it["arrays"]:
        parts.append("数组:" + ",".join(it["arrays"][:2]))
    return " / ".join(parts)


def _format_item_badges(it: Dict[str, Any]) -> str:
    """拼接跨文件/重名提示徽章。"""
    badges: List[str] = []
    if it["cross_hosted_global"]:
        badges.append(f"[寄生于 {it['file']}]")
    if it["cross_hosted_tag"]:
        badges.append(f"[跨文件宿主: {it['file']}]")
    if it["is_duplicate"]:
        badges.append("[重名:生效版本]" if it["duplicate_winner"] else "[重名:已被覆盖]")
    return (" ".join(badges) + " ") if badges else ""


def render_global_markdown(index_obj: Dict[str, Any]) -> str:
    """生成《通用全量清单.md》（覆盖全部 scope_tier in ('global', 'regional') 定义）。"""
    st = index_obj["stats"]
    items = [it for it in index_obj["items"] if it["scope_tier"] in ("global", "regional")]
    global_items = [it for it in items if it["scope_tier"] == "global"]
    regional_items = [it for it in items if it["scope_tier"] == "regional"]
    cross_hosted = [it for it in items if it["cross_hosted_global"]]

    lines: List[str] = []
    lines.append("# 《钢铁萌心》通用脚本化条件与效果全量清单（全局 + 跨国共享）")
    lines.append("")
    lines.append(
        "> 本文件由 `工具/ai脚本速查表/query_scripted.py --rebuild` 自动生成，100% 覆盖模组中全部 **通用（全局 + 跨国共享）** `scripted_triggers` 与 `scripted_effects`。"
    )
    lines.append(
        "> 配合根目录《[AI脚本条件与效果检索指南.md](../../AI脚本条件与效果检索指南.md)》与命令行检索工具使用：`python 工具/ai脚本速查表/query_scripted.py --global --search <关键词>`。"
    )
    lines.append("")
    lines.append("## 统计总览")
    lines.append("")
    lines.append("| 指标 | 数量 |")
    lines.append("| --- | ---: |")
    lines.append(f"| 全仓扫描文件总数 | {st['total_files']}（Triggers {st['trigger_files_total']} 个，Effects {st['effect_files_total']} 个） |")
    lines.append(f"| 全仓脚本化定义总数 | {st['total_items']}（Triggers {st['total_triggers']} 条，Effects {st['total_effects']} 条） |")
    lines.append(f"| **本清单覆盖（通用大类）** | **{st['universal_items']}**（全局 {st['global_items']} + 跨国共享 {st['regional_items']}） |")
    lines.append(f"| 其中：跨文件寄生通用接口（`cross_hosted_global`） | {st['cross_hosted_global_items']} |")
    lines.append(f"| 另见：《TAG专属全量清单.md》 | {st['tag_items']}（覆盖 {st['active_tag_count']} 个有专属定义的 TAG） |")
    lines.append(f"| 0 字节原版屏蔽占位文件 | {st['trigger_files_empty'] + st['effect_files_empty']}（Triggers {st['trigger_files_empty']} + Effects {st['effect_files_empty']}） |")
    lines.append(f"| 全仓重名覆盖冲突 | {st['duplicate_total_names']} 处（Triggers {st['duplicate_trigger_names']} + Effects {st['duplicate_effect_names']}） |")
    lines.append("")

    # 功能域索引表
    lines.append("## 功能域导航")
    lines.append("")
    lines.append("| 序号 | 域代号（`--domain`） | 功能域说明 | Triggers | Effects | 合计 |")
    lines.append("| ---: | --- | --- | ---: | ---: | ---: |")
    for slug, meta in sorted(index_obj["domains"].items(), key=lambda kv: kv[1]["order"]):
        lines.append(
            f"| {meta['order']} | `{slug}` | {meta['name_zh']} | {meta['triggers']} | {meta['effects']} | {meta['total']} |"
        )
    lines.append("")

    # 跨文件寄生通用 API 速览
    lines.append("## 跨文件寄生的通用接口速览（Cross-Hosted Global / Regional APIs）")
    lines.append("")
    lines.append(
        "> 以下接口物理存放在特定国家文件（如 `FRA_scripted_effects.txt`、`SOV_scripted_triggers.txt` 等），但实际为全仓/多国通用系统接口，已归入下方对应功能域主表，并在此汇总速查："
    )
    lines.append("")
    lines.append("| 精确名称 | 类型 | 实际宿主文件:行号 | 所属功能域 | 全仓调用 | 简要说明 |")
    lines.append("| --- | --- | --- | --- | ---: | --- |")
    for it in sorted(cross_hosted, key=lambda x: (x["file"].lower(), x["start_line"])):
        kzh = "Trigger" if it["kind"] == "trigger" else "Effect"
        loc = f"`{it['file']}:{it['start_line']}-{it['end_line']}`"
        lines.append(
            f"| `{it['name']}` | {kzh} | {loc} | `{it['domain']}` | {it['call_count']} | {_esc_md(it['summary'])} |"
        )
    lines.append("")

    # 10 大功能域全量明细
    for slug, meta in sorted(index_obj["domains"].items(), key=lambda kv: kv[1]["order"]):
        dom_items = [it for it in items if it["domain"] == slug]
        lines.append(f"## {meta['order']}. {meta['name_zh']}（`{slug}`，共 {len(dom_items)} 项）")
        lines.append("")

        if slug == "regional_shared":
            # 跨国共享按子区域细分
            region_order = ["SOUTH_AMERICA", "CHINA", "NORTH_AMERICA", "NORDIC", "KIVOTOS", "ACUBA"]
            for reg in region_order:
                reg_items = [it for it in dom_items if it["region"] == reg]
                if not reg_items:
                    continue
                lines.append(f"### {REGION_LABELS.get(reg, reg)}（{len(reg_items)} 项）")
                lines.append("")
                lines.append("| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |")
                lines.append("| --- | --- | --- | --- | ---: | --- |")
                for it in sorted(reg_items, key=lambda x: (0 if x["kind"] == "trigger" else 1, x["file"].lower(), x["start_line"])):
                    kzh = "Trigger" if it["kind"] == "trigger" else "Effect"
                    loc = f"`{it['file']}:{it['start_line']}-{it['end_line']}`"
                    vh = _esc_md(_format_var_hint(it))
                    desc = _esc_md(_format_item_badges(it) + it["summary"])
                    lines.append(f"| `{it['name']}` | {kzh} | {loc} | {vh} | {it['call_count']} | {desc} |")
                lines.append("")
        else:
            lines.append("| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |")
            lines.append("| --- | --- | --- | --- | ---: | --- |")
            for it in sorted(dom_items, key=lambda x: (0 if x["kind"] == "trigger" else 1, x["file"].lower(), x["start_line"])):
                kzh = "Trigger" if it["kind"] == "trigger" else "Effect"
                loc = f"`{it['file']}:{it['start_line']}-{it['end_line']}`"
                vh = _esc_md(_format_var_hint(it))
                desc = _esc_md(_format_item_badges(it) + it["summary"])
                lines.append(f"| `{it['name']}` | {kzh} | {loc} | {vh} | {it['call_count']} | {desc} |")
            lines.append("")

    # 附录 A：全仓 20 处重名覆盖冲突汇总
    lines.append("## 附录 A：全仓重名覆盖冲突汇总（共 20 处）")
    lines.append("")
    lines.append("> HOI4 按文件名字母序（不区分大小写）加载，同目录后加载文件覆盖先加载文件；同文件内靠后定义覆盖靠前定义。")
    lines.append("")
    lines.append("| 名称 | 类型 | 冲突次数 | 定义体是否一致 | 加载顺序（末尾为最终生效版本） |")
    lines.append("| --- | --- | ---: | --- | --- |")
    for dup in index_obj["duplicates"]:
        kzh = "Trigger" if dup["kind"] == "trigger" else "Effect"
        eq = "一致" if dup["bodies_identical"] else "**存在逻辑差异**"
        chain = " → ".join(
            f"`{d['file']}:{d['start_line']}`" + (" **(生效)**" if d["is_winner"] else " (被覆盖)")
            for d in dup["definitions"]
        )
        lines.append(f"| `{dup['name']}` | {kzh} | {dup['count']} | {eq} | {chain} |")
    lines.append("")

    # 附录 B：0 字节原版屏蔽占位文件
    lines.append("## 附录 B：0 字节原版屏蔽占位文件清单（共 16 个，严禁误删）")
    lines.append("")
    lines.append("| 类型 | 相对路径 | 字节数 | 说明 |")
    lines.append("| --- | --- | ---: | --- |")
    for ef in index_obj["empty_files"]:
        kzh = "Trigger" if ef["kind"] == "trigger" else "Effect"
        lines.append(f"| {kzh} | `{ef['rel_path']}` | {ef['size']} | {ef['note']} |")
    lines.append("")

    return "\n".join(lines)


def render_tag_markdown(index_obj: Dict[str, Any]) -> str:
    """生成《TAG专属全量清单.md》（按 TAG 字母序完整列出所有 scope_tier == 'tag' 定义）。"""
    st = index_obj["stats"]
    tag_items = [it for it in index_obj["items"] if it["scope_tier"] == "tag"]
    tags_meta = index_obj["tags"]

    lines: List[str] = []
    lines.append("# 《钢铁萌心》TAG 专属脚本化条件与效果全量清单")
    lines.append("")
    lines.append(
        "> 本文件由 `工具/ai脚本速查表/query_scripted.py --rebuild` 自动生成，100% 覆盖模组中全部 **TAG 专属** `scripted_triggers` 与 `scripted_effects`（已按实际归属 TAG 纠正跨文件宿主）。"
    )
    lines.append(
        "> 快速查询单国：`python 工具/ai脚本速查表/query_scripted.py --tag <TAG>`（例如 `--tag WUH`、`--tag PAU`、`--tag DEN`、`--tag RUS`）。"
    )
    lines.append("")
    lines.append("## 统计总览")
    lines.append("")
    lines.append("| 指标 | 数量 |")
    lines.append("| --- | ---: |")
    lines.append(f"| 本清单覆盖 TAG 专属定义总数 | **{st['tag_items']}**（Triggers {sum(1 for x in tag_items if x['kind']=='trigger')} 条，Effects {sum(1 for x in tag_items if x['kind']=='effect')} 条） |")
    lines.append(f"| 拥有专属定义的 TAG 数量 | {st['active_tag_count']} |")
    lines.append(f"| 其中：跨文件存放条目（`cross_hosted_tag`） | {st['cross_hosted_tag_items']} |")
    lines.append(f"| 另见：《通用全量清单.md》（全局 + 跨国共享） | {st['universal_items']}（全局 {st['global_items']} + 跨国共享 {st['regional_items']}） |")
    lines.append(f"| 两份清单合计（100% 精确对账） | {st['universal_items'] + st['tag_items']} / {st['total_items']} |")
    lines.append("")

    # 跨文件宿主总表
    lines.append("## 跨文件宿主导航总表（TAG 名 ≠ 文件名前缀）")
    lines.append("")
    lines.append("> 以下 TAG 的部分或全部专属脚本存放在其他文件中，按 `<TAG>_scripted_*.txt` 盲找会遗漏，请务必认准实际宿主文件：")
    lines.append("")
    lines.append("| 归属 TAG | 中文名 | 跨文件条目数 | 实际宿主文件 |")
    lines.append("| --- | --- | ---: | --- |")
    for t in sorted(tags_meta.keys()):
        tm = tags_meta[t]
        if tm["cross_hosted_files"]:
            cnt = sum(1 for it in tag_items if it["owner_tag"] == t and it["cross_hosted_tag"])
            fstr = ", ".join(f"`{f}`" for f in tm["cross_hosted_files"])
            lines.append(f"| `{t}` | {tm['name_zh'] or '-'} | {cnt} | {fstr} |")
    lines.append("")

    # 仅寄生全局接口的宿主 TAG 说明（如 ROP）
    host_only_tags = [t for t in sorted(tags_meta.keys()) if tags_meta[t]["total"] == 0 and tags_meta[t]["hosted_global_count"] > 0]
    if host_only_tags:
        lines.append("> **注（仅寄生全局接口的 TAG 文件）**：" + "、".join(
            f"`{t}`（{tags_meta[t]['name_zh'] or t}，其文件内 {tags_meta[t]['hosted_global_count']} 项为全局经济阵营接口，已归入《通用全量清单.md》）"
            for t in host_only_tags
        ))
        lines.append("")

    # 按 TAG 字母序总目录
    lines.append("## 全部 TAG 字母序索引")
    lines.append("")
    lines.append("| TAG | 中文名 | Triggers | Effects | 合计 | 涉及文件 | 另寄生全局接口 |")
    lines.append("| --- | --- | ---: | ---: | ---: | --- | ---: |")
    for t in sorted(tags_meta.keys()):
        tm = tags_meta[t]
        if tm["total"] == 0 and tm["hosted_global_count"] == 0:
            continue
        fstr = ", ".join(f"`{f}`" for f in tm["files"]) if tm["files"] else "（仅寄生全局接口）"
        lines.append(
            f"| `{t}` | {tm['name_zh'] or '-'} | {tm['triggers']} | {tm['effects']} | {tm['total']} | {fstr} | {tm['hosted_global_count']} |"
        )
    lines.append("")

    # 各 TAG 详细清单（严格按 TAG 字母序）
    by_tag: Dict[str, List[Dict[str, Any]]] = defaultdict(list)
    for it in tag_items:
        by_tag[it["owner_tag"]].append(it)

    for t in sorted(tags_meta.keys()):
        tm = tags_meta[t]
        t_items = by_tag.get(t, [])
        if not t_items and not tm["hosted_global_apis"]:
            continue
        title_zh = f"（{tm['name_zh']}）" if tm["name_zh"] else ""
        lines.append(f"## {t}{title_zh}")
        lines.append("")
        file_desc = ", ".join(f"`{f}`" for f in tm["files"]) if tm["files"] else "无专属条目"
        lines.append(
            f"- **统计**：Triggers {tm['triggers']} 条 / Effects {tm['effects']} 条 / 合计 {tm['total']} 条；**来源文件**：{file_desc}"
        )
        if tm["cross_hosted_files"]:
            lines.append(
                f"- **跨文件宿主提醒**：含跨文件存放脚本，来自 {', '.join(f'`{f}`' for f in tm['cross_hosted_files'])}"
            )
        if tm["hosted_global_apis"]:
            api_refs = ", ".join(
                f"`{a['name']}` (`{a['file']}:{a['start_line']}`)" for a in tm["hosted_global_apis"]
            )
            lines.append(
                f"> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：{api_refs}"
            )
        lines.append("")

        if t_items:
            lines.append("| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |")
            lines.append("| --- | --- | --- | --- | ---: | --- |")
            for it in sorted(t_items, key=lambda x: (0 if x["kind"] == "trigger" else 1, x["file"].lower(), x["start_line"])):
                kzh = "Trigger" if it["kind"] == "trigger" else "Effect"
                loc = f"`{it['file']}:{it['start_line']}-{it['end_line']}`"
                vh = _esc_md(_format_var_hint(it))
                desc = _esc_md(_format_item_badges(it) + it["summary"])
                lines.append(f"| `{it['name']}` | {kzh} | {loc} | {vh} | {it['call_count']} | {desc} |")
            lines.append("")

    # 附录：0 字节占位文件（避免按 TAG 找空文件误以为漏扫）
    lines.append("## 附录：0 字节原版屏蔽占位文件（共 16 个，勿误删）")
    lines.append("")
    lines.append("| 类型 | 文件 | 关联 TAG | 说明 |")
    lines.append("| --- | --- | --- | --- |")
    for ef in index_obj["empty_files"]:
        kzh = "Trigger" if ef["kind"] == "trigger" else "Effect"
        tg = f"`{ef['tag']}`" if ef["tag"] else "-"
        lines.append(f"| {kzh} | `{ef['rel_path']}` | {tg} | {ef['note']} |")
    lines.append("")

    return "\n".join(lines)


# ==============================================================================
# 7. CLI 查询与展示逻辑
# ==============================================================================

def load_index(index_path: Path) -> Dict[str, Any]:
    if not index_path.is_file():
        print(
            f"[错误] 未找到索引文件：{index_path}\n请先运行：python {Path(__file__).name} --rebuild",
            file=sys.stderr,
        )
        sys.exit(1)
    return json.loads(index_path.read_text(encoding="utf-8"))


def normalize_kind(val: Optional[str]) -> Optional[str]:
    if not val:
        return None
    v = val.strip().lower()
    if v in ("trigger", "triggers", "t"):
        return "trigger"
    if v in ("effect", "effects", "e"):
        return "effect"
    print(f"[错误] 无效的 --kind 参数：{val}（仅支持 trigger 或 effect）", file=sys.stderr)
    sys.exit(2)


def item_search_score(it: Dict[str, Any], tokens: List[str]) -> int:
    """多关键词与匹配（所有关键词均须命中），返回相关性得分；不匹配返回 0。"""
    name_low = it["name"].lower()
    file_low = it["file"].lower()
    sum_low = it["summary"].lower()
    kw_low = it["search_keywords"].lower()
    cmt_low = " ".join(
        it["comments"].get("pre", [])
        + ([it["comments"].get("inline", "")] if it["comments"].get("inline") else [])
        + it["comments"].get("inner", [])
    ).lower()
    vars_low = " ".join(
        it.get("params", [])
        + it.get("input_vars", [])
        + it.get("vars_written", [])
        + it.get("event_targets", [])
        + it.get("arrays", [])
        + it.get("flags_checked", [])
    ).lower()
    tag_low = (it.get("owner_tag") or "").lower()
    host_low = (it.get("host_tag") or "").lower()
    dom_low = (it.get("domain") or "").lower()
    reg_low = (it.get("region") or "").lower()

    total_score = 0
    for tok in tokens:
        s = 0
        if tok == name_low:
            s += 200
        elif name_low.startswith(tok):
            s += 120
        elif tok in name_low:
            s += 80
        if tok == tag_low or tok == host_low:
            s += 60
        if tok in sum_low:
            s += 50
        if tok in cmt_low:
            s += 40
        if tok in kw_low:
            s += 25
        if tok in dom_low or tok in reg_low:
            s += 30
        if tok in vars_low:
            s += 25
        if tok in file_low:
            s += 20
        if s == 0:
            return 0
        total_score += s

    # 全局通用与高频调用轻微加权，优先展示主流入口
    if it["scope_tier"] == "global":
        total_score += 8
    elif it["scope_tier"] == "regional":
        total_score += 4
    if it["duplicate_winner"]:
        total_score += 2
    total_score += min(it.get("call_count", 0), 50) // 5
    return total_score


def print_items_table(items: List[Dict[str, Any]], limit: int, title: str) -> None:
    total = len(items)
    shown = items if (limit <= 0 or total <= limit) else items[:limit]
    print(f"=== {title}（命中 {total} 项" + (f"，显示前 {len(shown)} 项；可用 --limit 0 查看全部" if len(shown) < total else "") + "） ===")
    if not shown:
        print("（无匹配结果）")
        return
    for idx, it in enumerate(shown, start=1):
        kind_tag = "TRIG" if it["kind"] == "trigger" else "EFF "
        tier_tag = (
            f"GLOBAL/{it['domain']}"
            if it["scope_tier"] == "global"
            else (f"REGIONAL/{it['region']}" if it["scope_tier"] == "regional" else f"TAG:{it['owner_tag']}")
        )
        badges = _format_item_badges(it).strip()
        badge_str = f" {badges}" if badges else ""
        vh = _format_var_hint(it)
        print(
            f"{idx:3d}. [{kind_tag}] {it['name']}  |  {it['rel_path']}:{it['start_line']}-{it['end_line']}  |  {tier_tag}  |  calls={it['call_count']}{badge_str}"
        )
        print(f"     作用域/变量: {vh}  |  说明: {it['summary']}")


def cmd_show(index_obj: Dict[str, Any], mod_root: Path, query_name: str, kind_filter: Optional[str]) -> None:
    items = index_obj["items"]
    if kind_filter:
        items = [it for it in items if it["kind"] == kind_filter]

    exact = [it for it in items if it["name"] == query_name]
    if not exact:
        exact = [it for it in items if it["name"].lower() == query_name.lower()]

    if not exact:
        print(f"[未找到精确定义] `{query_name}`")
        # 提供模糊候选建议
        qlow = query_name.lower()
        cands = [it for it in items if qlow in it["name"].lower()]
        if cands:
            print("相近名称候选（前 10 项）：")
            for c in cands[:10]:
                print(f"  - [{c['kind']}] {c['name']} ({c['rel_path']}:{c['start_line']})")
        sys.exit(1)

    for idx, it in enumerate(exact, start=1):
        status = ""
        if it["is_duplicate"]:
            status = "  *** [重名冲突：最终生效版本] ***" if it["duplicate_winner"] else "  *** [重名冲突：已被后续定义覆盖] ***"
        print("=" * 88)
        print(f"[{idx}/{len(exact)}] {it['name']} ({it['kind']}){status}")
        print(f"文件: {it['rel_path']}:{it['start_line']}-{it['end_line']}（共 {it['line_count']} 行）")
        tier_info = (
            f"通用（{it['scope_tier']} / {it['domain']}）"
            if it["scope_tier"] != "tag"
            else f"TAG专属（{it['owner_tag']}）"
        )
        if it["cross_hosted_global"]:
            tier_info += f"  [跨文件寄生全局接口，宿主文件: {it['file']}]"
        if it["cross_hosted_tag"]:
            tier_info += f"  [跨文件存放，宿主文件: {it['file']}]"
        print(f"分类: {tier_info}  |  作用域: {it['scope']}  |  全仓调用: {it['call_count']} 次（{it['call_files_count']} 个文件）")
        if it["input_vars"] or it["params"] or it["event_targets"] or it["arrays"]:
            print(
                f"依赖: params={it['params']} input_vars={it['input_vars']} event_targets={it['event_targets']} arrays={it['arrays']}"
            )
        if it["sample_callers"]:
            print(f"常见调用方: {', '.join(it['sample_callers'])}")
        print(f"说明: {it['summary']}")
        print("-" * 88)

        src_path = mod_root / it["rel_path"]
        if not src_path.is_file():
            print(f"[警告] 源文件不存在：{src_path}")
            continue
        src_lines = src_path.read_text(encoding="utf-8-sig", errors="replace").splitlines()
        # 上方最多顺带打印 3 行紧邻注释
        pre_start = max(1, it["start_line"] - min(3, len(it["comments"].get("pre", []))))
        # 若上方有空行则从 start_line 开始
        actual_start = it["start_line"]
        for ln in range(it["start_line"] - 1, pre_start - 1, -1):
            if src_lines[ln - 1].strip().startswith("#"):
                actual_start = ln
            else:
                break
        for ln in range(actual_start, min(len(src_lines), it["end_line"]) + 1):
            print(f"{ln:5d} | {src_lines[ln - 1]}")


def cmd_dups(index_obj: Dict[str, Any], kind_filter: Optional[str]) -> None:
    dups = index_obj["duplicates"]
    if kind_filter:
        dups = [d for d in dups if d["kind"] == kind_filter]
    print(f"=== 重名覆盖冲突清单（共 {len(dups)} 处） ===")
    print("规则：HOI4 按文件名字母序（不区分大小写）加载，后加载文件覆盖先加载文件；同文件后者覆盖前者。")
    for idx, d in enumerate(dups, start=1):
        ktag = "TRIG" if d["kind"] == "trigger" else "EFF "
        diff_tag = "定义体一致" if d["bodies_identical"] else "存在逻辑差异！"
        same_tag = "同文件双定义" if d["same_file"] else "跨文件覆盖"
        print(f"{idx:2d}. [{ktag}] {d['name']}  ({same_tag} / {diff_tag})")
        for df in d["definitions"]:
            mark = "  <-- [最终生效]" if df["is_winner"] else "  <-- [被覆盖]"
            print(f"      - {df['rel_path']}:{df['start_line']}-{df['end_line']}{mark}")


def cmd_tag(
    index_obj: Dict[str, Any],
    tag_query: str,
    kind_filter: Optional[str],
    search_tokens: List[str],
    limit: int,
) -> None:
    tq = tag_query.strip().upper()
    items = index_obj["items"]

    # 支持用区域代号查询跨国共享（例如 --tag NORDIC / KIVOTOS / CHINA / NA / ACUBA）
    region_alias = {
        "NORDIC": "NORDIC",
        "KIVOTOS": "KIVOTOS",
        "CHINA": "CHINA",
        "NA": "NORTH_AMERICA",
        "NORTH_AMERICA": "NORTH_AMERICA",
        "ACUBA": "ACUBA",
        "SA": "SOUTH_AMERICA",
        "SOUTH_AMERICA": "SOUTH_AMERICA",
    }
    if tq in region_alias and tq not in index_obj["tags"]:
        reg = region_alias[tq]
        matched = [it for it in items if it["region"] == reg]
        if kind_filter:
            matched = [it for it in matched if it["kind"] == kind_filter]
        if search_tokens:
            scored = [(item_search_score(it, search_tokens), it) for it in matched]
            matched = [it for sc, it in sorted(scored, key=lambda x: (-x[0], x[1]["name"])) if sc > 0]
        print_items_table(matched, limit, f"跨国共享区域 {reg}（{REGION_LABELS.get(reg, reg)}）")
        return

    tm = index_obj["tags"].get(tq)
    owned = [it for it in items if it["scope_tier"] == "tag" and it["owner_tag"] == tq]
    hosted_global = [it for it in items if it["cross_hosted_global"] and it["host_tag"] == tq]
    related_regional = [
        it for it in items if it["scope_tier"] == "regional" and tq in it.get("related_tags", [])
    ]

    if kind_filter:
        owned = [it for it in owned if it["kind"] == kind_filter]
        hosted_global = [it for it in hosted_global if it["kind"] == kind_filter]
        related_regional = [it for it in related_regional if it["kind"] == kind_filter]

    if search_tokens:
        scored = [(item_search_score(it, search_tokens), it) for it in owned]
        owned = [it for sc, it in sorted(scored, key=lambda x: (-x[0], x[1]["name"])) if sc > 0]
    else:
        owned.sort(key=lambda x: (0 if x["kind"] == "trigger" else 1, x["file"].lower(), x["start_line"]))

    name_zh = f"（{tm['name_zh']}）" if (tm and tm.get("name_zh")) else ""
    if not owned and not hosted_global and not related_regional:
        # 检查是否属于 0 字节原版屏蔽占位 TAG
        empties = [ef for ef in index_obj["empty_files"] if ef.get("tag") == tq]
        if empties:
            print(f"=== TAG {tq}{name_zh} ===")
            print("该 TAG 暂无非空脚本化条件/效果，仅有 0 字节原版屏蔽占位文件：")
            for ef in empties:
                print(f"  - {ef['rel_path']} ({ef['note']})")
            return
        print(f"[未找到] TAG `{tq}` 没有专属 scripted_triggers / scripted_effects。")
        print("提示：可用 `--list-tags` 查看全部可用 TAG，或用 `--search <关键词>` 模糊检索。")
        return

    print_items_table(owned, limit, f"TAG 专属：{tq}{name_zh}")

    if hosted_global:
        print(f"\n--- 另：{tq} 文件内寄生的全局/跨国通用接口（共 {len(hosted_global)} 项，归属通用大类） ---")
        for it in hosted_global:
            ktag = "TRIG" if it["kind"] == "trigger" else "EFF "
            print(f"  - [{ktag}] {it['name']}  |  {it['rel_path']}:{it['start_line']}-{it['end_line']}  |  domain={it['domain']}  |  {it['summary']}")

    if related_regional:
        print(f"\n--- 另：跨国共享文件中与 {tq} 直接相关的条目（共 {len(related_regional)} 项） ---")
        for it in related_regional:
            ktag = "TRIG" if it["kind"] == "trigger" else "EFF "
            print(f"  - [{ktag}] {it['name']}  |  {it['rel_path']}:{it['start_line']}-{it['end_line']}  |  region={it['region']}  |  {it['summary']}")


def build_arg_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="query_scripted.py",
        description="《钢铁萌心》脚本化条件与效果（scripted_triggers / scripted_effects）全量扫描与检索工具",
    )
    p.add_argument("--rebuild", action="store_true", help="重新全量扫描源文件并重建 scripted_index.json 与两份全量清单 .md")
    p.add_argument("--search", nargs="+", metavar="关键词", help="按中英文关键词检索（大小写不敏感，支持多关键词 AND 检索）")
    p.add_argument("--tag", metavar="TAG", help="列出指定 TAG 的全部专属条件/效果（自动包含跨文件宿主条目）")
    p.add_argument("--global", dest="only_global", action="store_true", help="仅列出通用（全局 + 跨国共享）条件/效果")
    p.add_argument("--domain", metavar="功能域", help="配合 --global 或 --search 按功能域过滤（支持英文 slug 或中文关键词）")
    p.add_argument("--kind", metavar="trigger|effect", help="按类型过滤：trigger 或 effect")
    p.add_argument("--dups", action="store_true", help="列出全部重名覆盖冲突与生效顺序")
    p.add_argument("--show", metavar="精确名称", help="直接打印指定定义在源文件中的精确源码片段与行号")
    p.add_argument("--limit", type=int, default=50, help="结果最大显示条数（默认 50，传 0 显示全部；--tag 默认显示 200）")
    p.add_argument("--list-domains", action="store_true", help="列出全部 10 大通用功能域代号与统计")
    p.add_argument("--list-tags", action="store_true", help="列出全部 TAG 专属统计与跨文件宿主")
    p.add_argument("--stats", action="store_true", help="打印索引全局统计总览")
    p.add_argument("--mod-root", metavar="路径", help="自定义模组根目录（默认自动定位为本脚本上两级目录）")
    return p


def main(argv: Optional[List[str]] = None) -> int:
    parser = build_arg_parser()
    args = parser.parse_args(argv)

    mod_root = Path(args.mod_root).resolve() if args.mod_root else DEFAULT_MOD_ROOT
    out_dir = SCRIPT_DIR
    index_path = out_dir / INDEX_FILENAME
    kind_filter = normalize_kind(args.kind)

    # 1. --rebuild
    if args.rebuild:
        idx = build_index(mod_root, out_dir)
        st = idx["stats"]
        print("=== 索引与全量清单重建完成 ===")
        print(f"模组目录: {mod_root}")
        print(f"Triggers: {st['trigger_files_total']} 文件（非空 {st['trigger_files_non_empty']} / 0字节占位 {st['trigger_files_empty']}），共 {st['total_triggers']} 条定义")
        print(f"Effects : {st['effect_files_total']} 文件（非空 {st['effect_files_non_empty']} / 0字节占位 {st['effect_files_empty']}），共 {st['total_effects']} 条定义")
        print(f"总计    : {st['total_files']} 文件，{st['total_items']} 条定义（解析异常: {len(st['parse_anomalies'])}）")
        print(f"分类对账: 通用 {st['universal_items']}（全局 {st['global_items']} + 跨国共享 {st['regional_items']}，含跨文件寄生全局 {st['cross_hosted_global_items']}） + TAG专属 {st['tag_items']}（{st['active_tag_count']} 个TAG，含跨文件存放 {st['cross_hosted_tag_items']}） = {st['universal_items'] + st['tag_items']}")
        print(f"重名冲突: {st['duplicate_total_names']} 处（Triggers {st['duplicate_trigger_names']} + Effects {st['duplicate_effect_names']}）")
        print(f"已写入  :\n  - {out_dir / INDEX_FILENAME}\n  - {out_dir / GLOBAL_MD_FILENAME}\n  - {out_dir / TAG_MD_FILENAME}")
        if st["parse_anomalies"]:
            print("[警告] 发现解析异常：")
            for a in st["parse_anomalies"]:
                print(f"  ! {a}")
        # 如果同时带了查询参数则继续执行查询，否则直接返回
        if not any([args.search, args.tag, args.only_global, args.dups, args.show, args.list_domains, args.list_tags, args.stats, args.domain]):
            return 0

    index_obj = load_index(index_path)

    if args.stats:
        st = index_obj["stats"]
        print(json.dumps(st, ensure_ascii=False, indent=2))
        return 0

    if args.list_domains:
        print("=== 通用功能域清单（--global --domain <代号>） ===")
        for slug, meta in sorted(index_obj["domains"].items(), key=lambda kv: kv[1]["order"]):
            print(f"  {meta['order']:2d}. {slug:20s} | {meta['name_zh']}  (T={meta['triggers']}, E={meta['effects']}, 合计={meta['total']})")
        return 0

    if args.list_tags:
        print("=== TAG 专属总览（--tag <TAG>） ===")
        for t, tm in sorted(index_obj["tags"].items()):
            extra = ""
            if tm["cross_hosted_files"]:
                extra += f"  [跨文件: {','.join(tm['cross_hosted_files'])}]"
            if tm["hosted_global_count"]:
                extra += f"  [寄生全局API: {tm['hosted_global_count']}]"
            print(f"  {t:4s} {tm['name_zh']:18s} | T={tm['triggers']:3d} E={tm['effects']:3d} 合计={tm['total']:3d}{extra}")
        return 0

    if args.show:
        cmd_show(index_obj, mod_root, args.show, kind_filter)
        return 0

    if args.dups:
        cmd_dups(index_obj, kind_filter)
        return 0

    # 拆分多关键词（支持 --search "a b" 与 --search a b）
    search_tokens: List[str] = []
    if args.search:
        for chunk in args.search:
            for tok in chunk.strip().split():
                if tok:
                    search_tokens.append(tok.lower())

    if args.tag:
        # --tag 默认放宽展示上限，除非用户显式传了非默认 --limit
        eff_limit = args.limit if "--limit" in (argv or sys.argv[1:]) else 200
        cmd_tag(index_obj, args.tag, kind_filter, search_tokens, eff_limit)
        return 0

    if args.only_global or args.domain or search_tokens:
        pool = index_obj["items"]
        title_parts: List[str] = []

        if args.only_global:
            pool = [it for it in pool if it["scope_tier"] in ("global", "regional")]
            title_parts.append("通用（全局+跨国共享）")

        if args.domain:
            dq = args.domain.strip().lower()
            matched_domains = {
                slug
                for slug, meta in index_obj["domains"].items()
                if dq in slug.lower() or dq in meta["name_zh"].lower()
            }
            if not matched_domains:
                print(f"[错误] 未匹配到功能域 `{args.domain}`，请用 --list-domains 查看有效代号。", file=sys.stderr)
                return 2
            pool = [it for it in pool if it["domain"] in matched_domains]
            title_parts.append(f"功能域={','.join(sorted(matched_domains))}")

        if kind_filter:
            pool = [it for it in pool if it["kind"] == kind_filter]
            title_parts.append(f"类型={kind_filter}")

        if search_tokens:
            scored = [(item_search_score(it, search_tokens), it) for it in pool]
            pool = [
                it
                for sc, it in sorted(
                    scored,
                    key=lambda x: (-x[0], -x[1]["call_count"], x[1]["name"].lower()),
                )
                if sc > 0
            ]
            title_parts.append(f"关键词={' '.join(search_tokens)}")
        else:
            pool = sorted(
                pool,
                key=lambda x: (
                    DOMAINS.get(x["domain"], {}).get("order", 99),
                    0 if x["kind"] == "trigger" else 1,
                    -x["call_count"],
                    x["name"].lower(),
                ),
            )

        print_items_table(pool, args.limit, " / ".join(title_parts) or "检索结果")
        return 0

    parser.print_help()
    return 0


if __name__ == "__main__":
    sys.exit(main())
