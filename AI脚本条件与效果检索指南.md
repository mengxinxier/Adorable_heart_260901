# 钢铁萌心（Adorable_heart_260901）AI 脚本化条件与效果检索指南

适用仓库：`C:\1\HOI MOD\Paradox Interactive\Hearts of Iron IV\mod\Adorable_heart_260901`

本指南面向执行 HOI4 编改任务的 AI Agent，覆盖 `common/scripted_triggers/` 与 `common/scripted_effects/` 全仓 **138 个文件、2,807 项定义**（已清理全部 20 处历史重名覆盖冲突，当前 **0 重名**），严格区分**「通用（全局 + 跨国共享）」**与**「TAG 专属」**双层架构。本文件作为**顶层路由手册**，负责给出高频 API 调用契约、避坑警示、跨文件寄生映射与历史修复说明；穷举级全量清单与源码回源由配套零依赖工具 `工具/ai脚本速查表/query_scripted.py` 承接。

---

## 一、AI Agent 自助检索 SOP（3 步铁律）

> **何时必查**：编写任何国策（`national_focus`）、事件（`events`）、决议（`decisions`）、GUI（`scripted_guis`）、`on_actions` 或动态修正前，**严禁凭记忆猜函数名、严禁绕过已有系统重复造轮子、严禁盲扫万行 `.txt`**。

### Step 1：先判归属层并查本指南对应章节

1. 属于**省份归属/造核/吞并傀儡/UBS 银行/经济阵营/超事件/右下弹窗/换 TAG/人物退场/法案/州等级/科技复制/外交门控/AI 强弱判定** → 查**「第一部分：通用」**（特别关注**跨文件寄生通用接口**与**易拼错真实名称**）。
2. 属于**特定国家专属机制** → 先查**「第二部分 2.1 跨文件寄生速查表」**（防止 `DEN`/`FIN`/`RUS`/`TUR`/`RIS`/`AST`/`SAU` 等按文件名漏查），再查对应大区 TAG 导航。

### Step 2：用零依赖 CLI 秒查精确名称与源码片段

所有命令在模组根目录执行（Python 3 零第三方依赖，内置 UTF-8 输出防 Windows 终端乱码）：

```powershell
# 1) 中英文多关键词 AND 检索（大小写不敏感，支持查注释与中文说明）
python 工具/ai脚本速查表/query_scripted.py --search 顺从度 造核
python 工具/ai脚本速查表/query_scripted.py --search UBS 负债
python 工具/ai脚本速查表/query_scripted.py --search 洞庭暗流

# 2) 按通用功能域查询（--list-domains 可查看全部 10 个域代号）
python 工具/ai脚本速查表/query_scripted.py --global --domain economy_ubs --limit 30
python 工具/ai脚本速查表/query_scripted.py --global --kind trigger --search 经济阵营

# 3) 按 TAG 查该国全部专属接口（自动聚合跨文件宿主，--list-tags 查看全表）
python 工具/ai脚本速查表/query_scripted.py --tag WUH
python 工具/ai脚本速查表/query_scripted.py --tag DEN
python 工具/ai脚本速查表/query_scripted.py --tag RUS

# 4) 回源直打目标定义在源文件中的精确代码片段与行号（调用前必做！）
python 工具/ai脚本速查表/query_scripted.py --show adorable_heart_prompt_alert_operation

# 5) 巡检重名覆盖冲突（当前已归零）/ 索引总览 / 增删脚本后重建索引（幂等，~10 秒）
python 工具/ai脚本速查表/query_scripted.py --dups
python 工具/ai脚本速查表/query_scripted.py --stats
python 工具/ai脚本速查表/query_scripted.py --rebuild
```

> **原生无 Python 后备检索**（严禁全量读取万行文件，仅定向扫行号）：
> `Select-String -Path "common\scripted_effects\*.txt","common\scripted_triggers\*.txt" -Pattern "^\w*关键词\w*\s*="` 或 `rg -n "^[A-Za-z0-9_]*关键词[A-Za-z0-9_]*\s*=" common/scripted_triggers common/scripted_effects`。

### Step 3：写代码前 3 项必核

1. 用 `--show <精确名称>` 核对**精确拼写**（保留模组固有拼写如 `tranfer`/`Winodw`/`accacker`/`pubilcity`，**严禁“自动纠错”**）。
2. 核对**要求作用域**（`Country` / `State` / `Character` / `MIO`）及**隐式前置变量**（如 `PREV`、`tag_to_release`、`target`、`temp_*`、`global.previous_compliance`）。
3. 核对是否在**重名覆盖表**或**原版废弃黑名单**中，确认实际生效版本。

### 配套全量索引资产指针

| 文件路径（相对模组根目录） | 内容与用途 |
|---|---|
| `工具/ai脚本速查表/query_scripted.py` | 零依赖检索与 `--rebuild` 索引重建工具（支持 `--search`/`--global`/`--domain`/`--tag`/`--kind`/`--show`/`--dups`/`--limit`/`--stats`） |
| `工具/ai脚本速查表/scripted_index.json` | 100% 机读全量索引（含全部 138 文件、2,807 定义、行号区间、作用域、变量依赖、全仓调用次数、16 占位文件、0 处重名） |
| `工具/ai脚本速查表/通用全量清单.md` | 全部 **852** 条通用（全局 736 + 跨国共享 116）脚本化条件与效果按 10 大功能域完整列举 |
| `工具/ai脚本速查表/TAG专属全量清单.md` | 全部 **1,955** 条 TAG 专属定义按 74 个 TAG 字母序完整列举（已纠正跨文件宿主归属） |

---

## 二、全仓统计全景 & 「通用 vs TAG 专属」双层架构总览

### 2.1 全仓精确对账（100% 互斥无遗漏）

| 维度 | Triggers（`common/scripted_triggers/`） | Effects（`common/scripted_effects/`） | 合计 |
|---|---:|---:|---:|
| **文件总数** | 62（非空 47 + **0 字节屏蔽占位 15**） | 76（非空 75 + **0 字节屏蔽占位 1**） | **138**（含 16 个 0 字节文件） |
| **定义总数** | **857** | **1,950** | **2,807** |
| **层级一：通用大类**（`通用全量清单.md`） | 508 | 344 | **852**（全局 `global` 736 + 跨国共享 `regional` 116；含 **58** 条跨文件寄生通用接口） |
| **层级二：TAG 专属**（`TAG专属全量清单.md`） | 349 | 1,606 | **1,955**（覆盖 **74** 个专属 TAG，另 `ROP` 独立文件内仅 1 项全局经济阵营；含 **161** 条跨文件宿主条目） |
| **重名覆盖冲突**（`--dups`） | **0 处** | **0 处** | **0 处**（原 20 处已于 2026-12-19 全部清理，见第三部分） |

### 2.2 通用层 10 大功能域（`--global --domain <代号>`）

| 域代号（`--domain`） | 功能域说明 | T / E / 合计 | 指南章节 |
|---|---|---:|---|
| `territory_region` | 省份控制 / 归属 / 盟友 / 地缘大区判定 | 117 / 0 / **117** | 第一部分 1.1 |
| `integration_core` | 顺从度造核与整合 / 抵抗系统 | 5 / 33 / **38** | 第一部分 1.2 |
| `annex_puppet` | 命运吞并 / 释放傀儡 / 领土转交系统 | 203 / 28 / **231** | 第一部分 1.3 |
| `economy_ubs` | UBS 银行 / 财政经济 / 经济阵营系统 | 7 / 98 / **105** | 第一部分 1.4 |
| `ui_events_tag` | 超事件 / 右下角弹窗 / 开局欢迎 UI / 换 TAG 与音乐 | 7 / 12 / **19** | 第一部分 1.5 |
| `character_faction` | 人物退场与内阁 / 国家与阵营身份判定 | 35 / 5 / **40** | 第一部分 1.6 |
| `laws_tech_sp` | 法案 / 州等级 / 科技复制 / 特殊工程 / 特种兵 / 源翠石与核打击 | 8 / 65 / **73** | 第一部分 1.7 |
| `diplomacy_war_ai` | 外交全局门控 / 和平退盟 / AI 宣战准备与强弱判定 | 43 / 31 / **74** | 第一部分 1.8 |
| `rank_buff_legacy` | 修正总览排行 / 阵营科研共享 / 原版及 R56 通用工具 | 6 / 33 / **39** | 第一部分 1.9 |
| `regional_shared` | 跨国共享区域与专题（南美换装 / 中国 / 北美 / 北欧 / 基沃托斯 / 中美加勒比） | 77 / 39 / **116** | 第一部分 1.6 & 1.9 |

### 2.3 全部 16 个 0 字节原版屏蔽占位文件（严禁误删！）

> HOI4 模组通过同名 **0 字节空文件**覆盖屏蔽游戏本体/DLC 原版脚本；误删会导致引擎加载原版文件并引发大量 `error.log` 报错或 CTD。以下 16 文件均属正常机制，**切勿删除，也勿误判为漏扫**：

| 相对路径（`common/` 下） | 屏蔽对象 | 该 TAG 实际有效脚本去向 |
|---|---|---|
| `scripted_triggers/00_scripted_triggers_FR_loc.txt`、`laws_war_support.txt` | 原版法语辅助 / 战支法案 | 全局屏蔽（无替代） |
| `scripted_triggers/AFG_scripted_triggers.txt`、`POL_scripted_triggers.txt` | 原版 AFG / POL 触发器 | 各自有效效果在同名 `*_scripted_effects.txt` |
| `scripted_triggers/AST_scripted_triggers.txt` | 原版 AST 触发器 | 寄生于 `scripted_effects/adorable_heart_scripted_effects.txt:L2-92` |
| `scripted_triggers/AUS_scripted_triggers.txt` + `scripted_effects/AUS_scripted_effects.txt` | 原版/GTD AUS 全部脚本 | 寄生于 `GER_scripted_triggers.txt:L1,144` 与 `GER_scripted_effects.txt:L1-65` |
| `scripted_triggers/DEN_scripted_triggers.txt`、`FIN_scripted_triggers.txt`、`ICE_scripted_triggers.txt` | 原版/AAT 北欧触发器 | DEN/FIN 寄生于 `NORDIC_scripted_triggers.txt` & `NORDIC_scripted_effects.txt` |
| `scripted_triggers/TUR_scripted_triggers.txt` | 原版/BftB 土耳其触发器 | 全部 7 个 TUR 触发器寄生于 `Middle_East_scripted_triggers.txt:L45-165` |
| `scripted_triggers/{BEL,CONGO,INS,PHI,SIA}_scripted_triggers.txt`（5 个） | 原版 5 国触发器 | 纯屏蔽原版（无专属触发器） |

---

## 第一部分：通用脚本化条件与效果（全局 736 + 跨国共享 116 = 852 项）

> ### 🚨 必看高亮 A：跨文件寄生的全局通用接口（物理在国家文件，实为全仓共用！）
>
> | 通用功能 | 实际宿主文件（`common/` 下） | 关键接口名称与行号 |
> |---|---|---|
> | **UBS 扣款并自动赤字转负债**（9 档，14+ 国 80+ 调用） | `scripted_effects/FRA_scripted_effects.txt` | `COST_{800,500,400,300,200,150,100,50,20}_UBS_LOAD`（L3617-3805） |
> | **AI 宣战强弱评估**（24+ 文件 74 调用） | `scripted_triggers/SOV_scripted_triggers.txt` | `is_stronger_than_ROOT_and_not_vulnerable*`、`faction_leader_*`、`overlord_*`、`default_attack_AI_trigger_FROM*`（L55-220） |
> | **州归属与控制高频四件套** | `scripted_triggers/china_scripted_triggers.txt` | `is_controlled_by_ROOT_or_subject`（L1，已去重为唯一定义）、`is_owned_by_ROOT_or_subject`（L13）、`is_controlled_and_owned_by_ROOT`（L25）、`is_controlled_and_owned_by_ROOT_or_subject`（L33） |
> | **20 大经济阵营成员与 GDP 刷新** | 分散在 15 个国家/地区 `*_scripted_effects.txt` | 见 1.4 节 20 个 `token:eco_*` 全表（如 `wto_effect` 在 ENG、`comecon_effect` 在 SOV、`WSDO_effect` 在 FRA 等） |
> | **核打击 Raid / 第三国际西线 / 共产国际军援** | `GER_` / `FRA_` / `SOV_` / `PRC_scripted_effects.txt` | `bathe_in_hellfire_nuclear/thermonuclear`（GER:L1989/2021）、`Build_or_add_to_third_international_westline`（FRA:L4032）、`gain_comintern_arms_aid`（SOV:L1137）/`_from_FROM`（PRC:L371） |

> ### 🚨 必看高亮 B：高频易拼错通用真实名称（调用时严禁“自动纠错”！）
>
> | 常见误写（会失效或变语义！） | 模组真实定义名 | 文件:行号 |
> |---|---|---|
> | `subject_state_transfer_to_ROOT`（想收回附庸地） | **`subject_state_tranfer_to_ROOT`**（无 `s`！有 `s` 版行为完全不同，见 1.3） | `adorable_heart_scripted_effects.txt:L530` |
> | `Adorable_Heart_Welcome_Window_*` | **`Adorable_Heart_Welcome_Winodw_*`**（`Winodw`） | `00_scripted_triggers.txt:L1092-1125` |
> | `THIS/FROM_country_is_defender_and_ROOT_is_attacker` | **`THIS/FROM_country_is_defender_and_ROOT_is_accacker`**（`accacker`） | `00_adorable_heart_scripted_effects.txt:L1680,1717` |
> | `ubs_loan`（债务变量） | **`ubs_load`**（变量与 `COST_*_UBS_LOAD` 均为 `load`） | `UBS_scripted_effects.txt` / `FRA_scripted_effects.txt` |
> | `economic_debuff_calculation` / `modifier` | **`econmic_debuff_calculation`** / **`econmic_debuff_modifer`** | `UBS_scripted_effects.txt:L615,683` |
> | `AHES_Refresh_income_diplo_factor` | **`AHES_Refresh_income_dipol_factor`** / `AHES_Refresh_outcome_dipol` | `UBS_scripted_effects.txt:L65,382` |
> | `SF_marine_demolition_effect` | **`SF_marine_demoliton_effect`**（缺 `i`） | `00_scripted_effects.txt:L4135` |
> | `is_in_China_united_front` | **`is_in_China_unit_font`**（`unit_font`） | `Generic_scripted_triggers.txt:L120` |

---

### 1.1 省份控制、归属、盟友与地缘大区判定（`territory_region`，117 项）

| 精确名称 | 文件:行号 | 作用域 | 核心语义与避坑要点 |
|---|---|---|---|
| `is_controlled_by_ROOT_or_subject` | `china_scripted_triggers.txt:L1-11`（唯一定义） | **State** | 342 用。名义控制者为 `ROOT` 或其附庸（不要求全格控制；tooltip 为 `KR_controlled_by_ROOT_or_subject`） |
| `state_is_fully_controlled_by_ROOT_or_subject` | `00_scripted_triggers.txt:L733-744` | **State** | 105 用。要求 `ROOT` 或其附庸**100% 完全控制该州所有格子**（建厂/吞并推荐） |
| `state_is_fully_controlled_by_ROOT_or_subject_faction` | `00_scripted_triggers.txt:L747-758` | **State** | 54 用。**名实不符坑**：只查 `ROOT` 或同阵营（`is_in_faction_with = ROOT`），**不查非同阵营附庸** |
| `is_controlled_by_ROOT_or_ally` | `00_scripted_triggers.txt:L307-318` | **State** | 361 用。名义控制者为 `ROOT`、附庸或同阵营盟友 |
| `is_owned_by_ROOT_or_subject` / `owns_or_subject_of` | `china_scripted_triggers.txt:L13-23` / `00_:L478` | **State** | 91 用 / 44 用。仅查所有权（不查控制权），逻辑等价，全仓更常用前者 |
| `is_controlled_and_owned_by_ROOT` / `_or_subject` | `china_scripted_triggers.txt:L25-39` | **State** | 38 用 / 43 用。同时要求所有权与控制权均归 `ROOT`（或分别归 `ROOT`/附庸） |
| `is_claim_or_core_of_ROOT` / `is_valid_annexation_state` | `annex_scripted_triggers.txt:L44-50, L67-78` | **State** | 409 用 / 903 用。`is_claim_or_core_of_ROOT` 已修复为查州作用域 `has_variable = can_integrate_@ROOT`（含宣称/核心/整合中）；`is_valid_annexation_state` = 自拥且非宣称/核心/整合中 |
| `add_core_of_ROOT` *(Effect)* | `00_adorable_heart_scripted_effects.txt:L1436-1444` | **State** | 46 用。先去 `ROOT` 宣称再加核，替代裸 `add_core_of = ROOT` 防残留宣称图标 |
| `is_ally_of_ROOT` / `is_independent_ally_of_ROOT` | `annex_scripted_triggers.txt:L1-10, L31-41` | **Country** | 773 用 / 41 用。`exists = yes` 且同阵营或附庸关系，**严格排除 `ROOT` 自身**；后者额外要求 `is_subject = no` |
| `is_ally_of_FROM_or_FROM` / `is_free_or_subject_of_root` | `annex_:L12-21` / `00_:L299-304` | **Country** | 前者含 `FROM` 自身；后者校验目标非第三方附庸 |
| `state_has_any_resource` / `kzlldy_state` | `00_scripted_triggers.txt:L798-825, L761-771` | State / **Country** | 前者查 6 种基础资源（不含源翠石/煤）；`kzlldy_state` **注释误标 State 实为 Country**（内部写 `controls_state`） |

- **地缘大区三套文件选型**：
  - **`GD_territorial_mark.txt`（34 项，全 State 作用域）**：按**萌心新地图州 ID** 手工划定的欧亚领土块（如 `is_Germany_state`、`is_Kivotos_state`、`is_Fantasy_township_state`、`is_small_poland_state`、`is_outer_Amur_region`），**欧亚新内容优先用本文件**。
  - **`_region_scripted_triggers.txt`（66 项）**：L2-563 为 KR 移植 State 区域判定（47 项，含唯一定义的 `is_germany`/`is_north_germany`/`is_rhineland`/`is_full_germany`/`is_core_austria`），L568-786 为大洲与同洲判定（**已修复为基于 `capital_scope = { is_on_continent = ... }` 实时判定**，不再依赖空旗标），L788-835 为萌心新增 5 项（`is_BA_state`、`is_SIA_state`、`is_AST_state`[70 用]、`is_Pacific_Islands_state`、`has_valid_north_germany_annexation_state`）。
  - **海域判定（`00_scripted_triggers.txt`）**：地中海 `state_is_in_the_mediterranean_sea`（L591）；北欧三海优先用 `is_danish_belt_state_adb`（L1016）、`state_is_in_the_baltic_sea_adb`（L1034）、`is_scandinavian_northern_sea_state_adb`（L1076）。

---

### 1.2 顺从度造核与整合系统（`integration_core`，38 项）

**底层机制**：在**州作用域**写入 `can_integrate_@<整合国TAG> = 50`（或 `80`）→ 启用虚拟抵抗国 **`XXA`** 与占领法 `territorial_integration` → 顺从度达标（>50% / >80%）且 `is_owned_by = ROOT` 时由 `common/resistance_compliance_modifiers/compliance_modifiers.txt` 自动触发 `add_state_core_upon_reaching_compliance_threshold` 完成造核、去宣称、联动不可通行州并弹窗通知。

| 精确名称 | 文件:行号 | 要求作用域 | 隐式外层/前置变量 | 用途与坑点 |
|---|---|---|---|---|
| `enable_country_integration_50_compliance` / `_80_` | `00_integration_scripted_effects.txt:L1-5, L7-11` | **目标国 (Country)** | **`PREV` 必为整合国** | 80 / 96 用。将目标国全部核心州对 `PREV` 开放 50%/80% 顺从度造核 |
| `enable_state_integration_50_compliance` / `_80_` | `00_integration_scripted_effects.txt:L85-89, L91-95` | **单州 (State)** | **`PREV` 必为整合国** | 238 / 331 用。对当前州开放 50%/80% 顺从度造核 |
| `copy_integration_of_TARGET` | `00_integration_scripted_effects.txt:L166-184` | **接收国 (Country)** | `set_temp_variable = { target = <源TAG> }` | 复制源国在全图所有州上的 50/80 整合资格（如 `FOR` 复制 `ROC`） |
| `disable_state_integration` / `disable_country_integration` | `00_integration_scripted_effects.txt:L127-143, L61-83` | **单州 (State)** / **目标国 (Country)** | `PREV` = 整合国 | 关闭单州/目标国顺从度整合（L75 `clear_variable = can_integrate_@PREV.PREV` 已修复作用域错误） |
| `clear_cores_of_tag_if_possible` | `00_integration_scripted_effects.txt:L255-267` | **灭亡国 (Country)** | `exists = no` | 清除灭亡国所有非唯一核心及宣称 |
| `clear_integration_alert` / `update_integration_progressbar` | `00_alert_scripted_effects.txt:L22-42` | **Country** | 需变量 `target` | 维护右下角造核通知进度条（`generic.19`） |
| `NA_enable_state_integration_by_language` | `NA_scripted_effects.txt:L3-18` | **单州 (State)** | `PREV` = 北美整合国 | 北美共用：同语种开 50%，异语种开 80%（依赖 `NA_is_same_language_state_as_PREV`） |

```paradox
# ✅ 示范 1：让 ROOT 对 GER 全部核心州开 50% 顺从度造核（必套目标国作用域！on_startup 无 ROOT 时需外层包整合国）
GER = { enable_country_integration_50_compliance = yes }
# ✅ 示范 2：在国策/事件/决议中对【已占领州】开单州整合（必先备份 compliance，防 start_state_integration_resistance 清零顺从度！）
64 = {
    set_variable = { global.previous_compliance = compliance } # 🚨 致命保底！不写会把已有顺从度重置为 0
    enable_state_integration_50_compliance = yes
}
# ✅ 示范 3：复制另一国全套整合资格
set_temp_variable = { target = ROC }
copy_integration_of_TARGET = yes
```

---

### 1.3 命运吞并、释放傀儡与领土转交（`annex_puppet`，231 项）

- **`annex_scripted_triggers.txt`（204 项）**：前 8 项通用条件（L1-78）+ **155 项 `can_release_<TAG/区域>`**（State 作用域，供 `check_potential_annexations` 匹配锚点州与排重）+ **41 项 `should_release_<TAG>_first`**（Country 作用域，先大国后小国顺序控制）。
- **`annex_scripted_effects.txt`（23 项）核心 API**：

| 精确名称 | 文件:行号 | 作用域 | 前置变量/标志 | 真实行为与避坑 |
|---|---|---|---|---|
| `release_targeted_tag` | `annex_scripted_effects.txt:L1-237` | Country (`ROOT`) | `set_temp_variable = { tag_to_release = <TAG> }` | 268 用。移交非宣称/非核心/非保留的 `tag_to_release` 核心州（战时保敌占线），调用 `puppet_released_tag` |
| `puppet_released_tag` | `annex_scripted_effects.txt:L308-323` | Country (`ROOT`) | `var:tag_to_release` | 傀儡化目标、去 cosmetic_tag、刷新国策布局、**`inherit_technology = ROOT`** + `recheck_annexations = yes` |
| `puppet_released_tag_and_old_govern` | `00_adorable_heart_scripted_effects.txt:L1587-1678` | Country (`ROOT`) | `var:tag_to_release` | 保留目标国原执政党与四党支持率（L1590-1609 已修为读 `THIS` 非 `ROOT`），但**不继承科技也不重检吞并** |
| `remove_targeted_core` | `annex_scripted_effects.txt:L239-252` | 任意 | `var:tag_to_release` | 147 用。清除全图属于 `var:tag_to_release` 的核心与宣称 |
| `annexation_event_option_effect` | `annex_scripted_effects.txt:L413-416` | Country (`ROOT`) | 无 | **610 用**。清 `has_annexation_event_ongoing` 并立即重检，**每个命运吞并事件选项末尾必调** |
| `recheck_annexations` / `_immediate` | `annex_scripted_effects.txt:L355-392` | Country (`ROOT`) | 7 天防抖旗 | 延迟 1~4 天发 `annex.1` / 立即扫描全部自拥自控非核心州激活 `annexation_*_CONQ` |
| `occupy_{tiny,small,medium,large,huge,massive}_country` | `annex_scripted_effects.txt:L325-353` | Country (`ROOT`) | 无 | 扣 `-20 / -50 / -100 / -200 / -300 / -400 PP` 并调 `recheck_annexations = yes` |
| `add_claim_by_ROOT_if_has_no_core` / `_PREV_` | `annex_scripted_effects.txt:L275-293` | **State** | 无 | 311 用。无核无宣称时才加宣称 |
| `add_core_and_transfer_if_owned_else_add_claim` | `annex_scripted_effects.txt:L394-411` | **State** | `var:tag_to_release` | 39 用。**暗坑**：L406 `else_if` 里的加宣称语句已被注释，非 `is_valid_annexation_state` 时实际不加宣称 |
| `transfer_state_without_overriding_occupation` | `annex_scripted_effects.txt:L255-273`（已去重） | **State** | `var:tag_to_release` | 未全控时仅转所有权与非敌占格子，保护战时前线 |
| `GER/FRA/SOV/POL/JAP/CHI/NPT/ENG/KVO/ELF_state_country_core` | `hidden_state_core.txt:L1-777` | 任意 | 无 | 10 大区按需延迟注核器（命运吞并事件拆解大国前调用，防止开局核心过多） |

- **🚨 致命拼写与语义分歧：`subject_state_tranfer_to_ROOT` vs `subject_state_transfer_to_ROOT`**

| 精确名称 | 文件:行号 | 作用域 | 调用 | 真实行为（绝对不可混用！） |
|---|---|---|---:|---|
| **`subject_state_tranfer_to_ROOT`** / `_PREV`（**缺 `s`**） | `adorable_heart_scripted_effects.txt:L530-541` | **State** | 186 / 1 | **仅收回附庸所有地**：仅当 `owner = { is_subject_of = ROOT/PREV }` 时执行 `transfer_state_to`；否则无动作 |
| **`subject_state_transfer_to_ROOT`**（**有 `s`**） | `annex_scripted_effects.txt:L443-457` | **State** | 10 | **不查原主无条件改所有权**：若我方/盟友控制则直接移交，若敌占则只改 `set_state_owner` 保留敌占线 |

---

### 1.4 UBS 银行、财政经济与经济阵营系统（`economy_ubs`，105 项）

- **核心国库变量（Country 作用域）**：`ubs_save`（存款）、**`ubs_load`**（债务，拼写非 `loan`！）、`AHES_Total_income`（月收入）、`AHES_Total_outcome`（月支出）、`AHES_Net_income`、`Debt_ratio = ubs_load / (12 * max(AHES_Total_income, 1))`（`> 1` 挂 `econmic_debuff_modifer`）、`economy_faction_var`（`token:eco_*`，未入盟则未定义）。
- **隐藏调度器 `AHM` 强约束**：`UBS_on_actions.txt` 由 `AHM` 调度开局与月度全局经济结算（`AHM_economy_schedule_startup/monthly` L4-56、`AHM_economy_process_settlement` L58-73、`AHES_calculate_world_economy` L111-134、`AHES_apply_world_settlement` L136-243，月债务复利 `×1.005`）。**`AHM` 必须存活**，否则 `AHM_economy_request_refresh`（L75，同日幂等刷新）/ `AHES_Refresh_income_and_outcome`（`UBS_:L815`）与 `compute_global_gdp`（`UBS_:L477`）均静默跳过。手动改存款/债务后可调 `UBS_bank_icon_frames`（`UBS_:L738`，94 用）立即刷新 UI 图标帧；`econmic_debuff_calculation`（`UBS_:L615`）刷新负债惩罚；`Load_list_of_economy_faction_members`（`00_adorable_heart_scripted_effects.txt:L1920`）加载成员表。

#### 💵 国库增减与扣款转债实战对比（重点！）

- **直接增款（`00_adorable_heart_scripted_effects.txt:L657-691`）**：`HCP_banknote_printing_{small,medium,large}`（+50/+100/+150）、`HCP_add_banknote_{50,100,125,150,175,200}`。
- **扣款并自动赤字转负债——两套全仓通用接口对比**：

| 对比维度 | `HCP_subtract_banknote_<X>`（`00_adorable_heart_scripted_effects.txt:L693-817`） | `COST_<X>_UBS_LOAD`（**寄生于 `FRA_scripted_effects.txt:L3617-3805`**） |
|---|---|---|
| 可用面额（各 9 档） | `10, 25, 50, 100, 125, 150, 175, 200, 500` | `20, 50, 100, 150, 200, 300, 400, 500, 800` |
| 全仓调用 | 16 次 | **84 次，14+ 国通用**（`COST_200_UBS_LOAD` 达 42 次） |
| 余额足够判定 | `ubs_save > (X - 0.001)`（浮点容差） | `NOT = { check_variable = { ubs_save < X } }`（精确 `>= X`） |
| 不足转债实现 | 设 `UBS_temp_var = X` → 调 `AH_UBS_fiscal_deficit`（L819-824） | 无中间变量原子三步：`ubs_save += -X; ubs_load -= ubs_save; clamp(ubs_save, min=0)` |
| 非标金额自定义 | 可直接 `set_variable = { UBS_temp_var = <任意数> } AH_UBS_fiscal_deficit = yes` | 或直接内联三行原子写法（如 `ARF_pay_x_num_ubs` 用 `ubs_pay`） |

#### 经济阵营条件 & 全部 20 个 `token:eco_*` 跨文件刷新函数

- **通用条件（`Generic_scripted_triggers.txt`）**：`not_in_any_economy_faction`（L567，33 用，查无 `economy_faction_var`）、`is_in_the_same_economy_faction_with_overlord`（L594，28 用）。AI 借贷条件 `adorable_heart_jingji_1~5`（L264-446，注意工厂数恰好等于 30/50/70 时有边界夹缝恒真坑）。
- **全部 20 个经济阵营与寄生刷新效果**（成员变动后必调对应刷新函数）：

| # | `economy_faction_var` Token | 中文名 | 刷新/管理函数及精确文件:行号 |
|---:|---|---|---|
| 1 | `token:eco_WTO` | 世界贸易组织 | `wto_effect` / `Wto_leader_modifier_effect`（`ENG_scripted_effects.txt:L4310,4326`） |
| 2 | `token:eco_CMEA` | 经济互助委员会 | `comecon_effect` / `comecon_leader_modifier_effect`（`SOV_scripted_effects.txt:L1685,1699`） |
| 3 | `token:eco_Berlin_Economic_Agreement` | 柏林经济协定 | `DVL_Berlin_Economic_Agreement_effect`（`DVL_scripted_effects.txt:L5105`） |
| 4 | `token:eco_Vienna_Convention` | 维也纳公约 | `Vienna_Convention_effect`（`GER_:L1814`）；`KMS_join_vienna_convention_effect`（`KMS_:L1106`） |
| 5 | `token:eco_Rose_International` | 玫瑰国际 | `Rose_International_effect` / `GEU_Rose_International_modifier_effect`（`GER_:L1840,1804`） |
| 6 | `token:eco_Customs_Union` | 关税同盟 | `Customs_Union_effect`（`GER_scripted_effects.txt:L1827`） |
| 7 | `token:eco_China_tribute_system` | 天朝朝贡体系 | `China_tribute_system_effect` / `*_leader_modifier_effect`（`CHI_:L3446,3483`） |
| 8 | `token:eco_Greater_East_Asia_Coprosperity_Sphere` | 大东亚经济圈 | `Greater_East_Asia_Coprosperity_Sphere_effect`（`JAP_scripted_effects.txt:L337`） |
| 9 | `token:eco_American_Economic_Union` | 美洲经济联盟 | `American_Economic_Union_effect`（`NFA_scripted_effects.txt:L120`） |
| 10 | `token:eco_generic_economy_faction` | 通用经济阵营 | `generic_economy_faction_effect`（`00_adorable_heart_scripted_effects.txt:L1956`） |
| 11 | `token:eco_FourSeasons` | 四季盟约 | `FourSeasons_effect`（`ELF_scripted_effects.txt:L11`） |
| 12 | `token:eco_WSDO` | 波长同步防御条约组织 | `WSDO_effect`（`FRA_scripted_effects.txt:L4476`） |
| 13 | `token:eco_Shanghai_Cooperation_Organization` | 上海合作组织 | `Shanghai_Cooperation_Organization_effect` / `*_leader_modifier_effect`（`ROC_:L3672,3687`） |
| 14 | `token:eco_Arab_League` | 阿拉伯中东国家联盟 | 无独立刷新函数，直接调 `compute_global_gdp`（`UBS_scripted_effects.txt:L477`） |
| 15 | `token:eco_ankara_agreement` | 安卡拉协定 | `AH_init/join_ankara_agreement` / `ankara_agreement_effect`（`Middle_East_:L2617-2644`） |
| 16 | `token:eco_Friendship_mutual_aid_faction` | 同谊互助协定 | `Friendship_mutual_aid_faction`（`ROP_scripted_effects.txt:L1`） |
| 17 | `token:eco_ONM` | 平安京经济体系 | `onm_eco_system_effect` / `*_leader_modifier_effect`（`ONM_:L565,575`） |
| 18 | `token:eco_European_Community` | 欧洲共同体 | `European_Community_effect` + `join/found/upgrade/sync_*`（`GER_:L1856-1986`） |
| 19 | `token:eco_African_Front` | 非洲阵线经济共同体 | `African_Front_effect` + `join/found/upgrade/sync_*`（`YSS_:L2927-3056`） |
| 20 | `token:eco_Hanseatic_Iron_League` | 铁血汉萨同盟 *(新增)* | `KMS_found_hanseatic_iron_league_effect`（`KMS_:L1117`）；已补入 `AHES_on_annex_refresh_economy_faction`（`AHM_:L333`） |

---

### 1.5 超事件、右下角弹窗、开局欢迎 UI 与换 TAG（`ui_events_tag`，19 项）

| 精确名称 | 文件:行号 | 作用域 | 前置变量与避坑要点 |
|---|---|---|---|
| `adorable_heart_fire_super_event` | `adorable_heart_super_event.txt:L2-48` | **Country** (437 用) | 必先 `set_variable = { adorable_heart_super_event_var = <正整数ID> }`。**联机铁律**：仅当 `THIS = { is_ai = no }` 才弹窗播乐！触发超事件的新闻必写 **`major = no`** + 上游 `hidden_effect = { every_country = { limit = { is_ai = no } news_event = { id = ... days = 1 } } }`，并在每个可见 `option` 触发；勿用 `major = yes`（联机客户端 0/36 失效） |
| `adorable_heart_clr_super_event_flag` / `*_fire_super_event_music` / `fire_super_event_note_music` | `adorable_heart_super_event.txt:L56-94` | Country | 关闭超事件 UI、按 `adorable_heart_super_event_var` 播 `super_event_<ID>`、历史记录簿重播 |
| `adorable_heart_prompt_alert_operation` | `adorable_heart_prompt_alert_scripted_effect.txt:L1-47` | **玩家 Country** (23 用) | 右下角自定义弹窗总入口（官方案例见 `adorable_heart_test` L50-66）。**作用域暗坑**：L4 判 `ROOT = { is_ai = no }` 但写入 `THIS` 的数组，**严禁在外国作用域内直接调**！ |
| `Adorable_Heart_Welcome_Winodw_{Production_Team_Announcement,Country_History,Local_History,World_History,Route_Guide}` | `00_scripted_triggers.txt:L1092-1125` | Country | **⚠️ 拼写 `Winodw`**！开局欢迎窗 5 个页签互斥显示条件 |
| `wants_world_news` | `Generic_scripted_triggers.txt:L562-564` | 任意 | 205 用，恒 `always = yes`，世界新闻标准 `trigger` 门面 |
| `change_tag_from_ROOT` / `_PREV` | `adorable_heart_scripted_effects.txt:L543-565` | **新 TAG (Country)** | 59 / 3 用。若旧 TAG 是玩家则自动打开新 TAG 欢迎窗「路线指引」页再 `change_tag_from` |
| `reload_focus_tree` / `ah_music_start` | `00_adorable_heart_scripted_effects.txt:L646, L1386` | Country | 刷新国策树布局（`mark_focus_tree_layout_dirty = yes`）；为 SOV/ENG/GER/FRA/KMK/PRC/GRE 播开局曲 |

```paradox
# ✅ 右下角自定义弹窗标准写法（必在玩家 ROOT 作用域内调用，先清数组再按序压满 6 项）
ROOT = {
    if = {
        limit = { is_ai = no }
        clear_array = adorable_heart_prompt_alert_operations
        add_to_array = { adorable_heart_prompt_alert_operations = 17 } # ^0 弹窗类型 ID
        add_to_array = { adorable_heart_prompt_alert_operations = var_1 } # ^1~^5 → other_var1..5（无用填 0）
        add_to_array = { adorable_heart_prompt_alert_operations = 0 }
        add_to_array = { adorable_heart_prompt_alert_operations = 0 }
        add_to_array = { adorable_heart_prompt_alert_operations = 0 }
        add_to_array = { adorable_heart_prompt_alert_operations = 0 }
        set_temp_variable = { temp_tag = ENG }  # 可选：左国旗（不设默认 ROOT）
        set_temp_variable = { temp_tag2 = FRA } # 可选：右国旗（不设默认 ROOT）
        adorable_heart_prompt_alert_operation = yes
    }
}
```

---

### 1.6 人物退场、内阁、阵营标签与南美多国换装（`character_faction` 40 项 + 换装 58 项）

- **人物退场与内阁**：
  - `character_dead` / `character_retire`（`00_adorable_heart_scripted_effects.txt:L2116-2124`，**Character** 作用域，117/107 用）：底层均执行 `retire = yes`，仅玩家 tooltip 显示“死亡”或“退休”。
  - `AH_remove_character_all_country_leader_role`（`00_adorable_heart_scripted_effects.txt:L132-162`，**🚨 实为 Country 作用域！注释误标 character**）：遍历 `global.all_allowed_ideologies_array`（127 子意识形态，由 L1 `AH_create_all_allowed_ideologies_array` 初始化）移除 `random_character = { limit = { is_country_leader = yes } }` 的全部领袖身份（多领袖时具随机性）。
  - `this_character_remove_all_role`（`00_adorable_heart_scripted_effects.txt:L619-644`，**Character**）：移除 6 个顾问/军官内阁槽位，**不移除国家领袖或将领**（原版等价体 `remove_any_country_role_from_character` 在 `00_scripted_effects.txt:L4027`）。
  - `is_general_advisor`（`00_scripted_triggers.txt:L1174-1182`，**Character**，114 用）：判定是否持 5 个通用部长特质之一。
- **军事阵营与国家组判定（Country 作用域）**：
  - 14 个阵营判定（`Generic_scripted_triggers.txt:L1-141`）：`is_in_third_international`（82 用）、`is_in_ally`（25 用）、`is_in_axis`（9 用）、`is_in_Imperial_Front`（7 用）、`is_in_third_international_westline`、`is_in_CSAW_faction`、`is_in_PAO_faction`/`_faction2`/`_faction3`、`is_in_European_Liberation_League`、`is_in_Solidarity_Pact`、`is_in_Central_Alliance`、`is_in_China_unit_font`（⚠️ 拼写）、`is_in_Nordic_Workers_Council`。
  - 通用 TAG 组（`Generic_scripted_triggers.txt:L448-560`）：`is_Iberian_country`（85 用）、`is_elf_tag`（17 用，7 妖精国）、`has_special_mio_tag`（8 用）、`is_regional_powerhouse_tag`（3 用）、`is_chariot_tag`、`is_elven_national_tag`。
  - 南美隔离组（`00_scripted_triggers.txt:L1127-1149`，接入外交门控）：`is_lwny_country`（PAU/CHL/PAM/LHS）、`is_zzjd_country`（精神判定 `PAO_zzjd/PAM_zzjd/pam_ahm_bj/ONM_fqsp`）、`is_lwny2_country`（PAO/QYJ/PAM）。
  - 跨文件高频大区 TAG 组指针：`is_chinese_country`（402 用，`china_:L89`）、`is_germany_tag`（113 用，`GER_:L16`）、`Kivotos_is_kivotos_country`（98 用，`kivotos_:L127`）、`is_french_tag`（41 用，`FRA_:L1`）、`is_russia_tag`（L246）/`is_russia_uniter_tag`（L259，均在 `SOV_scripted_triggers.txt`）、`is_nordic_country`（`NORDIC_:L11`）、`is_north_american_tag`（`NA_:L1`）、`is_tresen_tag`（`TAM_:L1`）。
- **南美多国换装衣橱（`AH_SA_portrait_wardrobe_scripted_triggers/effects.txt`，28T + 30E）**：覆盖 **`LHS`/`PAO`/`PAM`/`PAU`**（及 `ROP`/`CHL`/`WRQ`）14 位领袖与 6 位副领袖，提供 Character 作用域 `AH_SA_char_unlock_default_*` / `mark_changed_*`，及 Country 作用域 `AH_SA_deputy_is_*`、`AH_SA_deputy_override_is_valid`（1..52）、`AH_SA_inherit_deputy_unlocks_from_FROM`（L298，挂 `on_annex`）、`AH_SA_snapshot_current_deputy_unlock`（L440）。

---

### 1.7 法案、州等级、科技复制、特殊工程、特种兵与源翠石（`laws_tech_sp`，73 项）

| 模块 | 精确接口与文件:行号 | 作用域 | 关键契约与避坑警示 |
|---|---|---|---|
| **三大法案升降** | `Economy_act_level_up/down`（`00_adorable_heart_:L164-252`）<br>`Manpower_act_level_up` / `_up_completely` / `_down`（`L254-423`）<br>`Trade_act_level_up/down`（`L425-495`）<br>`change_to_war_economy`（`L1326-1384`） | Country | `Economy_act_*` **不处理** `undisturbed_isolation`/`isolation`/`wanglingjingji`（静默无效）；`Manpower_act_level_up` 封顶在 `service_by_requirement`（要升满用 `_completely`）；`Trade_act_level_up` 是**更开放**（向自由贸易）；`change_to_war_economy` **会将 `tot_economic_mobilisation` 反向降级为战时经济**！ |
| **州等级升降**（萌心用 `zero_island/one_island/zero..twelve`） | **`increase_state_category_by_one_level`**（`00_adorable_heart_:L1447-1498`，241 用）<br>`reduce_state_category_by_one_level`（`L1499-1549`）<br>`state_category_level_up` / **`state_category_level_down`**（`L497-617`） | **State** | ✅ 升级首选 `increase_state_category_by_one_level`（满级或海岛给 +1 槽）；降级可选 `state_category_level_down`（`zero`/`one` 扣人力）或已修复的 `reduce_state_category_by_one_level`（`one`→`zero`，已补 `else_if` 并去掉反向送槽 `else`） |
| **直接科技复制** | `copy_missing_tech_TARGET` / `_ROOT` / `_PREV` / `_FROM`（`00_adorable_heart_:L2196-7886`） | Country | 直接无弹窗解锁目标国拥有而己方缺失的 669 项可研科技（自动守卫互斥与 TAG 专属科技）。调用前：`set_temp_variable = { copy_missing_tech_gained = 0 }` + `set_temp_variable = { target = <TAG> }` |
| **回形针行动** | `handle_op_paperclip`（`adorable_heart_paperclip_effect.txt:L24767`）<br>`paperclip_tech`（`L6-24764`） | Country / 嵌套链 | 战败和会后按工业占比给 **100% 科研加成**（非直接解锁）。`paperclip_tech` 严格要求 `THIS`=接收国、`PREV`=战败国、`PREV.PREV`=含 `previous_owner_industry_ratio` 的州 |
| **源翠石能源** | `OEM_initialize_energy_vars`（L2127）、`OEM_refresh_originium_energy_cost`（L2163，42 用）、`OEM_clear_energy_vars`（L2175）（均在 `00_adorable_heart_scripted_effects.txt`） | Country | 汇总 7 种已兑换资源变量到 `OEM_country_resource_originium_var` |
| **特种兵与破袭** | `add/remove_potential_special_forces_tree`（`00_scripted_effects.txt:L4113`）；`can_unlock_*_sf_doctrine`（`00_scripted_triggers.txt:L1151-1230`）；`SF_PARA_sabotage/combat_effect` & `SF_marine_demoliton_effect`（`00_scripted_effects.txt:L4081-4164`，State） | Country / State | `sf_trees` 首设直接赋 `2`（原生自带 1 槽）；**拼写 `demoliton` 缺 `i`** |
| **特殊工程 / 情报 / 灵装 / 核打击** | `SP_create_variant_based_on_country_*`（`SP_scripted_effects.txt:L5-1255`）；`gain_random_agency_upgrade`（`00_scripted_effects.txt:L782`）；`transfer_int_upgrade`（`00_adorable_heart_:L1073`）；`magicworld`（`adorable_heart_scripted_effects.txt:L494`）；`bathe_in_hellfire_nuclear/thermonuclear`（寄生 `GER_scripted_effects.txt:L1989/2021`） | Country | `magicworld`（16 用）一站式解锁灵装科技+5 营模板+200 装备；`bba_get_*`（`00_scripted_effects.txt:L1655-4025`）须预设 `*_buy_amount` 与 `event_target:license_target` |

---

### 1.8 外交硬编码门控、和平禁运与 AI 宣战强弱判定（`diplomacy_war_ai`，74 项）

- **引擎硬编码外交门控（`diplomacy_scripted_triggers.txt:L1-403`，13 项，`ROOT`=发起国、`FROM`=目标国，脚本引用数显示 0 属正常）**：
  - 永久禁用退盟/篡盟主/踢盟友（L15-34）；`Online_decisions = no` 时禁建阵营（L36）；二战爆发前禁手动造宣称与保独（L1, L85）；租借/远征军禁跨域涉 `is_zzjd_country`（L51, L68, L278）；志愿军隔离 `is_zzjd_country`、`is_lwny_country` 及基沃托斯精细互援规则（L99-276）；拉盟友与加入战争禁 `cannot_call_ally`、跨域 `zzjd`（L357-370 已修复 `ROOT` 块进 `limit` 内，允许 `zzjd` 内部互加战争）及中国内战拉外援（L296-393）；`DIPLOMACY_RELEASE_NATION_ENABLE_TRIGGER`（L395-403，已去重，常规 `is_debug = no` 全局禁手动放傀儡、强走命运吞并）。
- **抵抗与破译硬编码（`00_resistance_initiate_triggers.txt`）**：`should_initiate_resistance`（L38，State）对所有非不可通行、有他国核心且非 `FROM` 核心的州开启抵抗。
- **AI 战争准备、开战预警与和平/禁运（`00_adorable_heart_scripted_effects.txt` & `adorable_heart_scripted_effects.txt`）**：
  - **`setup_decision_attack_AI`（L1731，33 用）+ `clear_decision_attack_AI`（L1880，50 用）**：目标决议中 `ROOT`=攻方、`FROM`=守方。**铁律**：`complete_effect` 调 `setup_`，**`remove_effect` 与 `cancel_effect` 均必调 `clear_`**，否则永久残留 `prepare_for_war` AI 策略！
  - **`THIS_country_is_defender_and_ROOT_is_accacker`（L1680，41 用）/ `FROM_country_is_defender_and_ROOT_is_accacker`（L1717，40 用）**：**⚠️ 拼写 `accacker`**！向守方发开战预警事件 `generic.2025`。
  - `white_peace_with_every_enemy_country`（L826，ROOT 作用域）、`end_puppet_this`（L1947，52 用，安全退附庸）、`clear_embargo_{TARGET,ROOT,PREV,FROM}`（L1968-2051，`_TARGET` 需 `temp_var:target`）、`clear_volunteers_to_PREV`（L1551）、`AI_setting_{get_army_division_template,get_army,clr_army}`（`adorable_heart_scripted_effects.txt:L568-609`，AI 强化刷 5 师及无损清兵）。
- **🚨 寄生在 `SOV_scripted_triggers.txt:L55-220` 的 8 个全仓 AI 强弱判定（Target Country 作用域，返回 `yes` = 对方强于 `ROOT` 且未虚弱，AI 不应宣战）**：
  - `is_stronger_than_ROOT_and_not_vulnerable`（L55，**66 用**）& `_consider_naval_strength`（L61）
  - `faction_leader_is_stronger_than_ROOT_and_not_vulnerable`（L86）& `_consider_naval_strength`（L112）
  - `overlord_is_stronger_than_ROOT_and_not_vulnerable`（L169）& `_consider_naval_strength`（L179）
  - **`default_attack_AI_trigger_FROM`**（L206）& `_consider_naval_strength`（L214）：一站式打包"自身/宗主/盟主三者任一强于 `ROOT`"，推荐直接写入新宣战决议 `ai_will_do = { modifier = { factor = 0 default_attack_AI_trigger_FROM = yes } }`。

---

### 1.9 修正排行、阵营科研共享、跨国共享区与废弃黑名单（`rank_buff_legacy` + `regional_shared`）

- **修正总览排行（`AH_buff_rank_effects.txt:L3-481`，8 项）**：入口 `AH_br_toggle_window_open`（L394）、排序 `AH_br_click_sort_by_id`（L143，需 `_target_id`）→ `AH_br_rebuild_and_sort`（L114，**注意 L136 会覆写国家变量 `econ_ranking`**）。
- **阵营科研共享（`adorable_heart_faction_buff.txt:L1-32`）**：`adorable_heart_faction_buff`（16 用）自动纳入 GER/GEU/DVL 三大阵营科研组。
- **跨国共享区域体系（`regional_shared`，116 项 = 58 + 16 + 3 + 28 + 5 + 6）**：`AH_SA_portrait_wardrobe_*`（南美 4 国换装，58 项）、`china_scripted_triggers.txt`（中国区共享全部 16 项，含 L1-39 通用州归属四件套与 L397-562 的 3 个 `ROC_*` 触发器）、`NA_scripted_triggers/effects.txt`（北美语种 50/80 整合，3 项）、北欧联合阵营与动态修正共 28 项（`NORDIC_scripted_*` 27 项 + `SWE_scripted_triggers.txt` 1 项 `NORDIC_other_country`）、`kivotos_scripted_triggers.txt`（基沃托斯代差/学生军/国家判定，5 项）、`ACUBA_scripted_triggers.txt`（6 项，已将前 5 项重命名为 `ACUBA_is_{acuba,democratic,monarchist,communist,fascist}` 消除与北欧撞名，另含 `ACUBA_basic_joint_trigger`）。
- **⛔ 原版/R56/KR 遗留与坏死黑名单（新增脚本严禁调用！）**：
  - `test`（`00_adorable_heart_:L1727`，直接 `-100%` 稳定度！）
  - `has_{military,naval,air}_academy` / `has_air_force_command`（`00_scripted_triggers.txt:L839-873`，非 AHM 恒 TRUE 假桩）；`has_{specialist,expert,genius}_level_trigger`（`L570-583`，整数同时 `>5` 且 `<6` 恒 FALSE）
  - `00_scripted_triggers/effects.txt` 中 0 用原版/R56 残留：`r56_script_*`、`upgrade_economy_law`、`instantiate_collaboration_government`、`is_latin_american_country`（仅列原版 7 TAG）、`check_has_focus_tree_to_switch_to_*`、`get_best_alliance_match_*`、`add_ruling_to_*`、`on_daily` 空桩。
  - **特别提示**：`GER_will_support`（`Generic_scripted_triggers.txt:L143`）按萌心世界观查的是魔导国 **`DVL`**（好感 `> 54`）而非 `GER`；若需查 `GER` 支持请显式写 `GER = { ... }`。

---

## 第二部分：TAG 专属脚本化条件与效果导航（74 个专属 TAG + `ROP`，1,955 项）

> 快速查任一国家全部专属定义（自动含跨文件宿主）：`python 工具/ai脚本速查表/query_scripted.py --tag <TAG>`。下文先列**跨文件寄生表**防漏查，再按四大区导航全部 75 个 TAG（重型 TAG 拆解子系统+行号+前置变量/Tick，轻量 TAG 紧凑成表；注：重型 TAG 标题括号内为对应文件总定义数，剔除寄生全局接口后的纯专属精确数见 `--list-tags` 与《TAG专属全量清单.md》）。

### 2.1 🚨 跨文件寄生速查表（TAG 名 ≠ 文件名前缀，盲找 `<TAG>_scripted_*.txt` 必漏！）

| 归属 TAG | 中文名 | 实际宿主文件（`common/` 下） | 类型 & 行号区间 | 寄生内容概要 |
|---|---|---|---|---|
| **`ABY`** | 阿拜多斯 | `scripted_effects/Kivotos_scripted_effects.txt` | E: L1413-1591 | `ABY_color_erosion_check_state` / `_remove_manpower`（2 项） |
| **`AFG`** | 摩登军政府 | `scripted_effects/TAM_scripted_effects.txt` | E: L5-8 | `AFG_win_civwar`（另有 16E 在 `AFG_scripted_effects.txt`） |
| **`ALG`** | 阿斯拉 | `scripted_effects/FRA_scripted_effects.txt` | E: L29-37 | `ALG_remove_all_ideas` |
| **`ARF`/`BLA`/`MOR`** | 伊比利亚诸邦 | `scripted_effects/NPT_scripted_effects.txt` | E: L435-616, 904-1008, 1329-1384 | 内战刷兵/转角（`*_charater_*`）、`ARF_pay_x_num_ubs`、`MOR_recover_country_super_event`（共 9 项） |
| **`AST`** | 学园都市 | `scripted_effects/adorable_heart_scripted_effects.txt` | E: L2-92 | `AST_jingfeiyusuan_clear_all/level_up/level_down`（3 项） |
| **`AUS`/`BAY`/`GEU`/`RHI`** | 德意志诸邦 | `GER_scripted_triggers.txt` & `GER_scripted_effects.txt` | T: L1, 144-237；E: L1-65, 322-440, 1662-1703, 1804 | `AUS` 宣传槽（`pubilcity`）+ 外占检测、`BAY`/`GEU`/`RHI` 政经与副领袖（`AUS_*` 原文件为 0 字节！） |
| **`BUL`** | 保加利亚 | `scripted_effects/Middle_East_scripted_effects.txt` | E: L2451-2613 | 经济危机/副领袖/军改（4 项；`BUL_set_appropriate_cosmetic_tag` 已去重回 `BUL_scripted_effects.txt:L1905`） |
| **`DEN`** | 杜伦布国 | `NORDIC_scripted_triggers.txt` & `_effects.txt` | T: L232-240；E: L1-351, 785-878 | 全部 1T + 16E（含涅亚供奉 DVL、魔导齿轮、`gain_DVL_arms_aid`；`DEN_scripted_triggers.txt` 为 0 字节！） |
| **`FIN`** | 索米共和国 | `scripted_effects/NORDIC_scripted_effects.txt` | E: L353-541 | 全部 7 个 `FIN_*`（民族情绪/冬战/岛田家/白军往返；`FIN_scripted_triggers.txt` 为 0 字节！） |
| **`GRE`** | 黎那汐塔 | `scripted_triggers/Middle_East_scripted_triggers.txt` | T: L167-220 | 5 个派系态度触发器（`GRE_monarchists/republicans/communists/fascists_*`） |
| **`JAP`** | 樱花幕府 | `ENG_scripted_effects.txt`；`CHI_scripted_effects.txt` | E: L3928-4186；E: L661-901 | `JAP_bomb_surrender`（在 ENG，归 JAP）；`JAP_peace_with_unit_font`（在 CHI，索引归 CHI） |
| **`LAN`** | 阿斯特莱雅 | `Middle_East_scripted_triggers.txt` & `_effects.txt` | T: L1-43；E: L105-328 | 全部 4T（囚犯威胁）+ 7E（改革/认同/内陆城市化） |
| **`OTT`** | 奥斯曼帝国 | `scripted_effects/Middle_East_scripted_effects.txt` | E: L1-11, L2135-2449 | `DEBUG_OTT`、`OTT_invade_turkey`（2 项） |
| **`PAL`** | 卡兹戴尔 | `scripted_effects/Middle_East_scripted_effects.txt` | E: L13-103 | `PAL_state_of_mind_improve/reduce`（其余 6E 在 `PAL_scripted_effects.txt`） |
| **`PAO`** | 夜莺之国 | `AH_SA_portrait_wardrobe_*` / `Generic_scripted_triggers.txt` / `00_scripted_triggers.txt` | 见 1.6 | 无独立 `PAO_scripted_*`；换装/阵营/隔离组寄生上述 3 文件 |
| **`POL`** | 执念共和国 | `scripted_effects/SOV_scripted_effects.txt` | E: L1566-1682 | `POL_obtaining_the_general_of_Eltolia`（其余 22E 在 `POL_scripted_effects.txt`） |
| **`PRC`** | 中华苏维埃 | `scripted_effects/WUH_scripted_effects.txt` | E: L840-850 | `PRC_check_anarchy_reunification`（湖广无政府重建 PRC 终章，索引归 WUH） |
| **`RIS`** | 罗德岛 | `scripted_effects/Middle_East_scripted_effects.txt` | E: L1029-1352 | 11 个 `RIS_*`（三轨精神+票据剧场；独立文件 `RIS_scripted_effects.txt` 仅有 1 项清理！） |
| **`ROC`** | 中华民国 | `scripted_triggers/china_scripted_triggers.txt` | T: L397-562 | 3 个 `ROC_*` 触发器（`ROC_policy_not_changge`、`ROC_is_song_or_song_ruiling` 等，索引归 `REGIONAL/CHINA`） |
| **`RUS`** | 俄罗斯帝国 | `UKR_scripted_effects.txt`；`annex_scripted_effects.txt` | E: L339-490；E: L1254-1301 | 无独立文件！全部 5 个白俄内战与四政体胜出效果在 `UKR_` + `create_RUS_leader` 在 `annex_` |
| **`SAU`** | 沙特阿拉伯 | `scripted_effects/adorable_heart_scripted_effects.txt` | E: L95-492 | 全部 6 项：`SAU_sanyong_chuanbo_up/donw`、`SAU_shiyou_lirun_UP/down`、`kaicai_feiyong_up/donw` |
| **`TRY`** | 圣三一 | `scripted_effects/Kivotos_scripted_effects.txt` | E: L908-1411 | 全部 6 个 `TRY_*` 圣三一派系精神与事务支持率计算 |
| **`TUR`** | 土耳其联邦 | `Middle_East_scripted_triggers.txt` & `_effects.txt` | T: L45-165；E: L330-1027 | 全部 7T + 51E（4 派系/三元坐标/机步；另 11E 在 `TUR_scripted_effects.txt`） |
| **`UKR`** | 乌克兰 | `scripted_effects/annex_scripted_effects.txt` | E: L1211-1252 | `create_UKR_leader`（另有 4E 在 `UKR_scripted_effects.txt:L2-337`） |
| **`YSE`** | 圣杯东非干涉军 | `scripted_effects/YSS_scripted_effects.txt` | E: L1498-1514 | `YSE_clear_arrogant_army_ideas` |
| **`ZDW`** | 战斗王/亡灵刷兵 | `scripted_effects/PAM_scripted_effects.txt` | E: L898-1408 | `ZDW_creat_unit_wl`（索引归 PAM） |

---

### 2.2 中国区（10 TAG + `china_scripted_triggers.txt`）

- **`CHI`（神州帝国，`CHI_scripted_triggers.txt` 21T + `CHI_scripted_effects.txt` 22E，另共用 `china_scripted_triggers.txt` 16T）**
  - 统一竞赛与傀儡：`ROOT/THIS_get_in_the_competition_for_China_reunification`（L41/106）、`CHI_puppet_released_tag_and_old_govern`（L337，**需 `tag_to_release`**）、`clear_dead_chinese_tag_core`（L904）、`CHI_dismate_Build_chinese_united_font_effect`（L3494）、`JAP_peace_with_unit_font`（L661）。
  - 王朝危机与派系：`Crisis_of_CHI_Dynasty_Variable_effect`（L985-3001，挂 `on_weekly_CHI`）、`CHI_faction_influence_calculate`（L3069，122 用）；朝贡经济阵营（L3446）；农历表 `CHI_lunar_build_table/read_slot/daily_effect`（L3551-3997，挂 `on_daily_CHI`）。
  - 原 `CHI_scripted_triggers.txt` 中被覆盖的 6 个 `*_will_support` 已去重，统一使用 `Generic_scripted_triggers.txt:L143-261`（注意其中 `GER_will_support` 查 `DVL`）。
- **`ROC`（中华民国，`ROC_scripted_effects.txt` 101E + 寄生 `china_scripted_triggers.txt:L397-562` 3T）**
  - 外交与清理（L3-1059）：`ROC_remove_all_ideas`（L3，被 GXC/FOR 复用）、英/远洋/樱/苏影响与精神。
  - **88 张政策卡**（L1061-3592）：`ROC_policy_card_modifier`（L1156）；**`ROC_policy_unlock_card_with_toast`（L2963）/ `_silent`（L3223）必设 `temp_var:card_to_unlock`（1..88）**；`ROC_policy_toast_daily_tick`（L3210，挂 `on_daily_ROC`）；`ROC_policy_ai_refresh_cards`（L3299）。
  - 派系/上合/议会（L3594-4264）：`ROC_factional_influence_calculation`（L3594，127 用）、`ROC_monthly_check_effect`（L3697）、`Shanghai_Cooperation_Organization_effect`（L3672）。
  - **珍宝馆/花钱/铜钱**（L4267-7967）：**`ROC_collection_gain_effect`（L4751，需 `ROC_collection_new_id_var`）**、**`ROC_collection_proactive_effect`（L5616，需 `ROC_collection_active_id_var`）**、`ROC_Collection_daily`（L5859，挂 `on_daily_ROC`）、行商与投钱（L5909-7967）。
  - 赤霄农历表（L8003-8465，挂 `on_daily_ROC`）、新生活社会改造（L8470-8675）、**黄埔训政办公桌与司岁台**（L8680-9556，含日/月 tick L9204/9233、`ROC_sync_FROM_subideology_to_ROOT_effect` L9415）。
- **`PRC`（中华苏维埃，`PRC_scripted_triggers.txt` 5T + `PRC_scripted_effects.txt` 33E）**
  - 党内支持度/反党（L1-475）：`PRC_Count_support`、李/陈/张升降、`PRC_down_Anti_party_forces`。军援 `gain_comintern_arms_aid_from_FROM/ENG`（L371/454，**读 `comintern_gun_aid` / `comintern_rifle_aid`**）。
  - **国家建设 GUI**（L477-6558）：初始化（L477/523，挂 `on_startup`）、指数计算（L810/1743）、工农互补与三指数按钮（L2194-6052）、月结 `PRC_national_construction_monthly_effect`（L6054，挂 `on_monthly_PRC`）。另有 `PRC_check_anarchy_reunification` 在 `WUH_scripted_effects.txt:L840`。
- **`WUH`（湖广 / 武汉镇守府，`WUH_scripted_effects.txt` 33E，923L）**
  - **人物清算与北逃豁免红线（L1-227）**：`WUH_remove_all_ideas`（L1）、`WUH_purge_old_warlord_characters`（L16，清算天地盟 17 人）、`WUH_purge_legacy_beiyang_warlords`（L44，孙传芳/何健）、`WUH_purge_shenbing_characters`（L57）、`WUH_transfer_warlords_and_tiandimeng_to_ROOT`（L170）/`WUH_expel_warlords_and_tiandimeng`（L205）——**全链严格豁免东方铁心（`WUH_Dongfang_Tiexin`）**！内阁解锁（L84/90）、独立易帜（L96）。
  - **【洞庭暗流】危机（L115-166）**：`WUH_clamp_dongting_vars`（L115，5 指标钳位 [0,100]）、`WUH_close_dongting_undercurrent`（L144）、`WUH_check_dongting_eruption`（L152，玩家且 `WUH_famine_rage >= 85` 触发 `wuhan.100`）。
  - **5 条专属机制（L230-803）**：四氏议会（L230-293）、炼心与神兵先锋（L296-543）、天地盟霸权（L546-605）、王明棋盘（L608-675）、满穗穗火（L678-803）；无政府重建 PRC（L806-923，`WUH_restore_prc_state` L833 为 **State** 作用域）。
- **`GXC`（桂系军阀 / 改组国府，`GXC_scripted_effects.txt` 68E，2,254L）**
  - 人物与政权（L2-397）：铁军倒戈/清算（L9/64）、七十六号清算（L98，保陈璧珺/陈瑶珠）、汪派处决（L118，仅杀 11 名汪派）、汪兆铭政体切换（L222/255）。
  - 樱花渗透率（L400-760）：`GXC_sakura_infiltration_{add,sub,clear}*`（5% 步长）、`GXC_sync_jap_infiltration_buff`（L492，挂 `on_monthly_GXC`）、反目断链反噬（L687）。
  - **对 JAP 供奉同步（触发 alert 20，L767-2254）**：核心 `GXC_init/step_JAP_vassal_tribute_modifier` + `GXC_notify_JAP_vassal_sync_alert`（L767-809）；奴隶线 `GXC_A_sync_jap_01..28`（L810-1697）；政变线 `GXC_C_execute_yuikawa_coup`（L1718）+ `GXC_C_sync_jap_01..11/c1_a/c1_b`（L1831-2254）。

| 轻量 TAG | 所在文件（`common/` 下） | T / E | 关键入口函数与调用要点 |
|---|---|---|---|
| **`MAN`** | `scripted_effects/MAN_scripted_effects.txt` | 0 / 21 | `MAN_become_subject_of_JAP`（L2，170 用，全仓重要傀儡模板）；部队忠诚/樱花态度/允许师数/国共抵抗 5 套 clamp+check（L236-454）；`MAN_remove_all_ideas`（L457） |
| **`MON`** | `MON_scripted_triggers.txt` & `_effects.txt` | 1 / 11 | `MON_is_allied_trigger`（T:L1）；`ROOT_get_in_the_competition_for_MGE_reunification`（L1012）；大元/内战/降州级 `MON_fuck_regional`（L1098）；副领袖清理（L2265） |
| **`YUN`** | `YUN_character_triggers.txt` & `_effects.txt` | 14 / 16 | 4 线判定（`YUN_kowloon/southern/shared_home/fangyuan_leader`）；`YUN_expel/transfer_kowloon_faction*`（L72/84，仅移九龙核心 5 人奔 CHI，保留跨线军官与技术官僚） |
| **`FOR`** | `scripted_effects/FOR_exile_scripted_effects.txt` | 0 / 5 | `FOR_execute_taiwan_exile_effect`（L1）、`FOR_merge_victorious_remnant_effect`（L913）、`FOR_enable_mainland_compliance_coring_effect`（L955，挂 `on_weekly_FOR`）、圣杯舰艇交付 |
| **`JSZ`** | `scripted_effects/JSZ_scripted_effects.txt` | 0 / 2 | `JSZ_national_update`（L1）、`JSZ_remove_national_idea`（L39） |

---

### 2.3 南美区（10 TAG + 南美换装系统）

- **`PAU`（莉兰迪亚军团 / 白夜同盟——全仓第一大单国系统：32T + 146E = 178 项）**
  - 文件：`PAU_scripted_triggers.txt`（32T）、`PAU_system_effects.txt`（133E，10,552L）、`PAU_baiye_mailbox_effects.txt`（13E，1,967L）。
  - **级联 Tick 调度**：`on_daily_PAU` → `PAU_daily_reform_tick`（L1765）级联调 `PAU_daily_baiye_tick`（L3515）→ `PAU_baiye_mailbox_daily_tick`（信箱 L988）+ `PAU_tick_zdw_decay_daily`（L4101）+ `PAU_tick_automation_cds_daily`（L8806）；`on_weekly_PAU` 调自动托管（L9666）/AI 改革（L4950）/故事书（L3827）/港领光环（L9309）。
  - **7 子系统**：① 改革案头与 20 项自动改革（T:L2-190；E:L27-450, 1598-2454, 5332-5904，可选 `temp_pau_auto_manual_click`）；② 联席议事厅/混成支队/产线台账（E:L608-1471, 6331-7126）；③ 联合参谋 10 日全盟学说表决（E:L7129-8694，`PAU_eval_single_country_doctrine_vote` 为 THIS 作用域）；④ 内政自动托管 0/75/150 PP 保留线（T:L211-265；E:L8785-10105）；⑤ 雇佣兵合同追踪与港口托管领 `PAU_pgm_*`（E:L2456-2832, 10108-10552，用 `event_target:pau_pgm_victor_target`）；⑥ 白夜养成/猫人形立绘/死气二阶着色器/3D 炮火（E:L3272-4241, 5089-6328）；⑦ **白夜来信箱（1..32 封）**：调用 `PAU_enqueue_mail`（L695）/`PAU_deliver_mail_by_id`（L969）**必设 `temp_var:pau_mail_id`**，延迟入箱 `PAU_enqueue_mail_delayed`（L730）另设 **`pau_mail_delay`**。
- **`PAW`（翁法罗斯，`PAW_scripted_triggers.txt` 2T + `PAW_scripted_effects.txt` 66E，3,216L）**
  - 阵营动态叠加（L1-1109）；全球与 30 州翁法罗斯局势图 `PAW_sjshz_refresh`（L1112）/`PAW_wfrs_one`（L1176，State 作用域）/`PAW_wfrs_refresh_all`（L1204）；遐蝶冥花（L1245）/风堇小伊卡 5 阶（L1256）/白厄与黑线铁墓演算（L1353-1415）。
  - **昔涟《如我所书》与虚拟算力（L1422-2371）**：**`PAW_xl_add_recollection`（L1422）必设 `temp_var:paw_xl_rec_delta`**，满 24 层弹 alert #21、战技就绪弹 #22；`PAW_xl_weekly_tick`（L2012，挂 `on_weekly_PAW`）驱动自动演算。逐火关系网 11 角色自动帮助（L2378-2799，周入口 L2776）；红线三月七/长夜月日夜双人格与 `PAW_clear_all_deputy_ideas`（L2806-3216）。
- **`PAQ`（阿德莱希帝国，`PAQ_scripted_triggers.txt` 5T + `PAQ_scripted_effects.txt` 25E）**
  - 四神关系（L1-131）、战败线邪恶显化 CD（L134）、色欲散播腐蚀（L213，**目标国作用域**）、战争嗜血（L233）、四神精锐防重编制与勋章（L265-319, 530-645）、**诡计线南美老 TAG 炸裂围攻** `paq_gj_south_america_collapse`（L322-440）。

| 轻量 TAG | 所在文件（`common/` 下） | T / E | 关键入口函数与调用要点 |
|---|---|---|---|
| **`LHS`** | `scripted_effects/LHS_scripted_effects.txt`（+ 换装宿主） | 0 / 10 | 木棉线 5 维度模型（基建/福利/教育/产业/民军工均衡 L3-134，挂 `on_weekly_LHS`）、协同（L135）、全 >49 里程碑（L184）、外经军结算（L295-472） |
| **`PAM`** | `scripted_effects/PAM_scripted_effects.txt`（+ 换装宿主） | 0 / 5 | `PAM_endwar_zdw`（L2）、刷兵（含寄生 `ZDW_creat_unit_wl` L898）、超大型 BoP 结算 `PAM_bop_se`（L1411-3859） |
| **`MGU`** | `scripted_effects/MGU_scripted_effects.txt` | 0 / 5 | 经济清理、科研扩张、部队集结（L52）、魔女之夜警报（L106）、五年计划每日结算 `MGU_Five_Years_Plan_var_effect`（L306，挂 `on_daily_MGU`） |
| **`ELF` / `ROP` / `TRB` / `PAO`** | 各自 `*_scripted_effects.txt`（PAO 无独立文件） | 0/2 · 0/1 · 0/4 · 寄生 | `ELF` 四季盟约（1 专属 + 1 全局）；`ROP` 友好互助（1 全局）；`TRB` 三政治数值钳位与清副领袖；`PAO` 换装/阵营寄生 `AH_SA_portrait_wardrobe_*` 与 `Generic_*` |

---

### 2.4 欧洲主战区（27 TAG）

- **`GER`（含寄生 `AUS`/`BAY`/`GEU`/`RHI`，`GER_scripted_triggers.txt` 28T + `GER_scripted_effects.txt` 57E）**
  - 德意志领土/外占与开局规则（T:L16-366，含已去重改名的 `GER_is_full_germany_state` L73；E:L86 `GER_BACK` 含 KMS 忠臣线分流、L1044/1063 领土计算）；寄生诸邦 `AUS_set/clr_pubilcity_slot`（E:L1/34，**需 `AUS_pub_temp`**）、`BAY`/`GEU`/`RHI`（L322-440, 1662-1703）。
  - 欧盟/维也纳/关税同盟/玫瑰国际/欧共体（L1804-1986）+ `build_European_Union_effect`（L2055-2199）；核打击 Raid（L1989/2021）；奇迹武器与美洲轰炸机 MIO（L2200-2299，4 个 `*_MIO_effects` 为 **MIO 作用域**）；**柊舞缇娜黑日观察笔记 10 页**（L2302-3372，`GER_utena_add_black_sun_progress` L2331 **需 `temp_bs_add`**）。
- **`DVL`（魔导国，`DVL_scripted_effects.txt` 26E + `DVL_super_magic_triggers/effects.txt` 9T + 22E）**
  - 常规系统：亡灵经济 `DVL_Calculate_Undead_Economy`（L2，挂 `on_monthly_DVL`）；亚托莉 6 维钳位 `DVL_Calculate_ATRI`（L58，98 用）/ 6 行程 / 奖励结算 / 抽卡（L58-4833）；柏林经济协定（L5105）。
  - **超位魔法全链（31 项）**：总启用/有效目标/18 州本土（State）/黑山羊/博丽破障（T:L4-160）；落点评分（L40）、三维干扰重算（L230，100% 触发完美破招 L945）、联机弹窗（L17，需 `temp_dvl_alert_id/sfx/tag1/tag2`）、**预警启动 `DVL_sm_start_warning`（L973，必设 `temp_dvl_sm_target` + `temp_dvl_sm_mode`：`0`天空坠落/`1`黑山羊/`2`课金沙漏）**、落弹（L1103，需 `temp_dvl_fx_slot`）、黑山羊召唤（L1255，需 `temp_goat_count`）、四档受击结算（L1359）、AI 巡检（L1705/1877）。
- **`KMS`（帝国海军部，`KMS_scripted_triggers.txt` 12T + `KMS_scripted_effects.txt` 30E）**
  - 开局幂等初始化 `KMS_init_startup_effect`（L6，由 **`GER_on_actions.txt:L158`** 调用）；孤岛补给（L40/146）；舰队权威（L208，48 用）；波海德裔 4 圈核心化（15 州，T:L15/69-164；E:L292-809，其中 L429/465/499 为 **State 作用域**，L772 挂 `on_daily_KMS`）；走私热度（L814/876）；忠臣线换东方领 20 州（L896）、经 `AHM` 零 `recruit_character` 移籍（L1034-1103）、铁血汉萨同盟（L1117）、超事件 180（L1142）。
- **`FRA`（幻想乡，`FRA_scripted_triggers.txt` 9T + `FRA_scripted_effects.txt` 68E）**
  - 含 `is_french_tag`/`is_Gensokyo_tag`（T:L1/22）；多党选举与地图渲染（L93-2142）；哗变与大萧条（L2145/2246，挂 `on_monthly_FRA`）；国民议会（L2295-3987）；寡头（L4061）；幻存神签 WOHS（L4489）；不死鸟之焰（L4528）；实验室合成（L4549）；**寄生全仓 9 档 `COST_*_UBS_LOAD`（L3617-3805）、`WSDO_effect`（L4476）、`Build_or_add_to_third_international_westline`（L4032）及 `ALG_remove_all_ideas`（L29）**。
- **`ENG`（圣杯国，`ENG_scripted_triggers.txt` 15T + `ENG_scripted_effects.txt` 74E）**
  - 上下议院席位/饼图/通胀国债/大萧条/BoP 左翼收益（L3-1191，日/月 tick 挂 `zzz_ENG_on_actions.txt`）；**伦敦危机三方回合制攻防与 AI 决策**（L1196-3691）；WTO 经济阵营（L3693/4310/4326）、高新企业与奇迹工程（L3845-3927）、`ENG_JIETI`（L4196）；**寄生 `JAP_bomb_surrender`（L3928-4186）**。
- **`LFC`（露斯契亚远征军——全仓第二大单国系统：39T + 108E = 147 项）**
  - 雨林事件链（L2-397）；圣杯宗主 5 派系关注度与月度许可（L400-1014，挂 `on_monthly_LFC`）；边疆远征与十州四档建设（T:L3-348；E:L1021-2309，`LFC_frontier_{tjjj,glym,tjcsh,yjkt}_complete` 为 **State 作用域**）；**先驱者遗珍馆 16 遗珍+4 套装**（T:L349-397；E:L2312-3380，日 CD 递减 L2953 挂 `on_daily_LFC`）；白厅季度三选一抽卡控制台与无 MIO 空军变体防重（L3383-4994）。
- **`SOV`（苏联，`SOV_scripted_triggers.txt` 17T + `SOV_Politburo_scripted_effects.txt` 54E + `SOV_scripted_effects.txt` 29E = 100 项）**
  - 政治局 8 派系（54E）：`SOV_Calculate_impact`（L1）；8 派系转向/死亡/顺从；**通用调值 `SOV_change_faction_loyalty`（L490）/`_influence`（L628）必设 `SOV_faction_num`（1..8）与 `SOV_faction_variate`**。
  - 主文件：地区升级 `SOV_promote_regional_development`（L2，159 用）；瘟疫/征粮（L102-363）；**宣传海报 3 槽**（L379 需 `SOV_new_propaganda_campaign`、L448 需 `SOV_propaganda_campaign_to_remove`）；解体流亡 SIB/EAM（L500-1087）；经互会（L1103/1685）；灵活经济（L1160，挂 `on_weekly_SOV`）；**寄生 8 个全仓 AI 强弱 Trigger（T:L55-220）与 `POL_obtaining_the_general_of_Eltolia`（E:L1566）**。

| 轻量/中型 TAG | 所在文件（`common/` 下） | T / E | 关键入口函数与调用要点 |
|---|---|---|---|
| **`BUL`** | `BUL_scripted_triggers/effects.txt` + 寄生 `Middle_East_` 4E | 2 / 69 | 4 派系（Zveno/BS/BZNS/NSM）48 项升降（L3-629）、祖国阵线（L630）、经济危机与 `BUL_set_appropriate_cosmetic_tag`（已去重，唯一定义于 `BUL_:L1905`） |
| **`GRE`** | `GRE_scripted_triggers/effects.txt` + 寄生 `Middle_East_` 5T | 10 / 12 | `GRE_enable_new_tarot`（L1，**需 `temp_enable_tarot_id`**）、第三次黑潮地图与深化（L19-171）、5 领袖路线（L173-349） |
| **`NPT`**（含 `BLA`/`ARF`/`MOR`） | `scripted_effects/NPT_scripted_effects.txt` | 0 / 26 | 伊比利亚内战总控与刷兵（L327-902）、转角（`*_charater_*`）、**`ARF_pay_x_num_ubs`（L993，需 `ubs_pay`）**、元老院/七贤/献剑（L1010-1327）、超事件（L1340/1375） |
| **`POL`** | `POL_scripted_effects.txt` + 寄生 `SOV_` 1E（T 为 0B） | 0 / 23 | 凝聚力与月衰（L253-349，挂 `on_monthly_POL`）、SSS/ROY/ORT 三方内战刷兵与外援（L14-250, 409-895） |
| **`UKR` / `RUS`** | `UKR_scripted_effects.txt` + `annex_scripted_effects.txt` | 0 / 4 · 0 / 5 | `UKR` 农工/变身（L2-337）；**`RUS` 无独立文件，全部 5 项白俄内战/四政体胜出全在 `UKR_scripted_effects.txt:L339-490`**；`create_UKR/RUS_leader` 在 `annex_` |
| **`CZE` / `ITA` / `BAL` / `HUN` / `KMK` / `SWI`** | 各自 `*_scripted_*.txt` | 10/0 · 5/3 · 0/3 · 2/1 · 1/2 · 2/0 | `CZE` 斯柯达分支（注意 `*_naval_focus_focus`）；`ITA` 设计局与配发；`BAL` 副领袖与内战；`HUN` 战机与大萧条；`KMK` 3 槽海报（`KMK_pub_temp`，拼写 `pubilcity`）；`SWI` DLC 封装 |

---

### 2.5 北欧、中东、中亚、基沃托斯、亚太、北美与非洲（28 TAG + 区域体系）

- **`ONM`（平安京——全仓第三大单国系统：54T + 109E = 163 项）**
  - 文件：`ONM_scripted_triggers.txt`（54T）+ `ONM_scripted_effects.txt`（109E，3,042L）。
  - 子系统：① 超事件与三阶层社会稳定（L4-275，`ONM_calculate_social_stability` L28）；② 人口-工-农-教育联动链（L279-561，月度总入口 **`ONM_Industrial_total_calculate` L548 挂 `on_monthly_ONM`**）；③ 经济阵营（L565）与神谕机关 0~5 六阶（L584-908）；④ 八岐大蛇封印与高天原 BoP（T:L2-18；E:L910-1005）；⑤ **黄金爪号航海骰子小游戏**（L1008-1268，每阶段先设难度再调 `onm_navy_ui_set_weather` L1149）；⑥ **平安京陆军 3×4 派系矩阵**（51T L19-541 + 23E L1272-1600）；⑦ 审判仪式（L1605-1886）。
- **`YSS`（阿克苏姆-索维耶特联盟，9T + 90E = 99 项）**
  - 文件：`YSS_scripted_triggers.txt`（9T）+ `YSS_scripted_effects.txt`（90E，5,218L）。
  - 子系统：① 州行政/开发升级、宣传 3 槽 `YSS_set/clr_pubilcity_slot`（L1213/1246，**需 `YSS_pub_temp`**）、`YSS_retire_wash_character`（L1280，Character）；② 非洲解放互助 GUI 12 按钮与静态起义（YAJ/YJB/YNF/YLB/YXF，L194-1211, 3062-4431）；③ 解放内战/三国干涉/吉布提与 `YSE` 同帧脱钩停战链（L1309-2419，含寄生 `YSE_clear_arrogant_army_ideas` L1498）+ 苏联战败白和（L2893）；④ **门柯思图政治局核心班子**（6 委员×5 函数 + 70 天 CD，L2425-2860，**`YSS_ic_assign/clear_slot_temp` 必设 `temp_ic_member` 1..6**）；⑤ 非洲阵线经济共同体（L2927-3056）；⑥ AI 编制整编引擎 `YSS_ai_manage_army_templates`（L4522，挂 `on_daily/weekly_YSS`）。
- **`NORDIC` 体系（`DEN` 1T+16E / `FIN` 7E / `SWE` 8E+1T / `NOR` 1T）**
  - **`DEN`**（全寄生 `NORDIC_*`）：T:L232 `DEN_neia_in_power_and_faction_with_DVL`；E:L1-351 副领袖/大萧条/罢工/矛盾/火花（L272 挂 `on_monthly_DEN`）/波海差值（L341 挂 `on_weekly_DEN`）/星海学院；E:L785-817 魔导齿轮；E:L820 `gain_DVL_arms_aid`；**E:L844-878 涅亚线供奉魔导国**（`DEN_init/step_DVL_neia_tribute_modifier` + `DEN_notify_DVL_neia_sync_alert`，即 GXC 供奉原型）。
  - **`FIN`**（全寄生 `NORDIC_scripted_effects.txt:L353-541`）：民族情绪/土地冲突/副领袖/岛田家/`FIN_winter_war_effect`（L484，挂 `SOV_on_actions.txt`）/白军往返瑞典。
  - **`SWE`**（`SWE_scripted_effects.txt` 8E + `SWE_scripted_triggers.txt` 1T）：瓦尔哈拉、基建日算（L22 挂 `on_daily_SWE`）、一五计划、内阁；**`NOR`**（`NOR_scripted_triggers.txt:L1` `NOR_AAT`）。
- **`Middle_East` 宿主体系（`TUR` / `PAL` / `LAN` / `RIS` / `OTT`）**
  - **`TUR`**（7*T + 62E）：7T 与 51E 寄生 `Middle_East_*`（4 派系影响力 32 项、3 财团、**三元坐标 `TUR_Tangle_calcXY` L836**、机步刷删 L937/1018）；另 11E 在 `TUR_scripted_effects.txt`（凯末尔军官忠诚/影响读 `var:current_officer_spirit` L85、经济危机、清副领袖 L392）。
  - **`PAL`**（6E + 2*E）：`PAL_scripted_effects.txt` 含**卡兹戴尔 21 点**（L38/87/243）与派系计算（L291）；心态升降寄生 `Middle_East_:L13-103`。
  - **`LAN`**（4*T + 7*E）：全在 `Middle_East_*`（囚犯威胁 4 档、改革、认同、内陆城市化）。
  - **`RIS`**（1E + 11*E）：独立文件仅 `RIS_remove_all_ideas`（L1）；力量/金条/资金与**票据剧场**全在 `Middle_East_:L1029-1352`。
  - **`OTT`**（2*E）：`DEBUG_OTT`（L1）、`OTT_invade_turkey`（L2135，挂 `ME_on_actions.txt`）。
- **`TAM`（特雷森独立州，24T + 23E）**：15 个区域划片与 5 条 BoP 结局触发器（T:L74-421）；BoP 党争移动（E:L141-1734）、**马娘冠军 3 槽 `TAM_champion_slot_set/clr`（L1754/1786，必设 `TAM_champion_temp`）**、饥荒与命运事件；寄生 `AFG_win_civwar`（L5）。
- **`Kivotos`（`TRY` 6*E + `ABY` 2*E）**：`Kivotos_scripted_effects.txt` **L1-906 全部注释废弃**！有效项仅 `TRY_*` 圣三一 6 项（L908-1411）与 **`ABY_color_erosion_check_state`（L1413，`FROM` 必为目标州、`ROOT` 为 ABY）** / `_remove_manpower`（L1563，需 `temp_manpower`）。

| 轻量/中型 TAG | 所在文件（`common/` 下） | T / E | 关键入口函数与调用要点 |
|---|---|---|---|
| **`AFG`** | `AFG_scripted_effects.txt`（+ `TAM_:L5`；T 为 0B） | 0 / 17 | 黑线忠诚/支持 12 项（L1-125）；**占位符顾问解锁器** `AFG_unlock_political_advisor_slot`（L213，调 6 次全开）& `AFG_unlock_high_command_slot`（L247，调 3 次全开） |
| **`PER`** | `PER_scripted_triggers.txt` & `_effects.txt` | 1 / 8 | 粮食危机、1936 内战临时政府与左右翼胜出、`PER_remove_deputy`（L141，读 `var:deputy_country_leader_var`） |
| **`NGD`** | `NGD_scripted_triggers.txt` & `_effects.txt` | 2 / 31 | BoP 胜负（T:L2/8）；统一北美（L2/17）、黑二恢复、RAD（L286）与 EXT（L405）两套 11 级升降、`NA_War_*`（L528/572） |
| **`USA`** | `scripted_effects/USA_scripted_effects.txt` | 0 / 17 | 统一北美（L1）、战后繁荣、临界点/重建家园清除、5 项造舰订单（L613-881）、`USA_USF_oob`（L883）、建制/教会阻力（L1116/1153） |
| **`NFA` / `FRG` / `CAN`** | 各自 `*_scripted_*.txt` | 2/6 · 0/4 · 0/2 | `NFA` 政经等级/统一北美/美洲经济联盟（L120）；`FRG` 重建与统一北美；`CAN` 提州等级与自由家园 |
| **`JAP`** | `JAP_scripted_effects.txt` + 寄生 `ENG_`/`CHI_` | 0 / 8+2* | 陆海竞争、大萧条（拼写 `JAP_daxiaotaio_dengji` L170）、落日 `JAP_fading_sun`（L202，用 `event_target:JAP_peace_conference_tag`）、大东亚经济圈（L337）、劳农派/早期工业化（State）；核爆投降在 ENG:L3928 |
| **`AST` / `SAU`** | 均寄生 `adorable_heart_scripted_effects.txt:L2-492` | 0/3* · 0/6* | `AST` 经费预算 3 项（L2-92）；`SAU` 三勇教/石油利润/开采费用 6 项（注意 `donw`/`UP` 拼写） |
| **`KOR` / `RAJ` / `RJE` / `ETH`** | 各自 `*_scripted_*.txt` | 0/2 · 7/0 · 3/6 · 1/0 | `KOR` 经济/财阀等级；`RAJ`（`RAJ_GOE_scripted_triggers.txt`）五分支门控；`RJE`（`RJE_meeting_*`）3 官职空位；`ETH` 非洲之角原 TAG 判定 |

### 2.6 TAG 专属实测易拼错真实名称速查

| 真实定义名（必须原样拼写） | 易错写法 | 所在文件:行号 |
|---|---|---|
| `{AUS,KMK,YSS}_set_pubilcity_slot` / `_clr_pubilcity_slot` | `*_publicity_slot` | `GER_:L1,34` / `KMK_:L1,34` / `YSS_:L1213,1246` |
| `SAU_sanyong_chuanbo_donw` / `kaicai_feiyong_donw` / `SAU_shiyou_lirun_UP` | `*_down` / `*_up` | `adorable_heart_scripted_effects.txt:L147,457,194` |
| `ROC_policy_not_changge` / `ROC_is_song_or_song_ruiling` | `*_change` / `*_ruling` | `china_scripted_triggers.txt:L397,417` |
| `CHI_dismate_Build_chinese_united_font_effect` / `JAP_peace_with_unit_font` | `dismantle` / `front` | `CHI_scripted_effects.txt:L3494,661` |
| `FRA_Social_Democratic_elections_foucs_tree` | `*_focus_tree` | `FRA_scripted_triggers.txt:L867` |
| `{BLA,ARF}_gain_charater_from_NPT` / `BLA_gain_charater_Ghiolar` | `*_character_*` | `NPT_scripted_effects.txt:L904,952,1329` |
| `JAP_daxiaotaio_dengji` / `CZE_has_a_skoda_naval_focus_focus` | `daxiaotiao` / 单 `_focus` | `JAP_:L170` / `CZE_scripted_triggers.txt:L124` |
| `pam_creat_unit_hg_lxly(2)` / `ZDW_creat_unit_wl` / `USA_Lexington_cuming` | `create` / `coming` | `PAM_:L295,645,898` / `USA_:L500` |
| `{FRA,ROC}_Calculate_support_of_Ruling_Coalition_Vate` | `*_Vote` | `FRA_:L1306` / `ROC_:L3969` |

---

## 第三部分：已修复重名覆盖与逻辑 BUG 档案 & 脚本编写红线

### 3.1 历史 20 处重名覆盖与 7 处逻辑 BUG 修复档案（当前全仓 `--dups` = 0 处）

> **HOI4 覆盖机制**：同名脚本化定义按文件名字母序（不区分大小写）**后加载覆盖前加载**；同文件内**后定义覆盖前定义**。全仓历史 20 处重名覆盖与 7 处实测逻辑 BUG 已于 2026-12-19 全部清理归零；新增定义后务必运行 `python 工具/ai脚本速查表/query_scripted.py --dups` 确保保持 0 重名。

| 类别 | 原问题对象（文件） | 修复方式与当前唯一真源 |
|---|---|---|
| **重名清理 (1)** | `DIPLOMACY_RELEASE_NATION_ENABLE_TRIGGER`（`diplomacy_scripted_triggers.txt`） | 删除 L395 被覆盖的旧 TUR 死代码，仅保留 `L395-403` 全局 `is_debug = no` 禁放定义 |
| **重名清理 (6)** | `{GER,SOV,ENG,FRA,USA,JAP}_will_support`（`CHI_` vs `Generic_`） | 删除 `CHI_scripted_triggers.txt` 被覆盖旧版，统一保留 `Generic_scripted_triggers.txt:L143-261`（注：`GER_will_support` 依萌心 `SAU_60` 设定查 **`DVL`**、好感 `> 54`） |
| **重名清理 (5)** | `ACUBA_scripted_triggers.txt` 撞名 `NORDIC_is_*` 5 项 | 重命名为 `ACUBA_is_{acuba,democratic,monarchist,communist,fascist}`（`L16-67`）并同步清理残余原版北欧无效国策 ID，北欧 5 项唯一归 `NORDIC_scripted_triggers.txt` |
| **重名清理 (1)** | `is_controlled_by_ROOT_or_subject`（`00_` vs `china_`） | 删除 `00_scripted_triggers.txt` 被覆盖旧版，唯一保留 `china_scripted_triggers.txt:L1-11`（含已本地化键 `KR_controlled_by_ROOT_or_subject`） |
| **重名清理 (5)** | `is_{germany,north_germany,rhineland,full_germany,core_austria}`（`_region_` vs `GER_`） | 4 个等价地域触发器唯一保留 `_region_scripted_triggers.txt:L107-158`；`GER_` 旗标版改名为 `GER_is_full_germany_state`（`GER_:L73-75`） |
| **重名清理 (1)** | `BUL_set_appropriate_cosmetic_tag`（`BUL_` vs `Middle_East_`） | 删除 `Middle_East_scripted_effects.txt` 重复副本，唯一保留 `BUL_scripted_effects.txt:L1905-1963` |
| **重名清理 (1)** | `transfer_state_without_overriding_occupation`（`annex_scripted_effects.txt`） | 删除同文件后部重复副本，唯一保留 `annex_scripted_effects.txt:L255-273` |
| **逻辑 BUG (1)** | `_region_scripted_triggers.txt:L568-786` 大洲/同洲 13 项恒 FALSE | 改用 `capital_scope = { is_on_continent = ... }` 实时判定（对齐 `map/continent.txt`），同时恢复 `same_continent_as_PREV/ROOT` 与 `state_same_continent_as_ROOT` |
| **逻辑 BUG (2)** | `reduce_state_category_by_one_level`（`00_adorable_heart_:L1499-1549`） | 补齐 L1504 `else_if` 并删除最低档反向送 `+1` 建筑槽的错误 `else` |
| **逻辑 BUG (3)** | `disable_country_integration`（`00_integration_:L75`） | `clear_variable = PREV.can_integrate_@PREV.PREV` 修为 `clear_variable = can_integrate_@PREV.PREV`（正确清除州变量） |
| **逻辑 BUG (4)** | `puppet_released_tag_and_old_govern`（`00_adorable_heart_:L1590-1609`） | 四党支持率 `ROOT.party_popularity_100@...` 修为 `THIS.party_popularity_100@...`（与 `CHI_puppet_released_tag_and_old_govern` 对齐） |
| **逻辑 BUG (5)** | `DIPLOMACY_JOIN_ALLY_ENABLE_TRIGGER`（`diplomacy_:L357-370`） | 将 `ROOT = { is_zzjd_country = no }` 移入 `limit` 内，修复 `zzjd` 内部无法互加战争 |
| **逻辑 BUG (6)** | `is_claim_or_core_of_ROOT`（`annex_scripted_triggers.txt:L48`） | `ROOT = { has_variable = can_integrate_@PREV }` 修为州作用域 `has_variable = can_integrate_@ROOT` |
| **逻辑 BUG (7)** | `AHES_on_annex_refresh_economy_faction`（`AHM_economy_:L333`） | 补齐第 20 经济阵营 `token:eco_Hanseatic_Iron_League` 被吞并时的 `compute_global_gdp` 刷新分支 |

---

### 3.2 新增 / 修改脚本化条件与效果红线（改盘必守）

1. **Clausewitz 语法死红线**：
   - **`check_variable` 严禁 `>=` / `<=`**（吞括号炸整文件），必须写 `check_variable = { var = X value = N compare = greater_than_or_equals }` 或 `NOT = { check_variable = { X < N } }`。
   - **严禁 `NOR = { ... }`**（改写 `NOT = { OR = { ... } }`）、严禁在 trigger 内写 `if`、严禁 `has_command_power`（用 `command_power > N`）、严禁 `282.owner = {}`（用 `282 = { owner = { ... } }`）。
   - **运行期严禁 `recruit_character`**：在 `scripted_effects`/事件/国策中一律无效或报错；角色必须开局预招募于 `history/countries/` + `visible` 控显隐或 `set_nationality = AHM` 中转。
   - **萌心州等级仅用 `zero_island`/`one_island`/`zero`..`twelve`**，严禁写原版 `city`/`rural`/`large_city`。
2. **文件位置、命名与防寄生红线**（详见根目录《文件位置与命名规范.md》）：
   - 国家专属接口一律写入 `common/scripted_{triggers,effects}/<TAG>_scripted_{triggers,effects}.txt` 并加 `<TAG>_` 前缀；**严禁再往 `FRA_`/`SOV_`/`Middle_East_`/`adorable_heart_scripted_effects.txt` 等文件塞入无关 TAG 的新定义**。
   - 通用接口统一归口至 `00_adorable_heart_scripted_effects.txt` / `Generic_scripted_triggers.txt` 等对应全局文件；**新增前先跑 `--search` 防重名，严禁触删 16 个 0 字节屏蔽占位文件**。
   - **编码与换行铁律**：所有 `.txt` / `.md` / `.gfx` / `.gui` 文件必须为 **UTF-8 无 BOM + CRLF**；`.yml` 本地化必须为 **单 UTF-8 BOM + CRLF**。
3. **改后必做索引同步闭环**：
   - 凡新增、删除或重命名 `common/scripted_triggers/`、`common/scripted_effects/` 中任一定义后，立即执行：
     ```powershell
     python 工具/ai脚本速查表/query_scripted.py --rebuild
     python 工具/ai脚本速查表/query_scripted.py --dups
     ```
     确保 `scripted_index.json`、`通用全量清单.md`、`TAG专属全量清单.md` 同步最新，且保持 **0 处重名覆盖冲突**。
