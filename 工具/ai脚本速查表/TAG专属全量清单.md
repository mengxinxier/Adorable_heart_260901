# 《钢铁萌心》TAG 专属脚本化条件与效果全量清单

> 本文件由 `工具/ai脚本速查表/query_scripted.py --rebuild` 自动生成，100% 覆盖模组中全部 **TAG 专属** `scripted_triggers` 与 `scripted_effects`（已按实际归属 TAG 纠正跨文件宿主）。
> 快速查询单国：`python 工具/ai脚本速查表/query_scripted.py --tag <TAG>`（例如 `--tag WUH`、`--tag PAU`、`--tag DEN`、`--tag RUS`）。

## 统计总览

| 指标 | 数量 |
| --- | ---: |
| 本清单覆盖 TAG 专属定义总数 | **1955**（Triggers 349 条，Effects 1606 条） |
| 拥有专属定义的 TAG 数量 | 74 |
| 其中：跨文件存放条目（`cross_hosted_tag`） | 161 |
| 另见：《通用全量清单.md》（全局 + 跨国共享） | 852（全局 736 + 跨国共享 116） |
| 两份清单合计（100% 精确对账） | 2807 / 2807 |

## 跨文件宿主导航总表（TAG 名 ≠ 文件名前缀）

> 以下 TAG 的部分或全部专属脚本存放在其他文件中，按 `<TAG>_scripted_*.txt` 盲找会遗漏，请务必认准实际宿主文件：

| 归属 TAG | 中文名 | 跨文件条目数 | 实际宿主文件 |
| --- | --- | ---: | --- |
| `ABY` | 阿拜多斯高等学校 | 2 | `Kivotos_scripted_effects.txt` |
| `AFG` | 摩登军政府 | 1 | `TAM_scripted_effects.txt` |
| `ALG` | 阿斯拉 | 1 | `FRA_scripted_effects.txt` |
| `ARF` | 犯罪神反抗军 | 5 | `NPT_scripted_effects.txt` |
| `AST` | 学园都市 | 3 | `adorable_heart_scripted_effects.txt` |
| `AUS` | 奥地利帝国 | 3 | `GER_scripted_effects.txt`, `GER_scripted_triggers.txt` |
| `BAY` | 巴伐利亚 | 2 | `GER_scripted_effects.txt` |
| `BLA` | 三女神统一战线 | 3 | `NPT_scripted_effects.txt` |
| `BUL` | 保加利亚 | 4 | `Middle_East_scripted_effects.txt` |
| `DEN` | 杜伦布国 | 17 | `NORDIC_scripted_effects.txt`, `NORDIC_scripted_triggers.txt` |
| `FIN` | 索米共和国 | 7 | `NORDIC_scripted_effects.txt` |
| `GEU` | 德意志国 | 2 | `GER_scripted_effects.txt` |
| `GRE` | 黎那汐塔 | 5 | `Middle_East_scripted_triggers.txt` |
| `JAP` | 樱花幕府 | 1 | `ENG_scripted_effects.txt` |
| `LAN` | 阿斯特莱雅王国 | 11 | `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt` |
| `MOR` | 黎博利国 | 1 | `NPT_scripted_effects.txt` |
| `OTT` | 奥斯曼帝国 | 2 | `Middle_East_scripted_effects.txt` |
| `PAL` | 卡兹戴尔 | 2 | `Middle_East_scripted_effects.txt` |
| `POL` | 执念共和国 | 1 | `SOV_scripted_effects.txt` |
| `RHI` | 莱茵兰 | 1 | `GER_scripted_effects.txt` |
| `RIS` | 罗德岛制药公司 | 11 | `Middle_East_scripted_effects.txt` |
| `RUS` | 俄罗斯帝国 | 5 | `UKR_scripted_effects.txt` |
| `SAU` | 沙特阿拉伯王国 | 6 | `adorable_heart_scripted_effects.txt` |
| `TRY` | 圣三一综合学园 | 6 | `Kivotos_scripted_effects.txt` |
| `TUR` | 土耳其联邦 | 58 | `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt` |
| `YSE` | 圣杯东非干涉军 | 1 | `YSS_scripted_effects.txt` |

> **注（仅寄生全局接口的 TAG 文件）**：`ROP`（艾尔孚利登王国，其文件内 1 项为全局经济阵营接口，已归入《通用全量清单.md》）

## 全部 TAG 字母序索引

| TAG | 中文名 | Triggers | Effects | 合计 | 涉及文件 | 另寄生全局接口 |
| --- | --- | ---: | ---: | ---: | --- | ---: |
| `ABY` | 阿拜多斯高等学校 | 0 | 2 | 2 | `Kivotos_scripted_effects.txt` | 0 |
| `AFG` | 摩登军政府 | 0 | 17 | 17 | `AFG_scripted_effects.txt`, `TAM_scripted_effects.txt` | 0 |
| `ALG` | 阿斯拉 | 0 | 1 | 1 | `FRA_scripted_effects.txt` | 0 |
| `ARF` | 犯罪神反抗军 | 0 | 5 | 5 | `NPT_scripted_effects.txt` | 0 |
| `AST` | 学园都市 | 0 | 3 | 3 | `adorable_heart_scripted_effects.txt` | 0 |
| `AUS` | 奥地利帝国 | 1 | 2 | 3 | `GER_scripted_effects.txt`, `GER_scripted_triggers.txt` | 0 |
| `BAL` | 吉斯塔特军政府 | 0 | 3 | 3 | `BAL_scripted_effects.txt` | 0 |
| `BAY` | 巴伐利亚 | 0 | 2 | 2 | `GER_scripted_effects.txt` | 0 |
| `BLA` | 三女神统一战线 | 0 | 3 | 3 | `NPT_scripted_effects.txt` | 0 |
| `BUL` | 保加利亚 | 2 | 69 | 71 | `BUL_scripted_effects.txt`, `BUL_scripted_triggers.txt`, `Middle_East_scripted_effects.txt` | 0 |
| `CAN` | 晴空王国 | 0 | 2 | 2 | `CAN_scripted_effects.txt` | 0 |
| `CHI` | 神州帝国 | 21 | 20 | 41 | `CHI_scripted_effects.txt`, `CHI_scripted_triggers.txt` | 2 |
| `CZE` | 巴哈斯公国 | 10 | 0 | 10 | `CZE_scripted_triggers.txt` | 0 |
| `DEN` | 杜伦布国 | 1 | 16 | 17 | `NORDIC_scripted_effects.txt`, `NORDIC_scripted_triggers.txt` | 0 |
| `DVL` | 魔导国 | 9 | 47 | 56 | `DVL_scripted_effects.txt`, `DVL_super_magic_effects.txt`, `DVL_super_magic_triggers.txt` | 1 |
| `ELF` | 艾尔芙盟约 | 0 | 1 | 1 | `ELF_scripted_effects.txt` | 1 |
| `ENG` | 圣杯国 | 15 | 71 | 86 | `ENG_scripted_effects.txt`, `ENG_scripted_triggers.txt` | 2 |
| `ETH` | 阿克苏姆 | 1 | 0 | 1 | `ETH_scripted_triggers.txt` | 0 |
| `FIN` | 索米共和国 | 0 | 7 | 7 | `NORDIC_scripted_effects.txt` | 0 |
| `FOR` | 台湾行都（东南苦行山流亡） | 0 | 5 | 5 | `FOR_exile_scripted_effects.txt` | 0 |
| `FRA` | 幻想乡 | 9 | 56 | 65 | `FRA_scripted_effects.txt`, `FRA_scripted_triggers.txt` | 11 |
| `FRG` | 齐亚德联邦 | 0 | 4 | 4 | `FRG_scripted_effects.txt` | 0 |
| `GER` | 德意志帝国 | 27 | 38 | 65 | `GER_scripted_effects.txt`, `GER_scripted_triggers.txt` | 12 |
| `GEU` | 德意志国 | 0 | 2 | 2 | `GER_scripted_effects.txt` | 0 |
| `GRE` | 黎那汐塔 | 10 | 12 | 22 | `GRE_scripted_effects.txt`, `GRE_scripted_triggers.txt`, `Middle_East_scripted_triggers.txt` | 0 |
| `GXC` | 桂系军阀 | 0 | 68 | 68 | `GXC_scripted_effects.txt` | 0 |
| `HUN` | 宝石王国 | 2 | 1 | 3 | `HUN_scripted_effects.txt`, `HUN_scripted_triggers.txt` | 0 |
| `ITA` | 意呆莉王国 | 5 | 3 | 8 | `ITA_scripted_effects.txt`, `ITA_scripted_triggers.txt` | 0 |
| `JAP` | 樱花幕府 | 0 | 8 | 8 | `ENG_scripted_effects.txt`, `JAP_scripted_effects.txt` | 1 |
| `JSZ` | 江浙军阀 | 0 | 2 | 2 | `JSZ_scripted_effects.txt` | 0 |
| `KMK` | 红魔馆 | 1 | 2 | 3 | `KMK_scripted_effects.txt`, `KMK_scripted_triggers.txt` | 0 |
| `KMS` | 帝国海军部 | 12 | 30 | 42 | `KMS_scripted_effects.txt`, `KMS_scripted_triggers.txt` | 0 |
| `KOR` | 朝鲜王国 | 0 | 2 | 2 | `KOR_scripted_effects.txt` | 0 |
| `LAN` | 阿斯特莱雅王国 | 4 | 7 | 11 | `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt` | 0 |
| `LFC` | 露斯契亚远征军 | 39 | 108 | 147 | `LFC_scripted_effects.txt`, `LFC_scripted_triggers.txt` | 0 |
| `LHS` | 野火革命军 | 0 | 10 | 10 | `LHS_scripted_effects.txt` | 0 |
| `MAN` | 辽满政府 | 0 | 21 | 21 | `MAN_scripted_effects.txt` | 0 |
| `MGU` | 魔法少女联盟 | 0 | 5 | 5 | `MGU_scripted_effects.txt` | 0 |
| `MON` | 安北都指挥使司 | 1 | 11 | 12 | `MON_scripted_effects.txt`, `MON_scripted_triggers.txt` | 0 |
| `MOR` | 黎博利国 | 0 | 1 | 1 | `NPT_scripted_effects.txt` | 0 |
| `NFA` | 法兰西第二王国 | 2 | 5 | 7 | `NFA_scripted_effects.txt`, `NFA_scripted_triggers.txt` | 1 |
| `NGD` | 远洋共和国 | 2 | 31 | 33 | `NGD_scripted_effects.txt`, `NGD_scripted_triggers.txt` | 0 |
| `NOR` | 特恩佩斯特联邦 | 1 | 0 | 1 | `NOR_scripted_triggers.txt` | 0 |
| `NPT` | 超次元游汐联邦（蕾伊） | 0 | 17 | 17 | `NPT_scripted_effects.txt` | 0 |
| `ONM` | 平安京 | 54 | 107 | 161 | `ONM_scripted_effects.txt`, `ONM_scripted_triggers.txt` | 2 |
| `OTT` | 奥斯曼帝国 | 0 | 2 | 2 | `Middle_East_scripted_effects.txt` | 0 |
| `PAL` | 卡兹戴尔 | 0 | 8 | 8 | `Middle_East_scripted_effects.txt`, `PAL_scripted_effects.txt` | 0 |
| `PAM` | 莉兰迪亚王国 | 0 | 5 | 5 | `PAM_scripted_effects.txt` | 0 |
| `PAQ` | 阿德莱希帝国 | 5 | 25 | 30 | `PAQ_scripted_effects.txt`, `PAQ_scripted_triggers.txt` | 0 |
| `PAU` | 莉兰迪亚军团 | 32 | 146 | 178 | `PAU_baiye_mailbox_effects.txt`, `PAU_scripted_triggers.txt`, `PAU_system_effects.txt` | 0 |
| `PAW` | 翁法罗斯 | 2 | 66 | 68 | `PAW_scripted_effects.txt`, `PAW_scripted_triggers.txt` | 0 |
| `PER` | 晓之王国 | 1 | 8 | 9 | `PER_scripted_effects.txt`, `PER_scripted_triggers.txt` | 0 |
| `POL` | 执念共和国 | 0 | 23 | 23 | `POL_scripted_effects.txt`, `SOV_scripted_effects.txt` | 0 |
| `PRC` | 中华苏维埃共和国（中国） | 5 | 32 | 37 | `PRC_scripted_effects.txt`, `PRC_scripted_triggers.txt` | 1 |
| `RAJ` | 艾恩葛朗特 | 7 | 0 | 7 | `RAJ_GOE_scripted_triggers.txt` | 0 |
| `RHI` | 莱茵兰 | 0 | 1 | 1 | `GER_scripted_effects.txt` | 0 |
| `RIS` | 罗德岛制药公司 | 0 | 12 | 12 | `Middle_East_scripted_effects.txt`, `RIS_scripted_effects.txt` | 0 |
| `RJE` | 真日本帝国 | 3 | 6 | 9 | `RJE_meeting_scripted_effects.txt`, `RJE_meeting_scripted_triggers.txt` | 0 |
| `ROC` | 中华民国 | 0 | 99 | 99 | `ROC_scripted_effects.txt` | 2 |
| `ROP` | 艾尔孚利登王国 | 0 | 0 | 0 | （仅寄生全局接口） | 1 |
| `RUS` | 俄罗斯帝国 | 0 | 5 | 5 | `UKR_scripted_effects.txt` | 0 |
| `SAU` | 沙特阿拉伯王国 | 0 | 6 | 6 | `adorable_heart_scripted_effects.txt` | 0 |
| `SOV` | 苏联（苏维埃社会主义共和国联盟） | 9 | 79 | 88 | `SOV_Politburo_scripted_effects.txt`, `SOV_scripted_effects.txt`, `SOV_scripted_triggers.txt` | 11 |
| `SWE` | 瑞典王国 | 0 | 8 | 8 | `SWE_scripted_effects.txt` | 1 |
| `SWI` | 瑞士 | 2 | 0 | 2 | `SWI_scripted_triggers.txt` | 0 |
| `TAM` | 特雷森独立州 | 24 | 22 | 46 | `TAM_scripted_effects.txt`, `TAM_scripted_triggers.txt` | 0 |
| `TRB` | 海尔维第亚 | 0 | 4 | 4 | `TRB_scripted_effects.txt` | 0 |
| `TRY` | 圣三一综合学园 | 0 | 6 | 6 | `Kivotos_scripted_effects.txt` | 0 |
| `TUR` | 土耳其联邦 | 7 | 62 | 69 | `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt`, `TUR_scripted_effects.txt` | 3 |
| `UKR` | 乌克兰 | 0 | 4 | 4 | `UKR_scripted_effects.txt` | 0 |
| `USA` | 精灵圣教国 | 0 | 17 | 17 | `USA_scripted_effects.txt` | 0 |
| `WUH` | 湖广（武汉镇守府） | 0 | 33 | 33 | `WUH_scripted_effects.txt` | 0 |
| `YSE` | 圣杯东非干涉军 | 0 | 1 | 1 | `YSS_scripted_effects.txt` | 0 |
| `YSS` | 阿克苏姆-索维耶特联盟 | 9 | 83 | 92 | `YSS_scripted_effects.txt`, `YSS_scripted_triggers.txt` | 6 |
| `YUN` | 云贵总督府辖区 | 14 | 16 | 30 | `YUN_character_effects.txt`, `YUN_character_triggers.txt` | 0 |

## ABY（阿拜多斯高等学校）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`Kivotos_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Kivotos_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ABY_color_erosion_check_state` | Effect | `Kivotos_scripted_effects.txt:1413-1561` | state | 0 | [跨文件宿主: Kivotos_scripted_effects.txt] 色彩侵蚀地块检测 |
| `ABY_color_erosion_check_remove_manpower` | Effect | `Kivotos_scripted_effects.txt:1563-1591` | country | 1 | [跨文件宿主: Kivotos_scripted_effects.txt] 脚本效果 |

## AFG（摩登军政府）

- **统计**：Triggers 0 条 / Effects 17 条 / 合计 17 条；**来源文件**：`AFG_scripted_effects.txt`, `TAM_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `TAM_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `AFG_black_low_loyalty_increase_effect` | Effect | `AFG_scripted_effects.txt:1-10` | country | 0 | 脚本效果 |
| `AFG_black_low_popularity_increase_effect` | Effect | `AFG_scripted_effects.txt:11-20` | country | 0 | 脚本效果 |
| `AFG_black_medium_loyalty_increase_effect` | Effect | `AFG_scripted_effects.txt:22-31` | country | 0 | 脚本效果 |
| `AFG_black_medium_popularity_increase_effect` | Effect | `AFG_scripted_effects.txt:32-41` | country | 0 | 脚本效果 |
| `AFG_black_high_loyalty_increase_effect` | Effect | `AFG_scripted_effects.txt:43-52` | country | 0 | 脚本效果 |
| `AFG_black_high_popularity_increase_effect` | Effect | `AFG_scripted_effects.txt:53-62` | country | 0 | 脚本效果 |
| `AFG_black_low_loyalty_decrease_effect` | Effect | `AFG_scripted_effects.txt:64-73` | country | 0 | 脚本效果 |
| `AFG_black_low_popularity_decrease_effect` | Effect | `AFG_scripted_effects.txt:74-83` | country | 0 | 脚本效果 |
| `AFG_black_medium_loyalty_decrease_effect` | Effect | `AFG_scripted_effects.txt:85-94` | country | 0 | 脚本效果 |
| `AFG_black_medium_popularity_decrease_effect` | Effect | `AFG_scripted_effects.txt:95-104` | country | 0 | 脚本效果 |
| `AFG_black_high_loyalty_decrease_effect` | Effect | `AFG_scripted_effects.txt:106-115` | country | 0 | 脚本效果 |
| `AFG_black_high_popularity_decrease_effect` | Effect | `AFG_scripted_effects.txt:116-125` | country | 0 | 脚本效果 |
| `AFG_effect_change_leader_random` | Effect | `AFG_scripted_effects.txt:129-185` | country | 0 | 脚本效果 |
| `AFG_clr_head_of_government` | Effect | `AFG_scripted_effects.txt:197-207` | country | 6 | 脚本效果 |
| `AFG_unlock_political_advisor_slot` | Effect | `AFG_scripted_effects.txt:213-241` | country | 6 | 占位符顾问：解锁一个政治顾问栏位（AFG_Focus_temporary_government_reform_1~6 调用） |
| `AFG_unlock_high_command_slot` | Effect | `AFG_scripted_effects.txt:247-263` | country | 3 | 占位符顾问：解锁一个总司令栏位（AFG_Focus_temporary_army_reform_3~5 调用） |
| `AFG_win_civwar` | Effect | `TAM_scripted_effects.txt:5-8` | country | 0 | [跨文件宿主: TAM_scripted_effects.txt] 内战事件/部队/结算脚本 |

## ALG（阿斯拉）

- **统计**：Triggers 0 条 / Effects 1 条 / 合计 1 条；**来源文件**：`FRA_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `FRA_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ALG_remove_all_ideas` | Effect | `FRA_scripted_effects.txt:29-37` | country | 4 | [跨文件宿主: FRA_scripted_effects.txt] 批量清除相关民族精神 |

## ARF（犯罪神反抗军）

- **统计**：Triggers 0 条 / Effects 5 条 / 合计 5 条；**来源文件**：`NPT_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `NPT_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ARF_obtain_troops_civil_war` | Effect | `NPT_scripted_effects.txt:537-580` | country | 2 | [跨文件宿主: NPT_scripted_effects.txt] 内战事件/部队/结算脚本 |
| `ARF_gain_equipment_civil_war` | Effect | `NPT_scripted_effects.txt:582-616` | country / 入参:ARF_gain_artillery_equipment,ARF_gain_infantry_equipment,ARF_gain_support_equipment | 2 | [跨文件宿主: NPT_scripted_effects.txt] 内战事件/部队/结算脚本 |
| `ARF_gain_charater_from_NPT` | Effect | `NPT_scripted_effects.txt:952-970` | country | 3 | [跨文件宿主: NPT_scripted_effects.txt] 脚本效果 |
| `ARF_imprison_Ghiolar_bandits` | Effect | `NPT_scripted_effects.txt:972-991` | country | 1 | [跨文件宿主: NPT_scripted_effects.txt] 脚本效果 |
| `ARF_pay_x_num_ubs` | Effect | `NPT_scripted_effects.txt:993-1008` | country / 入参:ubs_save | 1 | [跨文件宿主: NPT_scripted_effects.txt] 脚本效果 |

## AST（学园都市）

- **统计**：Triggers 0 条 / Effects 3 条 / 合计 3 条；**来源文件**：`adorable_heart_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `adorable_heart_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `AST_jingfeiyusuan_clear_all` | Effect | `adorable_heart_scripted_effects.txt:2-10` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 清楚所有buff |
| `AST_jingfeiyusuan_level_up` | Effect | `adorable_heart_scripted_effects.txt:13-51` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 预算增加 |
| `AST_jingfeiyusuan_level_down` | Effect | `adorable_heart_scripted_effects.txt:54-92` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 预算减少 |

## AUS（奥地利帝国）

- **统计**：Triggers 1 条 / Effects 2 条 / 合计 3 条；**来源文件**：`GER_scripted_effects.txt`, `GER_scripted_triggers.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `GER_scripted_effects.txt`, `GER_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `AUS_propaganda_poster_slot_available` | Trigger | `GER_scripted_triggers.txt:1-13` | country / 入参:AUS_pub_slot_A,AUS_pub_slot_B,AUS_pub_slot_C | 11 | [跨文件宿主: GER_scripted_triggers.txt] 宣传海报槽位管理 |
| `AUS_set_pubilcity_slot` | Effect | `GER_scripted_effects.txt:1-32` | country / 入参:AUS_pub_slot_A,AUS_pub_slot_B,AUS_pub_slot_C | 11 | [跨文件宿主: GER_scripted_effects.txt] 宣传海报槽位管理 |
| `AUS_clr_pubilcity_slot` | Effect | `GER_scripted_effects.txt:34-65` | country / 入参:AUS_pub_slot_A,AUS_pub_slot_B,AUS_pub_slot_C | 11 | [跨文件宿主: GER_scripted_effects.txt] 宣传海报槽位管理 |

## BAL（吉斯塔特军政府）

- **统计**：Triggers 0 条 / Effects 3 条 / 合计 3 条；**来源文件**：`BAL_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `BAL_remove_all_head_of_government` | Effect | `BAL_scripted_effects.txt:1-12` | country | 13 | 脚本效果 |
| `BAL_mark_stance_of_character` | Effect | `BAL_scripted_effects.txt:14-189` | character | 1 | 结城友奈 |
| `BAL_civil_war_has_begun` | Effect | `BAL_scripted_effects.txt:191-518` | country | 2 | 内战事件/部队/结算脚本 |

## BAY（巴伐利亚）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`GER_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `GER_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `BAY_Improve_economic_situation` | Effect | `GER_scripted_effects.txt:322-357` | country | 7 | [跨文件宿主: GER_scripted_effects.txt] 经济指标/危机修正更新 |
| `BAY_Improve_political_situation` | Effect | `GER_scripted_effects.txt:405-440` | country | 6 | [跨文件宿主: GER_scripted_effects.txt] 脚本效果 |

## BLA（三女神统一战线）

- **统计**：Triggers 0 条 / Effects 3 条 / 合计 3 条；**来源文件**：`NPT_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `NPT_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `BLA_obtain_troops_civil_war` | Effect | `NPT_scripted_effects.txt:435-535` | country | 0 | [跨文件宿主: NPT_scripted_effects.txt] 内战事件/部队/结算脚本 |
| `BLA_gain_charater_from_NPT` | Effect | `NPT_scripted_effects.txt:904-920` | country | 1 | [跨文件宿主: NPT_scripted_effects.txt] 脚本效果 |
| `BLA_gain_charater_Ghiolar` | Effect | `NPT_scripted_effects.txt:1329-1338` | country | 1 | [跨文件宿主: NPT_scripted_effects.txt] 脚本效果 |

## BUL（保加利亚）

- **统计**：Triggers 2 条 / Effects 69 条 / 合计 71 条；**来源文件**：`BUL_scripted_effects.txt`, `BUL_scripted_triggers.txt`, `Middle_East_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `BUL_is_balkan_state` | Trigger | `BUL_scripted_triggers.txt:1-18` | state | 15 | 条件判定 |
| `is_little_ROM_area` | Trigger | `BUL_scripted_triggers.txt:20-29` | state | 1 | 条件判定 |
| `BUL_zveno_low_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:3-14` | country | 0 | Faction System |
| `BUL_zveno_low_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:16-27` | country | 0 | 脚本效果 |
| `BUL_zveno_medium_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:29-40` | country | 0 | 脚本效果 |
| `BUL_zveno_medium_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:42-53` | country | 0 | 脚本效果 |
| `BUL_zveno_high_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:55-66` | country | 0 | 脚本效果 |
| `BUL_zveno_high_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:68-79` | country | 0 | 脚本效果 |
| `BUL_zveno_low_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:81-92` | country | 0 | 脚本效果 |
| `BUL_zveno_low_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:94-105` | country | 0 | 脚本效果 |
| `BUL_zveno_medium_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:107-118` | country | 0 | 脚本效果 |
| `BUL_zveno_medium_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:120-131` | country | 0 | 脚本效果 |
| `BUL_zveno_high_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:133-144` | country | 0 | 脚本效果 |
| `BUL_zveno_high_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:146-157` | country | 0 | 脚本效果 |
| `BUL_bs_low_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:160-171` | country | 0 | BROAD SOCIALISTS |
| `BUL_bs_low_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:173-184` | country | 0 | 脚本效果 |
| `BUL_bs_medium_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:186-197` | country | 0 | 脚本效果 |
| `BUL_bs_medium_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:199-210` | country | 0 | 脚本效果 |
| `BUL_bs_high_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:212-223` | country | 0 | 脚本效果 |
| `BUL_bs_high_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:225-236` | country | 0 | 脚本效果 |
| `BUL_bs_low_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:238-249` | country | 0 | 脚本效果 |
| `BUL_bs_low_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:251-262` | country | 0 | 脚本效果 |
| `BUL_bs_medium_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:264-275` | country | 0 | 脚本效果 |
| `BUL_bs_medium_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:277-288` | country | 0 | 脚本效果 |
| `BUL_bs_high_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:290-301` | country | 0 | 脚本效果 |
| `BUL_bs_high_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:303-314` | country | 0 | 脚本效果 |
| `BUL_bzns_low_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:317-328` | country | 0 | AGRARIAN UNION |
| `BUL_bzns_low_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:330-341` | country | 0 | 脚本效果 |
| `BUL_bzns_medium_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:343-354` | country | 0 | 脚本效果 |
| `BUL_bzns_medium_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:356-367` | country | 0 | 脚本效果 |
| `BUL_bzns_high_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:369-380` | country | 0 | 脚本效果 |
| `BUL_bzns_high_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:382-393` | country | 0 | 脚本效果 |
| `BUL_bzns_low_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:395-406` | country | 0 | 脚本效果 |
| `BUL_bzns_low_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:408-419` | country | 0 | 脚本效果 |
| `BUL_bzns_medium_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:421-432` | country | 0 | 脚本效果 |
| `BUL_bzns_medium_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:434-445` | country | 0 | 脚本效果 |
| `BUL_bzns_high_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:447-458` | country | 0 | 脚本效果 |
| `BUL_bzns_high_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:460-471` | country | 0 | 脚本效果 |
| `BUL_nsm_low_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:474-485` | country | 0 | NATIONAL SOCIAL MOVEMENT |
| `BUL_nsm_low_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:487-498` | country | 0 | 脚本效果 |
| `BUL_nsm_medium_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:500-511` | country | 0 | 脚本效果 |
| `BUL_nsm_medium_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:513-524` | country | 0 | 脚本效果 |
| `BUL_nsm_high_loyalty_increase_effect` | Effect | `BUL_scripted_effects.txt:526-537` | country | 0 | 脚本效果 |
| `BUL_nsm_high_popularity_increase_effect` | Effect | `BUL_scripted_effects.txt:539-550` | country | 0 | 脚本效果 |
| `BUL_nsm_low_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:552-563` | country | 0 | 脚本效果 |
| `BUL_nsm_low_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:565-576` | country | 0 | 脚本效果 |
| `BUL_nsm_medium_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:578-589` | country | 0 | 脚本效果 |
| `BUL_nsm_medium_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:591-602` | country | 0 | 脚本效果 |
| `BUL_nsm_high_loyalty_decrease_effect` | Effect | `BUL_scripted_effects.txt:604-615` | country | 0 | 脚本效果 |
| `BUL_nsm_high_popularity_decrease_effect` | Effect | `BUL_scripted_effects.txt:617-628` | country | 0 | 脚本效果 |
| `BUL_communists_try_to_form_ff_effect` | Effect | `BUL_scripted_effects.txt:630-756` | country / 入参:BUL_ff_forming_probability | 0 | The Fatherland Front can only be formed if this variable becomes greater than 0 during this check |
| `BUL_ff_approaches_a_faction_effect` | Effect | `BUL_scripted_effects.txt:758-766` | country | 0 | 脚本效果 |
| `BUL_ff_preventive_action_taken` | Effect | `BUL_scripted_effects.txt:768-778` | country | 0 | This caps the player's ability to prevent the coup |
| `BUL_get_random_bulgarian_destination_royal_visit` | Effect | `BUL_scripted_effects.txt:780-929` | country | 0 | This works together with scripted loc |
| `BUL_get_random_bulgarian_destination_march` | Effect | `BUL_scripted_effects.txt:931-1080` | country | 0 | This works together with scripted loc |
| `BUL_replace_national_industrial_designer` | Effect | `BUL_scripted_effects.txt:1082-1119` | country | 0 | 脚本效果 |
| `BUL_replace_national_naval_designer` | Effect | `BUL_scripted_effects.txt:1121-1137` | country | 0 | 脚本效果 |
| `BUL_replace_national_aircraft_designer` | Effect | `BUL_scripted_effects.txt:1139-1176` | country | 0 | 脚本效果 |
| `BUL_set_buz_faction_values` | Effect | `BUL_scripted_effects.txt:1178-1400` | country | 0 | 脚本效果 |
| `BUL_add_hidden_targeted_ns` | Effect | `BUL_scripted_effects.txt:1403-1580` | country | 1 | Adds hidden NS granting attack & defense bonuses against the appropriate country (FROM - scope comes from "The |
| `BUL_add_improved_prussia_of_the_balkans_ns` | Effect | `BUL_scripted_effects.txt:1582-1637` | country | 0 | 脚本效果 |
| `BUL_add_weakened_prussia_of_the_balkans_ns` | Effect | `BUL_scripted_effects.txt:1639-1685` | country | 0 | 脚本效果 |
| `BUL_tsar_boris_may_die_effect` | Effect | `BUL_scripted_effects.txt:1687-1823` | country / 入参:BUL_tsar_boris_death_probability | 0 | Boris may die only if this variable becomes greater than 0 during this check |
| `BUL_halve_faction_management_decision_times` | Effect | `BUL_scripted_effects.txt:1825-1862` | country | 0 | 脚本效果 |
| `BUL_join_wars_of_from` | Effect | `BUL_scripted_effects.txt:1864-1882` | country | 0 | 脚本效果 |
| `BUL_remove_balkan_opinion_modifiers` | Effect | `BUL_scripted_effects.txt:1884-1902` | country | 0 | Requires scoping to the other country joining Bulgaria's faction or being puppeted by Bulgaria |
| `BUL_set_appropriate_cosmetic_tag` | Effect | `BUL_scripted_effects.txt:1905-1963` | country | 1 | Apply appropriate cosmetic tag so that 3D models change based on ideology |
| `BUL_remove_SL_all` | Effect | `Middle_East_scripted_effects.txt:2451-2480` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `BUL_economy_crisis_down` | Effect | `Middle_East_scripted_effects.txt:2482-2546` | country | 7 | [跨文件宿主: Middle_East_scripted_effects.txt] 经济指标/危机修正更新 |
| `BUL_rekindle_enthusiasm` | Effect | `Middle_East_scripted_effects.txt:2548-2585` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `BUL_army_reform` | Effect | `Middle_East_scripted_effects.txt:2587-2613` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |

## CAN（晴空王国）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`CAN_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `CAN_promote_regional_development` | Effect | `CAN_scripted_effects.txt:2-95` | state | 1 | 提升地区类型 |
| `CAN_promote_freedom_home` | Effect | `CAN_scripted_effects.txt:98-144` | country | 2 | 提升自由家园 |

## CHI（神州帝国）

- **统计**：Triggers 21 条 / Effects 20 条 / 合计 41 条；**来源文件**：`CHI_scripted_effects.txt`, `CHI_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`China_tribute_system_effect` (`CHI_scripted_effects.txt:3446`), `China_tribute_system_leader_modifier_effect` (`CHI_scripted_effects.txt:3483`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_independent_china_or_warlord` | Trigger | `CHI_scripted_triggers.txt:17-37` | country | 2 | Does not include sinkiang |
| `has_hyper_inflation` | Trigger | `CHI_scripted_triggers.txt:39-72` | country | 0 | 条件判定 |
| `is_literally_china` | Trigger | `CHI_scripted_triggers.txt:74-94` | country | 15 | 条件判定 |
| `is_literally_china_tooltip` | Trigger | `CHI_scripted_triggers.txt:95-100` | country | 0 | 条件判定 |
| `is_literally_china_not_prc` | Trigger | `CHI_scripted_triggers.txt:103-122` | country | 0 | Needed for SEA MIO reasons |
| `is_chinese_warlord` | Trigger | `CHI_scripted_triggers.txt:124-141` | country | 2 | 条件判定 |
| `is_chinese_warlord_tooltip` | Trigger | `CHI_scripted_triggers.txt:142-147` | country | 0 | 条件判定 |
| `CHI_tank_seller_for_subsidy` | Trigger | `CHI_scripted_triggers.txt:153-164` | country | 0 | 条件判定 |
| `CHI_plane_seller_for_subsidy` | Trigger | `CHI_scripted_triggers.txt:166-177` | country | 0 | 条件判定 |
| `CHI_indo_chinese_states` | Trigger | `CHI_scripted_triggers.txt:178-190` | state | 0 | Cambodia |
| `CHI_northwest_highway_states` | Trigger | `CHI_scripted_triggers.txt:192-200` | state | 0 | Urumqi |
| `CHI_hanoi_route_states` | Trigger | `CHI_scripted_triggers.txt:202-207` | state | 0 | Yunnan |
| `CHI_the_hump_states` | Trigger | `CHI_scripted_triggers.txt:209-215` | state | 0 | Xikang |
| `CHI_the_burma_road_states` | Trigger | `CHI_scripted_triggers.txt:217-226` | state | 0 | 条件判定 |
| `is_unequal_signatory` | Trigger | `CHI_scripted_triggers.txt:228-240` | country | 0 | 条件判定 |
| `CHI_northern_mandate_states` | Trigger | `CHI_scripted_triggers.txt:242-256` | state | 1 | Eastern Siberia |
| `CHI_southern_mandate_states` | Trigger | `CHI_scripted_triggers.txt:258-276` | state | 1 | North Indochina |
| `CHI_greater_game_states` | Trigger | `CHI_scripted_triggers.txt:278-288` | state | 1 | Alash |
| `CHI_northern_warlords` | Trigger | `CHI_scripted_triggers.txt:290-299` | country | 0 | 条件判定 |
| `CHI_western_warlords` | Trigger | `CHI_scripted_triggers.txt:301-309` | country | 0 | 条件判定 |
| `CHI_southern_warlords` | Trigger | `CHI_scripted_triggers.txt:311-317` | country | 0 | 条件判定 |
| `CHI_remove_all_ideas` | Effect | `CHI_scripted_effects.txt:1-27` | country | 32 | 批量清除相关民族精神 |
| `CHI_remove_all_eco_faction_ideas` | Effect | `CHI_scripted_effects.txt:29-39` | country | 2 | 批量清除相关民族精神 |
| `ROOT_get_in_the_competition_for_China_reunification` | Effect | `CHI_scripted_effects.txt:41-104` | country | 41 | 脚本效果 |
| `THIS_get_in_the_competition_for_China_reunification` | Effect | `CHI_scripted_effects.txt:106-167` | country | 0 | 脚本效果 |
| `CHI_Stable_society` | Effect | `CHI_scripted_effects.txt:169-205` | country | 0 | 脚本效果 |
| `CHI_Famine_relief` | Effect | `CHI_scripted_effects.txt:207-251` | country | 0 | 脚本效果 |
| `CHI_Improve_industry` | Effect | `CHI_scripted_effects.txt:253-297` | country | 10 | 脚本效果 |
| `CHI_huanjiexingzhengyali` | Effect | `CHI_scripted_effects.txt:299-334` | country | 81 | 脚本效果 |
| `CHI_puppet_released_tag_and_old_govern` | Effect | `CHI_scripted_effects.txt:337-658` | country / 入参:tag_to_release | 40 | 保持原政府傀儡-中国军阀 |
| `JAP_peace_with_unit_font` | Effect | `CHI_scripted_effects.txt:661-901` | country | 1 | 落日 |
| `clear_dead_chinese_tag_core` | Effect | `CHI_scripted_effects.txt:904-982` | country | 1 | 核心领土添加/清理判定 |
| `Crisis_of_CHI_Dynasty_Variable_effect` | Effect | `CHI_scripted_effects.txt:985-3001` | country | 19 | 中原王朝危机 |
| `Crisis_of_CHI_Dynasty_Var_effect` | Effect | `CHI_scripted_effects.txt:3004-3028` | country | 50 | 中原王朝危机危机度 |
| `CHI_army_reform_effect` | Effect | `CHI_scripted_effects.txt:3031-3066` | country | 4 | 军改 |
| `CHI_faction_influence_calculate` | Effect | `CHI_scripted_effects.txt:3069-3443` | country / 入参:CLU_faction_influence_var,CPC_faction_influence_var,Cadets_faction_influence_var / 数组:CHI_main_party_array,CHI_minor_party_array | 121 | 中国派系影响力 |
| `CHI_dismate_Build_chinese_united_font_effect` | Effect | `CHI_scripted_effects.txt:3494-3529` | country / 数组:global.former_china_unit_font_members | 1 | 脚本效果 |
| `CHI_send_to_Re_education_effect` | Effect | `CHI_scripted_effects.txt:3531-3539` | character | 3 | 送去劳改 |
| `CHI_lunar_build_table` | Effect | `CHI_scripted_effects.txt:3551-3956` | country / 数组:CHI_lunar_tbl | 1 | 脚本效果 |
| `CHI_lunar_read_slot` | Effect | `CHI_scripted_effects.txt:3959-3967` | country / 入参:CHI_lunar_mkey | 1 | 读当前槽：解出当月天数与月码（每月只跑一次） |
| `CHI_lunar_daily_effect` | Effect | `CHI_scripted_effects.txt:3970-3997` | country / 入参:CHI_lunar_day,CHI_lunar_mkey,CHI_lunar_tbl | 1 | 每天：日加一，跨月才进位到下一槽 |

## CZE（巴哈斯公国）

- **统计**：Triggers 10 条 / Effects 0 条 / 合计 10 条；**来源文件**：`CZE_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `CZE_is_last_state_with_dynamic_modifier` | Trigger | `CZE_scripted_triggers.txt:1-33` | state | 0 | 条件判定 |
| `CZE_has_neutrality_idea` | Trigger | `CZE_scripted_triggers.txt:34-40` | country | 0 | 条件判定 |
| `CZE_has_a_skoda_planes_focus` | Trigger | `CZE_scripted_triggers.txt:42-56` | country | 0 | Skoda Focus check triggers - used to check what focus |
| `CZE_has_a_skoda_no_focus` | Trigger | `CZE_scripted_triggers.txt:58-72` | country | 0 | The AI gets to cheat :3 |
| `CZE_has_a_skoda_any_focus` | Trigger | `CZE_scripted_triggers.txt:74-90` | country | 0 | The AI gets to cheat :3 |
| `CZE_has_a_skoda_infantry_focus` | Trigger | `CZE_scripted_triggers.txt:92-106` | country | 0 | The AI gets to cheat :3 |
| `CZE_has_a_skoda_tank_focus` | Trigger | `CZE_scripted_triggers.txt:108-122` | country | 0 | The AI gets to cheat :3 |
| `CZE_has_a_skoda_naval_focus_focus` | Trigger | `CZE_scripted_triggers.txt:124-138` | country | 0 | The AI gets to cheat :3 |
| `CZE_SLO_is_not_its_own_thing` | Trigger | `CZE_scripted_triggers.txt:140-164` | country | 0 | An exists check but extra safe |
| `CZE_RUT_is_not_its_own_thing` | Trigger | `CZE_scripted_triggers.txt:166-168` | country | 0 | An exists check but extra safe |

## DEN（杜伦布国）

- **统计**：Triggers 1 条 / Effects 16 条 / 合计 17 条；**来源文件**：`NORDIC_scripted_effects.txt`, `NORDIC_scripted_triggers.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `NORDIC_scripted_effects.txt`, `NORDIC_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `DEN_neia_in_power_and_faction_with_DVL` | Trigger | `NORDIC_scripted_triggers.txt:232-240` | country | 5 | [跨文件宿主: NORDIC_scripted_triggers.txt] 条件判定 |
| `DEN_remove_all_head_of_government` | Effect | `NORDIC_scripted_effects.txt:1-8` | country | 6 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_deepen_the_great_depression` | Effect | `NORDIC_scripted_effects.txt:10-66` | country | 5 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_alleviate_the_great_depression` | Effect | `NORDIC_scripted_effects.txt:68-111` | country | 6 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_strike_intensification` | Effect | `NORDIC_scripted_effects.txt:113-161` | country | 6 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_strike_relief` | Effect | `NORDIC_scripted_effects.txt:163-200` | country | 5 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_intensification_of_contradiction` | Effect | `NORDIC_scripted_effects.txt:202-237` | country / 入参:DEN_contradiction,DEN_contradiction_total | 11 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_contradiction_alleviation` | Effect | `NORDIC_scripted_effects.txt:239-270` | country / 入参:DEN_cooperation,DEN_cooperation_total | 12 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_sparks_progress_100` | Effect | `NORDIC_scripted_effects.txt:272-294` | country / 入参:DEN_sparks_progress_var | 16 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_unseal_Star_Sea_Academy_effect` | Effect | `NORDIC_scripted_effects.txt:296-339` | country | 1 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_set_difference_var_in_baltic_sea` | Effect | `NORDIC_scripted_effects.txt:341-351` | country | 6 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_Land_of_Magic_and_Gears_effect` | Effect | `NORDIC_scripted_effects.txt:785-805` | country / 入参:DEN_Core_Gear_num3_var,DEN_Land_of_Magic_and_Gears_var | 8 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_Land_of_Magic_and_Gears_modifier_effect` | Effect | `NORDIC_scripted_effects.txt:807-817` | country | 8 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `gain_DVL_arms_aid` | Effect | `NORDIC_scripted_effects.txt:820-841` | country | 1 | [跨文件宿主: NORDIC_scripted_effects.txt] 援助 |
| `DEN_init_DVL_neia_tribute_modifier` | Effect | `NORDIC_scripted_effects.txt:844-861` | country | 1 | [跨文件宿主: NORDIC_scripted_effects.txt] 杜伦布涅亚线同步强化魔导国 |
| `DEN_step_DVL_neia_tribute_modifier` | Effect | `NORDIC_scripted_effects.txt:863-871` | country | 32 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `DEN_notify_DVL_neia_sync_alert` | Effect | `NORDIC_scripted_effects.txt:873-878` | country | 32 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |

## DVL（魔导国）

- **统计**：Triggers 9 条 / Effects 47 条 / 合计 56 条；**来源文件**：`DVL_scripted_effects.txt`, `DVL_super_magic_effects.txt`, `DVL_super_magic_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`DVL_Berlin_Economic_Agreement_effect` (`DVL_scripted_effects.txt:5105`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `DVL_super_magic_system_enabled` | Trigger | `DVL_super_magic_triggers.txt:4-28` | country | 18 | 超位魔法系统总启用判定（三档开局规则 + 政权护栏 + 兼容子模组超级骨头旗标） |
| `DVL_sm_is_valid_target` | Trigger | `DVL_super_magic_triggers.txt:31-39` | country | 14 | 有效超位打击目标（排除魔导国自身及1936德意志内战三邦 SHL/BAY/RHI） |
| `DVL_is_frontline_engaged_target` | Trigger | `DVL_super_magic_triggers.txt:42-69` | country | 11 | 前线直接交战目标判定（接壤、阵营接壤、互占核心或欧洲首都） |
| `DVL_is_homeland_state` | Trigger | `DVL_super_magic_triggers.txt:72-93` | state | 2 | 魔导国1936固有本土18州判定（不含后期扩张区） |
| `DVL_enemy_occupies_homeland` | Trigger | `DVL_super_magic_triggers.txt:96-107` | country | 9 | 当前敌国是否正占领魔导国固有本土州（已排除德意志内战三邦） |
| `DVL_homeland_invaded` | Trigger | `DVL_super_magic_triggers.txt:110-118` | country | 1 | 魔导国固有本土是否正遭有效敌军入侵 |
| `DVL_sm_shub_ai_phase_ready` | Trigger | `DVL_super_magic_triggers.txt:121-127` | country | 1 | AI黑山羊施法就绪判定 |
| `DVL_super_magic_barrier_enabled` | Trigger | `DVL_super_magic_triggers.txt:130-146` | country | 3 | 博丽大结界破障启用判定 |
| `DVL_sm_maginot_target_ready` | Trigger | `DVL_super_magic_triggers.txt:149-164` | country | 4 | 博丽大结界超位动态守军触发判定 |
| `DVL_Calculate_Undead_Economy` | Effect | `DVL_scripted_effects.txt:2-55` | country / 入参:jobless_rate,undead_substitution_rate | 24 | 计算经济 |
| `DVL_Calculate_ATRI` | Effect | `DVL_scripted_effects.txt:58-121` | country | 98 | 计算亚托莉 |
| `DVL_Refresh_ATRI` | Effect | `DVL_scripted_effects.txt:124-138` | country | 2 | 亚托莉刷新 |
| `DVL_ATRI_Itinerary_01_effect` | Effect | `DVL_scripted_effects.txt:141-710` | country / 入参:DVL_ATRI_Study_Plan_project_1_VAR,mood_of_ATRI | 1 | 亚托莉行程 |
| `DVL_ATRI_Itinerary_02_effect` | Effect | `DVL_scripted_effects.txt:711-1280` | country / 入参:DVL_ATRI_Study_Plan_project_2_VAR,mood_of_ATRI | 1 | 脚本效果 |
| `DVL_ATRI_Itinerary_03_effect` | Effect | `DVL_scripted_effects.txt:1281-1850` | country / 入参:DVL_ATRI_Study_Plan_project_3_VAR,mood_of_ATRI | 1 | 脚本效果 |
| `DVL_ATRI_Itinerary_04_effect` | Effect | `DVL_scripted_effects.txt:1851-2420` | country / 入参:DVL_ATRI_Study_Plan_project_4_VAR,mood_of_ATRI | 1 | 脚本效果 |
| `DVL_ATRI_Itinerary_05_effect` | Effect | `DVL_scripted_effects.txt:2421-2990` | country / 入参:DVL_ATRI_Study_Plan_project_5_VAR,mood_of_ATRI | 1 | 脚本效果 |
| `DVL_ATRI_Itinerary_06_effect` | Effect | `DVL_scripted_effects.txt:2991-3561` | country / 入参:DVL_ATRI_Study_Plan_project_6_VAR,mood_of_ATRI | 1 | 脚本效果 |
| `DVL_ATRI_Reward_Settlement` | Effect | `DVL_scripted_effects.txt:3564-4046` | country / 入参:AirForce_capabilities_of_ATRI,Army_capabilities_of_ATRI,Financial_capabilities_of_ATRI | 6 | 亚托莉奖励结算 |
| `DVL_ATRI_Itinerary_for_ai` | Effect | `DVL_scripted_effects.txt:4049-4298` | country / 入参:temp_AirForce_capabilities_of_ATRI,temp_Army_capabilities_of_ATRI,temp_Financial_capabilities_of_ATRI | 2 | 亚托莉行程AI |
| `DVL_ATRI_random_army_event` | Effect | `DVL_scripted_effects.txt:4301-4346` | country | 5 | 亚托莉陆军随机事件 |
| `DVL_ATRI_random_navy_event` | Effect | `DVL_scripted_effects.txt:4349-4394` | country | 5 | 亚托莉海军随机事件 |
| `DVL_ATRI_random_air_event` | Effect | `DVL_scripted_effects.txt:4397-4442` | country | 5 | 亚托莉空军随机事件 |
| `DVL_ATRI_random_economy_event` | Effect | `DVL_scripted_effects.txt:4445-4490` | country | 5 | 亚托莉经济随机事件 |
| `DVL_ATRI_random_political_event` | Effect | `DVL_scripted_effects.txt:4493-4538` | country | 5 | 亚托莉政治随机事件 |
| `DVL_ATRI_be_political_advisor` | Effect | `DVL_scripted_effects.txt:4541-4556` | country / 入参:AirForce_capabilities_of_ATRI,Financial_capabilities_of_ATRI,Political_capabilities_of_ATRI | 45 | 亚托莉成为内阁 |
| `DVL_remove_all_ideas` | Effect | `DVL_scripted_effects.txt:4559-4571` | country | 12 | 移除所有副领袖 |
| `DVL_unit_leader_get_random_skill` | Effect | `DVL_scripted_effects.txt:4574-4608` | country | 43 | 随机增加一项属性一点（作用域：将领） |
| `DVL_add_to_diary` | Effect | `DVL_scripted_effects.txt:4611-4616` | country / 数组:DVL_diary_of_Anzi_history_time,DVL_diary_of_Anzi_new | 14 | 日记 |
| `DVL_Card_settlement` | Effect | `DVL_scripted_effects.txt:4619-4673` | country / 入参:Get_DVL_selected_card_var | 1 | 卡牌结算 |
| `DVL_Gacha_effect` | Effect | `DVL_scripted_effects.txt:4676-4816` | country | 1 | 抽卡 |
| `DVL_Chino_painted_eggshell` | Effect | `DVL_scripted_effects.txt:4819-4832` | country / 数组:DVL_card_library_array | 1 | 琪诺彩蛋 |
| `DVL_Battle_for_prime_ministers_event` | Effect | `DVL_scripted_effects.txt:4835-5005` | country | 2 | 宰相之治事件 |
| `DVL_ATRI_paly_event` | Effect | `DVL_scripted_effects.txt:5008-5102` | country | 6 | 亚托莉游玩事件 |
| `DVL_sm_sync_ubs_ui` | Effect | `DVL_super_magic_effects.txt:4-14` | country / 入参:ubs_save | 2 | UBS储备余额同步（负余额转负债并刷新银行UI） |
| `DVL_sm_broadcast_alert_to_players` | Effect | `DVL_super_magic_effects.txt:17-37` | country / 入参:temp_dvl_alert_sfx | 3 | 联机安全右下角弹窗派发（通过隐藏事件切入各玩家ROOT作用域） |
| `DVL_sm_pick_best_state` | Effect | `DVL_super_magic_effects.txt:40-227` | country / 入参:DVL_sm_best_st_id | 18 | 魔导国超位魔法落点评分 |
| `DVL_sm_recalc_disrupt` | Effect | `DVL_super_magic_effects.txt:230-321` | country / 入参:DVL_sm_disrupt,DVL_sm_warn_st_1,DVL_sm_warn_st_2 | 14 | 三维干扰度重算（达100%立即完美打断并触发反噬） |
| `DVL_sm_op_jamming` | Effect | `DVL_super_magic_effects.txt:324-355` | country / 入参:ubs_save | 1 | 反制1：假信标电磁干扰 |
| `DVL_sm_op_commando` | Effect | `DVL_super_magic_effects.txt:358-403` | country | 1 | 反制2：突袭魔力增幅塔 |
| `DVL_sm_op_arcane` | Effect | `DVL_super_magic_effects.txt:406-433` | country / 入参:ubs_save | 1 | 反制3：逆向破魔结界 |
| `DVL_sm_op_civil` | Effect | `DVL_super_magic_effects.txt:436-451` | country | 1 | 反制4：紧急民防疏散 |
| `DVL_sm_spawn_chant_rings` | Effect | `DVL_super_magic_effects.txt:454-561` | country / 入参:DVL_sm_desp_mode,DVL_sm_warn_st_1,DVL_sm_warn_st_2 | 4 | 地图3D咏唱法阵生成 |
| `DVL_sm_clear_chant_rings` | Effect | `DVL_super_magic_effects.txt:564-568` | country | 3 | 地图3D咏唱法阵清理 |
| `DVL_sm_clear_strike_entities` | Effect | `DVL_super_magic_effects.txt:571-590` | country | 2 | 地图3D爆发实体回收 |
| `DVL_sm_schedule_maginot_strike` | Effect | `DVL_super_magic_effects.txt:593-618` | country | 4 | 博丽大结界超位蓄力预约 |
| `DVL_sm_execute_maginot_strike` | Effect | `DVL_super_magic_effects.txt:621-745` | country / 入参:global.DVL_sm_maginot_victim | 1 | 博丽大结界超位隔日引爆 |
| `DVL_sm_sync_lingering_fx` | Effect | `DVL_super_magic_effects.txt:748-912` | country | 2 | 超位地块残留同步回收 |
| `DVL_sm_clear_warning_state` | Effect | `DVL_super_magic_effects.txt:915-942` | country | 10 | 清理超位预警状态 |
| `DVL_sm_trigger_perfect_break` | Effect | `DVL_super_magic_effects.txt:945-970` | country | 2 | 100%完美打断并触发反噬 |
| `DVL_sm_start_warning` | Effect | `DVL_super_magic_effects.txt:973-1100` | country / 入参:DVL_sm_best_st_id,DVL_sm_desp_mode,DVL_sm_warn_st_1 | 16 | 启动超位魔法预警（需预置 temp_dvl_sm_target 与 temp_dvl_sm_mode: 0=天空坠落, 1=黑山羊, 2=课金沙漏） |
| `DVL_sm_fire_nuke_at_hit_state` | Effect | `DVL_super_magic_effects.txt:1103-1252` | country / 入参:DVL_sm_camera_st_id,DVL_sm_desp_mode,DVL_sm_hit_st_id | 12 | 单州落弹爆发与3D实体生成 |
| `DVL_sm_summon_dark_young` | Effect | `DVL_super_magic_effects.txt:1255-1356` | country / 入参:num_battalions_with_type@DVL_dark_young,temp_goat_count | 3 | 黑山羊幼崽召唤（全军上限 < 125 营） |
| `DVL_sm_execute_strike` | Effect | `DVL_super_magic_effects.txt:1359-1702` | country / 入参:DVL_sm_best_st_id,DVL_sm_camera_st_id,DVL_sm_desp_mode | 3 | 超位打击四档结算（在受击目标国作用域执行） |
| `DVL_sm_check_ai_desperate_cast` | Effect | `DVL_super_magic_effects.txt:1705-1874` | country / 入参:DVL_front_war_weeks | 3 | AI黑山羊与本土瞬发巡检 |
| `DVL_sm_check_ai_war_warning` | Effect | `DVL_super_magic_effects.txt:1877-1978` | country / 入参:DVL_sm_warn_st_1 | 3 | AI天空坠落巡检 |

## ELF（艾尔芙盟约）

- **统计**：Triggers 0 条 / Effects 1 条 / 合计 1 条；**来源文件**：`ELF_scripted_effects.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`FourSeasons_effect` (`ELF_scripted_effects.txt:11`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ELF_FourSeasons_modifier_effect` | Effect | `ELF_scripted_effects.txt:2-9` | country | 3 | 四季盟约领袖buff计算 |

## ENG（圣杯国）

- **统计**：Triggers 15 条 / Effects 71 条 / 合计 86 条；**来源文件**：`ENG_scripted_effects.txt`, `ENG_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`wto_effect` (`ENG_scripted_effects.txt:4310`), `Wto_leader_modifier_effect` (`ENG_scripted_effects.txt:4326`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `trigger_is_in_third_international` | Trigger | `ENG_scripted_triggers.txt:2-7` | country | 0 | 萌心 |
| `trigger_is_in_axis` | Trigger | `ENG_scripted_triggers.txt:9-14` | country | 0 | 条件判定 |
| `trigger_is_in_ally` | Trigger | `ENG_scripted_triggers.txt:16-21` | country | 0 | 是同盟国成员 |
| `trigger_is_in_Imperial_Front` | Trigger | `ENG_scripted_triggers.txt:23-28` | country | 3 | 是帝国阵线成员 |
| `trigger_is_DVL_or_his_friend` | Trigger | `ENG_scripted_triggers.txt:31-40` | country | 0 | 是戴比路克及其盟友 |
| `trigger_is_JAP_or_his_friend` | Trigger | `ENG_scripted_triggers.txt:41-50` | country | 3 | 是樱花国及其盟友 |
| `trigger_is_ENG_or_his_friend` | Trigger | `ENG_scripted_triggers.txt:51-60` | country | 2 | 是圣杯王国国及其盟友 |
| `trigger_DVL_come_in` | Trigger | `ENG_scripted_triggers.txt:62-73` | country | 6 | 外星侵略者逼近(在本省份有部队) |
| `trigger_DVL_are_coming` | Trigger | `ENG_scripted_triggers.txt:74-94` | country | 1 | 外星侵略者逼近(在临近省份或本省有部队) |
| `is_controlled_by_DVL_or_ally` | Trigger | `ENG_scripted_triggers.txt:95-100` | state | 8 | 被外星侵略者控制 |
| `trigger_JAP_are_coming` | Trigger | `ENG_scripted_triggers.txt:102-122` | country | 5 | 日军逼近(在临近省份或本省有部队) |
| `trigger_JAP_come_in` | Trigger | `ENG_scripted_triggers.txt:123-134` | country | 7 | 日军逼近(在本省份有部队) |
| `trigger_ENG_come_in` | Trigger | `ENG_scripted_triggers.txt:136-147` | country | 14 | 圣杯逼近(在本省份有部队) |
| `is_controlled_by_JAP_or_ally` | Trigger | `ENG_scripted_triggers.txt:150-155` | state | 15 | 被日军控制 |
| `is_controlled_by_ENG_or_ally` | Trigger | `ENG_scripted_triggers.txt:157-162` | state | 32 | 被圣杯王国控制 |
| `ENG_yiyuan_icon_frames` | Effect | `ENG_scripted_effects.txt:3-60` | country | 19 | ENG圣杯预设 |
| `VAR_ENG_wjcd_clamp` | Effect | `ENG_scripted_effects.txt:61-67` | country | 13 | 限制大萧条危机程度的大小 |
| `VAR_ENG_syrs_clamp` | Effect | `ENG_scripted_effects.txt:68-74` | country | 3 | 限制大萧条失业人数的大小 |
| `VAR_ENG_syy_support_clamp` | Effect | `ENG_scripted_effects.txt:75-81` | country | 6 | 限制上议院(贵族院)支持 |
| `VAR_ENG_xyy_support_clamp` | Effect | `ENG_scripted_effects.txt:82-88` | country | 6 | 限制下议院(平民院)支持 |
| `VAR_ENG_jisuan_influence_jijindu` | Effect | `ENG_scripted_effects.txt:89-94` | country | 91 | 影响力和激进度相关计算合集 |
| `VAR_ENG_all_influence_clamp` | Effect | `ENG_scripted_effects.txt:95-116` | country | 6 | 限制各党派影响力 |
| `VAR_ENG_all_jijindu_clamp` | Effect | `ENG_scripted_effects.txt:117-138` | country | 11 | 限制各党派激进度 |
| `ENG_jisuan_all_support` | Effect | `ENG_scripted_effects.txt:139-181` | country | 6 | 计算各党派支持率 |
| `ENG_jisuan_VAR_dxtdyx` | Effect | `ENG_scripted_effects.txt:182-214` | country | 8 | 计算大萧条的影响 |
| `ENG_panduan_yxgyh` | Effect | `ENG_scripted_effects.txt:215-253` | country | 4 | 判断有限国有化民族精神 |
| `ENG_panduan_ldqy` | Effect | `ENG_scripted_effects.txt:254-296` | country | 4 | 判断垄断企业民族精神 |
| `ENG_jisuan_jbsc` | Effect | `ENG_scripted_effects.txt:297-421` | country | 7 | 军备生产相关计算 |
| `ENG_panding_thpz` | Effect | `ENG_scripted_effects.txt:423-460` | country / 入参:VAR_ENG_tzl | 18 | 金融相关 |
| `ENG_jisuan_VAR_thpzl` | Effect | `ENG_scripted_effects.txt:462-473` | country | 1 | 计算通胀的影响 |
| `ENG_jisuan_VAR_thjsl` | Effect | `ENG_scripted_effects.txt:474-485` | country | 1 | 计算通缩的影响 |
| `ENG_jisuan_sbwggz_lixi_1` | Effect | `ENG_scripted_effects.txt:486-498` | country | 1 | 计算全年债券利息 |
| `ENG_jisuan_sbwggz_lixi_2` | Effect | `ENG_scripted_effects.txt:499-511` | country | 1 | 计算半年债券利息 |
| `ENG_panding_sbwggz_cfrw` | Effect | `ENG_scripted_effects.txt:512-521` | country | 3 | 判定是否触发债券到期任务 |
| `ENG_jisuan_VAR_ewzc_xyyxw` | Effect | `ENG_scripted_effects.txt:523-574` | country | 6 | 计算由下议院席位获得的额外支持 |
| `ENG_jisuan_VAR_ewzc_dqzcl` | Effect | `ENG_scripted_effects.txt:575-618` | country | 16 | 计算由当前支持率获得的额外支持 |
| `ENG_jisuan_bop_zyzd` | Effect | `ENG_scripted_effects.txt:619-642` | country | 4 | 计算bop中左翼主导的收益 |
| `ENG_sheding_yhzc_85_300` | Effect | `ENG_scripted_effects.txt:644-652` | country | 4 | 议案初始支持为上议院85，下议院300，并计算额外支持 |
| `ENG_sheding_yhzc_75_285` | Effect | `ENG_scripted_effects.txt:653-661` | country | 2 | 议案初始支持为上议院75，下议院285，并计算额外支持 |
| `ENG_sheding_yhzc_65_265` | Effect | `ENG_scripted_effects.txt:662-670` | country | 5 | 议案初始支持为上议院65，下议院265，并计算额外支持 |
| `ENG_sheding_yhzc_55_285` | Effect | `ENG_scripted_effects.txt:671-679` | country | 4 | 议案初始支持为上议院55，下议院285，并计算额外支持 |
| `ENG_sheding_yhzc_75_265` | Effect | `ENG_scripted_effects.txt:680-688` | country | 1 | 议案初始支持为上议院75，下议院265，并计算额外支持 |
| `ENG_jisuan_xuanju_jieguo` | Effect | `ENG_scripted_effects.txt:690-754` | country / 入参:ENG_gongdang_baoshoudang_support,ENG_lianhezhenxian_support,ENG_qjlm_support | 2 | 计算选举结果 |
| `ENG_jisuan_xyy_xiweifenpei` | Effect | `ENG_scripted_effects.txt:755-792` | country | 1 | 下议院席位分配计算 |
| `ENG_yushe_zzd_influence_add_10` | Effect | `ENG_scripted_effects.txt:795-829` | country | 10 | 执政党相关预设 |
| `ENG_yushe_zzd_influence_add_5` | Effect | `ENG_scripted_effects.txt:830-864` | country | 3 | 执政党影响力增加5 |
| `ENG_yushe_zzd_influence_add_1` | Effect | `ENG_scripted_effects.txt:865-899` | country | 0 | 执政党影响力增加1 |
| `ENG_yushe_zzd_influence_jian_10` | Effect | `ENG_scripted_effects.txt:900-934` | country | 4 | 执政党影响力减少10 |
| `ENG_yushe_zzd_influence_jian_5` | Effect | `ENG_scripted_effects.txt:935-969` | country | 1 | 执政党影响力减少5 |
| `ENG_jiesuan_zzd_influence_monthly` | Effect | `ENG_scripted_effects.txt:970-1004` | country | 1 | 每月执政党影响力结算 |
| `ENG_Seat_calculation` | Effect | `ENG_scripted_effects.txt:1010-1077` | country / 数组:ENG_hounse_of_commons_window_array,ROOT.ENG_hounse_of_commons_window_array | 3 | 议院gui |
| `ENG_Support_rate_pie_chart_calculation` | Effect | `ENG_scripted_effects.txt:1080-1111` | country | 1 | 支持率饼图计算 |
| `ENG_Support_rate_progress_bar_calculation` | Effect | `ENG_scripted_effects.txt:1114-1173` | country | 1 | 支持率进度条计算 |
| `ENG_add_to_his_motion_and_change_to_none` | Effect | `ENG_scripted_effects.txt:1176-1191` | country / 数组:ENG_Parliament_past_motion,ENG_Parliament_past_motion_state | 0 | 加入历史议案 |
| `ENG_jisuan_London_control` | Effect | `ENG_scripted_effects.txt:1196-1199` | country | 16 | 控制程度计算合集 |
| `ENG_jisuan_London_fortress` | Effect | `ENG_scripted_effects.txt:1200-1203` | country | 14 | 要塞等级计算合集 |
| `ENG_jisuan_London_defense` | Effect | `ENG_scripted_effects.txt:1204-1206` | country | 20 | 防卫力量计算合集 |
| `ENG_var_gui_control_degree_clamp` | Effect | `ENG_scripted_effects.txt:1208-1279` | country | 1 | 全地区控制程度限制大小 |
| `ENG_var_gui_defense_power_clamp` | Effect | `ENG_scripted_effects.txt:1280-1351` | country | 1 | 全地区防御力量限制大小 |
| `ENG_var_gui_fortress_level_clamp` | Effect | `ENG_scripted_effects.txt:1352-1423` | country | 1 | 全地区要塞等级限制大小 |
| `ENG_panding_London_state_first_owner_blue` | Effect | `ENG_scripted_effects.txt:1425-1635` | state / 入参:01,02,04 | 1 | 判定蓝线一阶段地块归属 |
| `ENG_jisuan_London_manpower_select_defense_effect` | Effect | `ENG_scripted_effects.txt:1637-1748` | country | 19 | 计算当前防卫力量的增减效果 |
| `ENG_jisuan_London_fortress_effect` | Effect | `ENG_scripted_effects.txt:1749-1757` | country | 4 | 计算要塞效果 |
| `ENG_London_close_manpower_defense_window` | Effect | `ENG_scripted_effects.txt:1759-1775` | country | 20 | 关闭防御，进攻，特殊行动界面合集 |
| `ENG_panding_London_state_owner_to_player` | Effect | `ENG_scripted_effects.txt:1777-1786` | country / 入参:ENG_London_map_selected_state | 1 | 将当前地块归属划归玩家 |
| `ENG_panding_London_left_mission_where` | Effect | `ENG_scripted_effects.txt:1788-1837` | country / 入参:05,06,07 | 5 | 判定联合阵线扩张任务出现在哪个地区 |
| `ENG_jisuan_London_left_revolution_num_of_army` | Effect | `ENG_scripted_effects.txt:1839-1976` | country / 入参:05,06,07 | 1 | 左翼激进度及势力加成兵力计算，和地区调整 |
| `ENG_jisuan_London_blue_round_start` | Effect | `ENG_scripted_effects.txt:1978-2072` | country / 入参:01,04,05 | 2 | 首警司回合开始 |
| `ENG_jisuan_London_blue_round_end` | Effect | `ENG_scripted_effects.txt:2074-2077` | country | 0 | 首警司回合结束 |
| `ENG_jisuan_London_left_round_start` | Effect | `ENG_scripted_effects.txt:2079-2113` | country / 入参:05,06 | 1 | 联合阵线回合开始 |
| `ENG_jisuan_London_left_round_end` | Effect | `ENG_scripted_effects.txt:2115-2343` | country / 入参:ENG_London_ai_selected_state,VAR_ENG_London_ai_left_attack_area_2,VAR_ENG_London_ai_left_attack_area_3 | 1 | 联合阵线回合结算 |
| `ENG_jisuan_London_right_round_start` | Effect | `ENG_scripted_effects.txt:2345-2347` | country | 1 | 右翼回合开始 |
| `ENG_jisuan_London_right_round_end` | Effect | `ENG_scripted_effects.txt:2349-2516` | country / 入参:VAR_ENG_London_ai_left_attack_area_2,VAR_ENG_London_ai_left_attack_area_3,VAR_ENG_London_ai_left_defense_area_2 | 1 | 右翼回合结算 |
| `ENG_panding_London_left_xsfy` | Effect | `ENG_scripted_effects.txt:2519-2704` | country / 入参:01,05,06 | 2 | ai设计模块 |
| `ENG_panding_London_left_jgpd` | Effect | `ENG_scripted_effects.txt:2705-3011` | country / 入参:01,02,05 | 4 | 左翼进攻判定 |
| `ENG_London_left_zgjfy` | Effect | `ENG_scripted_effects.txt:3012-3040` | country / 入参:ENG_London_ai_selected_state,VAR_ENG_London_gui_manpower_red_number_infantry | 1 | 左翼正规军防御 |
| `ENG_London_left_cwdjg` | Effect | `ENG_scripted_effects.txt:3041-3096` | country / 入参:ENG_London_ai_selected_state,VAR_ENG_London_gui_manpower_red_number_magic | 1 | 左翼赤卫队进攻 |
| `ENG_panding_London_right_xsfy` | Effect | `ENG_scripted_effects.txt:3098-3235` | country / 入参:08,09,10 | 2 | 右翼防御判定 |
| `ENG_panding_London_right_jgpd` | Effect | `ENG_scripted_effects.txt:3236-3604` | country / 入参:02,08,09 | 3 | 右翼进攻判定 |
| `ENG_London_right_pj` | Effect | `ENG_scripted_effects.txt:3605-3691` | country / 入参:02,08,09 | 1 | 右翼炮击判定 |
| `ENG_new_members_join_wto` | Effect | `ENG_scripted_effects.txt:3693-3712` | country / 数组:global.wto_member | 0 | wto相关 |
| `ENG_members_remove_wto` | Effect | `ENG_scripted_effects.txt:3714-3721` | country / 数组:global.wto_member | 0 | 有成员离开世贸 |
| `ENG_count_enterprise_proportion` | Effect | `ENG_scripted_effects.txt:3845-3873` | country | 14 | 科技革命 |
| `ENG_count_me_research_speed` | Effect | `ENG_scripted_effects.txt:3879-3918` | country | 42 | 奇迹工程 |
| `ENG_count_me_research_progress` | Effect | `ENG_scripted_effects.txt:3921-3925` | country | 1 | 每月研究进度 |
| `ENG_JIETI` | Effect | `ENG_scripted_effects.txt:4196-4306` | country / 数组:global.former_eng_members | 1 | 脚本效果 |

## ETH（阿克苏姆）

- **统计**：Triggers 1 条 / Effects 0 条 / 合计 1 条；**来源文件**：`ETH_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ETH_is_horn_of_africa_original_tag` | Trigger | `ETH_scripted_triggers.txt:1-6` | country | 0 | 条件判定 |

## FIN（索米共和国）

- **统计**：Triggers 0 条 / Effects 7 条 / 合计 7 条；**来源文件**：`NORDIC_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `NORDIC_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `FIN_nationalist_sentiment_rise` | Effect | `NORDIC_scripted_effects.txt:353-388` | country | 5 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_intense_land_conflicts_down` | Effect | `NORDIC_scripted_effects.txt:390-433` | country | 6 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_remove_all_head_of_government` | Effect | `NORDIC_scripted_effects.txt:435-444` | country | 5 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_shimada_family_back` | Effect | `NORDIC_scripted_effects.txt:446-482` | country | 2 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_winter_war_effect` | Effect | `NORDIC_scripted_effects.txt:484-497` | country | 1 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_white_back_from_SWE` | Effect | `NORDIC_scripted_effects.txt:499-518` | country | 2 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |
| `FIN_white_go_out` | Effect | `NORDIC_scripted_effects.txt:520-541` | country | 1 | [跨文件宿主: NORDIC_scripted_effects.txt] 脚本效果 |

## FOR（台湾行都（东南苦行山流亡））

- **统计**：Triggers 0 条 / Effects 5 条 / 合计 5 条；**来源文件**：`FOR_exile_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `FOR_execute_taiwan_exile_effect` | Effect | `FOR_exile_scripted_effects.txt:1-910` | country / 目标:FOR_socialist_mainland | 1 | 立刻取消大陆留守军的统一竞赛竞争者身份，避免卡死大陆胜利者统一中国 |
| `FOR_merge_victorious_remnant_effect` | Effect | `FOR_exile_scripted_effects.txt:913-952` | country | 1 | 大陆留守军获胜后与台湾行都合并回归 |
| `FOR_enable_mainland_compliance_coring_effect` | Effect | `FOR_exile_scripted_effects.txt:955-1019` | country | 3 | 解锁中国大陆全境顺从度造核（与全中国统一竞争者 50%/80% 顺从度造核机制完全一致） |
| `FOR_deliver_grail_destroyers_effect` | Effect | `FOR_exile_scripted_effects.txt:1022-1064` | country | 2 | 交付4艘圣杯租借驱逐舰（兼容MTG/非MTG，零科技缺失报错） |
| `FOR_deliver_grail_cruisers_effect` | Effect | `FOR_exile_scripted_effects.txt:1067-1106` | country | 1 | 交付2艘圣杯采购轻巡洋舰（兼容MTG/非MTG） |

## FRA（幻想乡）

- **统计**：Triggers 9 条 / Effects 56 条 / 合计 65 条；**来源文件**：`FRA_scripted_effects.txt`, `FRA_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`COST_800_UBS_LOAD` (`FRA_scripted_effects.txt:3617`), `COST_500_UBS_LOAD` (`FRA_scripted_effects.txt:3638`), `COST_400_UBS_LOAD` (`FRA_scripted_effects.txt:3659`), `COST_300_UBS_LOAD` (`FRA_scripted_effects.txt:3680`), `COST_200_UBS_LOAD` (`FRA_scripted_effects.txt:3701`), `COST_150_UBS_LOAD` (`FRA_scripted_effects.txt:3722`), `COST_100_UBS_LOAD` (`FRA_scripted_effects.txt:3743`), `COST_50_UBS_LOAD` (`FRA_scripted_effects.txt:3764`), `COST_20_UBS_LOAD` (`FRA_scripted_effects.txt:3785`), `Build_or_add_to_third_international_westline` (`FRA_scripted_effects.txt:4032`), `WSDO_effect` (`FRA_scripted_effects.txt:4476`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_french_tag` | Trigger | `FRA_scripted_triggers.txt:1-20` | country | 41 | 幻想乡 |
| `is_Gensokyo_tag` | Trigger | `FRA_scripted_triggers.txt:22-40` | country | 15 | 幻想乡 |
| `FRA_state_right_power_up_button_click_enabled_triggers` | Trigger | `FRA_scripted_triggers.txt:42-452` | state / 入参:FRA_election_state_name_elected,FRA_election_state_power_01_var,FRA_election_state_power_02_var | 0 | 条件判定 |
| `FRA_state_left_power_up_button_click_enabled_triggers` | Trigger | `FRA_scripted_triggers.txt:454-864` | state / 入参:FRA_election_state_name_elected,FRA_election_state_power_01_var,FRA_election_state_power_02_var | 0 | 条件判定 |
| `FRA_Social_Democratic_elections_foucs_tree` | Trigger | `FRA_scripted_triggers.txt:867-883` | country | 14 | 社民选举国策 |
| `FRA_has_level_one_tag` | Trigger | `FRA_scripted_triggers.txt:886-888` | country | 0 | 一级tag |
| `FRA_has_level_two_tag` | Trigger | `FRA_scripted_triggers.txt:890-895` | country | 0 | 二级tag |
| `FRA_has_level_three_tag` | Trigger | `FRA_scripted_triggers.txt:897-901` | country | 2 | 三级tag |
| `FRA_has_level_higher_one_tag` | Trigger | `FRA_scripted_triggers.txt:903-908` | country | 13 | 高级tag |
| `FRA_remove_all_ideas` | Effect | `FRA_scripted_effects.txt:1-27` | country | 48 | 批量清除相关民族精神 |
| `FRA_remove_all_WOHS_ideas` | Effect | `FRA_scripted_effects.txt:39-90` | country | 2 | 批量清除相关民族精神 |
| `FRA_Calculate_local_ideology` | Effect | `FRA_scripted_effects.txt:93-242` | state / 入参:Local_Influence_of_GFN,Local_Influence_of_IDU,Local_Influence_of_LCR | 41 | 计算当地意识形态 |
| `FRA_election_state_check` | Effect | `FRA_scripted_effects.txt:245-254` | state / 入参:FRA_election_states_var | 1 | 计算地图颜色 |
| `FRA_ideology_calculation` | Effect | `FRA_scripted_effects.txt:257-544` | country / 入参:FRA_election_state_name_elected | 53 | 计算意识形态 |
| `FRA_Calculate_total_number_of_votes` | Effect | `FRA_scripted_effects.txt:547-723` | country / 入参:FRA_election_states_var,number_of_votes_of_IDU,number_of_votes_of_PFG | 3 | 计算总票数 |
| `FRA_Set_opening_party_situation` | Effect | `FRA_scripted_effects.txt:726-993` | country | 2 | 设置开局政党情况 |
| `FRA_Calculate_support_of_political_parties` | Effect | `FRA_scripted_effects.txt:996-1086` | country | 1 | 计算政党支持率 |
| `FRA_Approval_Rating_Start` | Effect | `FRA_scripted_effects.txt:1087-1156` | country / 数组:Ruling_coalition_array,THIS.Ruling_coalition_array | 1 | 计算百分比 |
| `FRA_change_to_hoi_pie_chart` | Effect | `FRA_scripted_effects.txt:1157-1304` | country | 60 | 脚本效果 |
| `FRA_Calculate_support_of_Ruling_Coalition_Vate` | Effect | `FRA_scripted_effects.txt:1306-1352` | country / 数组:Ruling_coalition_array | 4 | 计算执政联盟支持率 |
| `FRA_Approval_Rating` | Effect | `FRA_scripted_effects.txt:1355-1447` | country | 1 | 人口计算支持率 |
| `FRA_set_rule_party_name` | Effect | `FRA_scripted_effects.txt:1449-1664` | country / 入参:FRA_Ruling_Party_VAR / 数组:Ruling_coalition_array,THIS.Ruling_coalition_array | 37 | 路线预设 |
| `FRA_election_refresh` | Effect | `FRA_scripted_effects.txt:1667-1699` | country | 2 | 刷新 |
| `FRA_Competitive_events_state` | Effect | `FRA_scripted_effects.txt:1702-1735` | state / 入参:ROOT.FRA_be_as_party | 31 | 竞举活动 |
| `FRA_Competitive_events_state_GUI` | Effect | `FRA_scripted_effects.txt:1736-1802` | state | 7 | 刷新自定义 GUI 界面状态/图标帧 |
| `FRA_Competitive_events_gui` | Effect | `FRA_scripted_effects.txt:1803-1903` | country / 入参:FRA_election_state_name_elected | 1 | 刷新自定义 GUI 界面状态/图标帧 |
| `FRA_PSG_Support_rose_Moderately` | Effect | `FRA_scripted_effects.txt:1907-1911` | country | 1 | 支持率上升 |
| `FRA_PSG_Support_rose_slightly` | Effect | `FRA_scripted_effects.txt:1913-1917` | country | 1 | P幻想乡社会民主党§!支持率§G小幅度上升§! |
| `FRA_PSG_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1919-1923` | country | 1 | P幻想乡社会民主党§!支持率§G极小幅度上升§! |
| `FRA_PCG_Support_rose_slightly` | Effect | `FRA_scripted_effects.txt:1925-1929` | country | 2 | §t幻想乡共产党§!支持率§G小幅度上升§! |
| `FRA_LCR_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1931-1935` | country | 1 | §N革命共产主义同盟§!支持率§G极小幅度上升§! |
| `FRA_MNR_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1937-1941` | country | 2 | §K全国共和运动§!支持率§G极小幅度上升§! |
| `FRA_PFG_Support_rose_Moderately` | Effect | `FRA_scripted_effects.txt:1943-1947` | country | 1 | §C幻想乡自由党§!支持率§G中幅度上升§! |
| `FRA_PFG_Support_rose_slightly` | Effect | `FRA_scripted_effects.txt:1949-1953` | country | 2 | §C幻想乡自由党§!支持率§G小幅度上升§! |
| `FRA_PFG_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1955-1959` | country | 1 | §C幻想乡自由党§!支持率§G极小幅度上升§! |
| `FRA_IDU_Support_rose_Moderately` | Effect | `FRA_scripted_effects.txt:1961-1965` | country | 1 | §Y独立民主联盟§!支持率§G中幅度上升§! |
| `FRA_IDU_Support_rose_slightly` | Effect | `FRA_scripted_effects.txt:1967-1971` | country | 2 | §Y独立民主联盟§!支持率§G小幅度上升§! |
| `FRA_IDU_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1973-1977` | country | 1 | §Y独立民主联盟§!支持率§G极小幅度上升§! |
| `FRA_GFN_Support_rose_Moderately` | Effect | `FRA_scripted_effects.txt:1979-1983` | country | 1 | §F国民阵线§!支持率§G中幅度上升§! |
| `FRA_GFN_Support_rose_slightly` | Effect | `FRA_scripted_effects.txt:1985-1989` | country | 2 | §F国民阵线§!支持率§G小幅度上升§! |
| `FRA_GFN_Support_rose_very_slightly` | Effect | `FRA_scripted_effects.txt:1991-1995` | country | 1 | §F国民阵线§!支持率§G极小幅度上升§! |
| `FRA_The_election_results_in` | Effect | `FRA_scripted_effects.txt:1998-2142` | country / 入参:ROOT.FRA_ruling_party_support,ROOT.party_expected_to_win_election | 1 | 选举结果出炉 |
| `FRA_Soldiers_mutinied` | Effect | `FRA_scripted_effects.txt:2145-2243` | country / 入参:THIS.FRA_election_states_var | 1 | 士兵哗变 |
| `FRA_Calculate_Great_Depression_debuff` | Effect | `FRA_scripted_effects.txt:2246-2292` | country | 54 | 计算大萧条 |
| `FRA_Load_National_Assembly` | Effect | `FRA_scripted_effects.txt:2295-3452` | country / 数组:FRA_National_Assembly_Array_x,FRA_National_Assembly_Array_y | 2 | 载入国民议会 |
| `FRA_Initialization_of_seats_in_National_Assembly` | Effect | `FRA_scripted_effects.txt:3455-3550` | country | 12 | 国民议会席位初始化 |
| `FRA_Counting_of_seats_in_National_Assembly` | Effect | `FRA_scripted_effects.txt:3552-3615` | country / 数组:FRA_National_Assembly_Array | 3 | 国民议会席位计算 |
| `FRA_Bills_of_National_Assembly_calculate` | Effect | `FRA_scripted_effects.txt:3808-3816` | country | 19 | 国民议会议案计算 |
| `FRA_Calculate_government_approval_rating` | Effect | `FRA_scripted_effects.txt:3819-3904` | country | 22 | 计算政府支持率 |
| `FRA_Calculate_support_of_Popular_Front` | Effect | `FRA_scripted_effects.txt:3907-3945` | country | 10 | 计算人民阵线支持率 |
| `FRA_initialize_govern_of_Kasen` | Effect | `FRA_scripted_effects.txt:3948-3967` | country | 1 | 初始化华扇之治 |
| `FRA_Restore_default_status_of_National_Assembly` | Effect | `FRA_scripted_effects.txt:3970-3987` | country | 4 | 恢复国民议会默认状态 |
| `FRA_Remove_All_SD_Ideas` | Effect | `FRA_scripted_effects.txt:3990-4029` | country | 1 | 移除社民民族精神 |
| `FRA_remove_all_oligarchy_state_modifier` | Effect | `FRA_scripted_effects.txt:4061-4084` | state | 5 | 脚本效果 |
| `FRA_compute_oligarchy_num` | Effect | `FRA_scripted_effects.txt:4085-4155` | country | 6 | 脚本效果 |
| `FRA_compute_france_state_num` | Effect | `FRA_scripted_effects.txt:4158-4174` | country | 0 | 计算幻想乡领土数量 |
| `FRA_end_window_effect` | Effect | `FRA_scripted_effects.txt:4176-4258` | country | 15 | 幻想乡结局-触发 |
| `FRA_civil_war_will_begin` | Effect | `FRA_scripted_effects.txt:4261-4463` | country / 入参:FRA_Ruling_Party_VAR | 0 | 内战 |
| `FRA_Degree_of_unity_scripted_effects` | Effect | `FRA_scripted_effects.txt:4465-4473` | country | 2 | 计算支持率给与的精神 |
| `FRA_Extract_WOHS` | Effect | `FRA_scripted_effects.txt:4489-4525` | country | 14 | 抽幻存神签 |
| `FRA_EPR_effect` | Effect | `FRA_scripted_effects.txt:4528-4546` | country | 4 | 不死鸟之焰 |
| `FRA_Laboratory_synthesis_effect` | Effect | `FRA_scripted_effects.txt:4549-4857` | country / 入参:FRA_Laboratory_synthesis_material_var_01,FRA_Laboratory_synthesis_material_var_02 | 1 | 合成 |
| `FRA_CU_upgrade_member_idea` | Effect | `FRA_scripted_effects.txt:4860-4895` | country | 24 | 幻想乡关税同盟：成员民族精神升级与清理 |
| `FRA_CU_promote_union_member_idea` | Effect | `FRA_scripted_effects.txt:4897-4932` | country | 3 | 脚本效果 |
| `FRA_CU_clear_member_idea` | Effect | `FRA_scripted_effects.txt:4934-4944` | country | 4 | 脚本效果 |

## FRG（齐亚德联邦）

- **统计**：Triggers 0 条 / Effects 4 条 / 合计 4 条；**来源文件**：`FRG_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `FRG_chongjianzhengzhi` | Effect | `FRG_scripted_effects.txt:1-46` | country | 5 | 脚本效果 |
| `FRG_chongjianjingji` | Effect | `FRG_scripted_effects.txt:47-83` | country | 4 | 脚本效果 |
| `FRG_unit_NA_super_event` | Effect | `FRG_scripted_effects.txt:84-117` | country | 1 | 触发国家专属超事件 |
| `FRG_unit_NA_effect` | Effect | `FRG_scripted_effects.txt:119-205` | country | 1 | 脚本效果 |

## GER（德意志帝国）

- **统计**：Triggers 27 条 / Effects 38 条 / 合计 65 条；**来源文件**：`GER_scripted_effects.txt`, `GER_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`GEU_Rose_International_modifier_effect` (`GER_scripted_effects.txt:1804`), `Vienna_Convention_effect` (`GER_scripted_effects.txt:1814`), `Customs_Union_effect` (`GER_scripted_effects.txt:1827`), `Rose_International_effect` (`GER_scripted_effects.txt:1840`), `European_Community_leader_modifier_effect` (`GER_scripted_effects.txt:1856`), `European_Community_effect` (`GER_scripted_effects.txt:1866`), `join_European_Community_economy_faction` (`GER_scripted_effects.txt:1882`), `found_European_Community_economy_faction` (`GER_scripted_effects.txt:1937`), `upgrade_European_Community_economy_faction` (`GER_scripted_effects.txt:1950`), `sync_European_Community_faction_members` (`GER_scripted_effects.txt:1969`), `bathe_in_hellfire_nuclear` (`GER_scripted_effects.txt:1989`), `bathe_in_hellfire_thermonuclear` (`GER_scripted_effects.txt:2021`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_germany_tag` | Trigger | `GER_scripted_triggers.txt:16-35` | country | 113 | 条件判定 |
| `is_DVL_Governorate` | Trigger | `GER_scripted_triggers.txt:37-70` | country | 10 | 条件判定 |
| `GER_is_full_germany_state` | Trigger | `GER_scripted_triggers.txt:73-75` | state | 0 | 德国（去重说明：is_germany / is_north_germany / is_rhineland / is_core_austria 统一保留在 _region_scripted_triggers.txt；is_ |
| `is_Prussia` | Trigger | `GER_scripted_triggers.txt:77-85` | state | 13 | 条件判定 |
| `is_east_Prussia` | Trigger | `GER_scripted_triggers.txt:87-93` | state | 5 | 条件判定 |
| `is_west_Prussia` | Trigger | `GER_scripted_triggers.txt:95-100` | state | 5 | 条件判定 |
| `is_controlled_by_Independent_Germany_country` | Trigger | `GER_scripted_triggers.txt:103-108` | state | 48 | state scope |
| `is_controlled_by_POL` | Trigger | `GER_scripted_triggers.txt:109-119` | state | 5 | 条件判定 |
| `is_controlled_by_DEN` | Trigger | `GER_scripted_triggers.txt:120-130` | state | 1 | 条件判定 |
| `is_controlled_by_FRA` | Trigger | `GER_scripted_triggers.txt:131-141` | state | 2 | 条件判定 |
| `AUS_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:144-153` | global/country | 0 | global scope |
| `BYA_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:155-163` | country | 0 | 条件判定 |
| `EPRU_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:165-171` | country | 0 | 条件判定 |
| `EPRU_Occupied_by_POL` | Trigger | `GER_scripted_triggers.txt:173-177` | country | 0 | 条件判定 |
| `KIL_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:179-183` | country | 0 | 条件判定 |
| `NGER_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:185-203` | country | 0 | 条件判定 |
| `NSCH_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:205-209` | country | 0 | 条件判定 |
| `NSCH_Occupied_by_DEN` | Trigger | `GER_scripted_triggers.txt:211-213` | country | 0 | 条件判定 |
| `RHI_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:215-220` | country | 0 | 条件判定 |
| `RHI_Occupied_by_FRA` | Trigger | `GER_scripted_triggers.txt:222-225` | country | 0 | 条件判定 |
| `WPRU_Occupied_by_foreign_countries` | Trigger | `GER_scripted_triggers.txt:227-232` | country | 0 | 条件判定 |
| `WPRU_Occupied_by_POL` | Trigger | `GER_scripted_triggers.txt:234-237` | country | 0 | 条件判定 |
| `GER_lisha_dead_game_rule` | Trigger | `GER_scripted_triggers.txt:240-287` | country | 1 | 莉莎死了 |
| `GER_nazi_game_rule` | Trigger | `GER_scripted_triggers.txt:290-313` | country | 2 | 纳粹路线 |
| `GER_democratic_game_rule` | Trigger | `GER_scripted_triggers.txt:316-331` | country | 3 | 民主路线 |
| `GER_communism_game_rule` | Trigger | `GER_scripted_triggers.txt:334-349` | country | 2 | 共产路线 |
| `GER_naval_interest_trigger` | Trigger | `GER_scripted_triggers.txt:352-366` | country | 0 | 一些不加会报错的原版内容 |
| `GER_Unlock_a_propaganda_slot` | Effect | `GER_scripted_effects.txt:67-84` | country / 入参:AUS_pub_slot_B | 2 | 宣传海报槽位管理 |
| `GER_BACK` | Effect | `GER_scripted_effects.txt:86-283` | country | 2 | 脚本效果 |
| `GER_Improve_political_situation` | Effect | `GER_scripted_effects.txt:285-320` | country | 24 | 脚本效果 |
| `sheri_faction` | Effect | `GER_scripted_effects.txt:443-524` | country | 0 | 射日同盟 |
| `GER_get_a_governor_to_PREV` | Effect | `GER_scripted_effects.txt:526-983` | country | 12 | 脚本效果 |
| `GER_Compute_European_Union` | Effect | `GER_scripted_effects.txt:986-1041` | country / 入参:GER_European_Union_attitude_VAR / 数组:global.GER_European_Union_members_array | 12 | 刷新欧盟 |
| `GER_compute_germany_state_num` | Effect | `GER_scripted_effects.txt:1044-1060` | country | 2 | 计算德意志领土数量 |
| `GER_compute_germany_state_ascription` | Effect | `GER_scripted_effects.txt:1063-1660` | state | 2 | 计算德意志领土归属 |
| `GER_improve_economics` | Effect | `GER_scripted_effects.txt:1706-1756` | country | 0 | 德意志  纳粹  经济 |
| `GER_Count_Warzeal` | Effect | `GER_scripted_effects.txt:1759-1771` | country | 3 | 计算战争热情 |
| `GER_remove_all_ideas` | Effect | `GER_scripted_effects.txt:1774-1801` | country | 30 | 移除所有副领袖 |
| `build_European_Union_effect` | Effect | `GER_scripted_effects.txt:2055-2199` | country / 数组:adorable_heart_prompt_alert_operations,global.GER_European_Union_members_array | 3 | 成立欧盟 |
| `GER_add_or_modify_wunderwaffen` | Effect | `GER_scripted_effects.txt:2200-2213` | country | 9 | 脚本效果 |
| `GER_amerika_bomber_focke_wulf_completion_MIO_effects` | Effect | `GER_scripted_effects.txt:2215-2218` | country | 2 | SCOPE IS MIO |
| `GER_amerika_bomber_focke_wulf_completion_SP_effects` | Effect | `GER_scripted_effects.txt:2220-2231` | country | 2 | SCOPE IS GER |
| `GER_amerika_bomber_heinkel_completion_MIO_effects` | Effect | `GER_scripted_effects.txt:2234-2237` | country | 1 | AMERIKABOMBER - Heinkel |
| `GER_amerika_bomber_heinkel_completion_SP_effects` | Effect | `GER_scripted_effects.txt:2239-2249` | country | 1 | SCOPE IS GER |
| `GER_amerika_bomber_junkers_completion_MIO_effects` | Effect | `GER_scripted_effects.txt:2252-2255` | country | 1 | AMERIKABOMBER - Junkers |
| `GER_amerika_bomber_junkers_completion_SP_effects` | Effect | `GER_scripted_effects.txt:2257-2268` | country | 1 | SCOPE IS GER |
| `GER_amerika_bomber_messerschmitt_completion_MIO_effects` | Effect | `GER_scripted_effects.txt:2271-2274` | country | 1 | AMERIKABOMBER - Messerschmitt |
| `GER_amerika_bomber_messerschmitt_completion_SP_effects` | Effect | `GER_scripted_effects.txt:2276-2288` | country | 1 | SCOPE IS GER |
| `GER_army_modifier_tt` | Effect | `GER_scripted_effects.txt:2290-2299` | country | 39 | 脚本效果 |
| `GER_utena_init_system` | Effect | `GER_scripted_effects.txt:2302-2320` | country / 入参:GER_b_s_progress | 1 | 柊舞缇娜 · 漆黑魔星与观察笔记系统 |
| `GER_utena_init_note_arrays` | Effect | `GER_scripted_effects.txt:2322-2329` | country / 入参:Hiiragi_Utena_note_page_array / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 11 | 脚本效果 |
| `GER_utena_add_black_sun_progress` | Effect | `GER_scripted_effects.txt:2331-2337` | country | 20 | 脚本效果 |
| `GER_utena_refresh_star_tier` | Effect | `GER_scripted_effects.txt:2339-2426` | country / 入参:GER_b_s_progress | 3 | 脚本效果 |
| `GER_utena_check_note_milestones` | Effect | `GER_scripted_effects.txt:2428-2462` | country / 入参:Hiiragi_Utena_note_page_num | 11 | 脚本效果 |
| `GER_utena_unlock_note_1` | Effect | `GER_scripted_effects.txt:2464-2586` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_2` | Effect | `GER_scripted_effects.txt:2588-2663` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_3` | Effect | `GER_scripted_effects.txt:2665-2727` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_4` | Effect | `GER_scripted_effects.txt:2729-2851` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_5` | Effect | `GER_scripted_effects.txt:2853-2945` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_6` | Effect | `GER_scripted_effects.txt:2947-3009` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_7` | Effect | `GER_scripted_effects.txt:3011-3118` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_8` | Effect | `GER_scripted_effects.txt:3120-3152` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_9` | Effect | `GER_scripted_effects.txt:3154-3246` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_unlock_note_10` | Effect | `GER_scripted_effects.txt:3248-3356` | country / 数组:Hiiragi_Utena_note_new,Hiiragi_Utena_note_page_array | 1 | 脚本效果 |
| `GER_utena_toggle_note` | Effect | `GER_scripted_effects.txt:3358-3372` | country / 入参:Hiiragi_Utena_note_frame | 2 | 脚本效果 |

## GEU（德意志国）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`GER_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `GER_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `GEU_Improve_political_situation` | Effect | `GER_scripted_effects.txt:359-403` | country | 15 | [跨文件宿主: GER_scripted_effects.txt] 脚本效果 |
| `clr_all_GEU_Deputy_Leader` | Effect | `GER_scripted_effects.txt:1662-1673` | country | 12 | [跨文件宿主: GER_scripted_effects.txt] 脚本效果 |

## GRE（黎那汐塔）

- **统计**：Triggers 10 条 / Effects 12 条 / 合计 22 条；**来源文件**：`GRE_scripted_effects.txt`, `GRE_scripted_triggers.txt`, `Middle_East_scripted_triggers.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `GRE_loyal_west_turkey` | Trigger | `GRE_scripted_triggers.txt:1-47` | country | 0 | 条件判定 |
| `is_Thrace_area` | Trigger | `GRE_scripted_triggers.txt:49-54` | state | 3 | 条件判定 |
| `is_Edirne_area` | Trigger | `GRE_scripted_triggers.txt:56-61` | state | 4 | 条件判定 |
| `is_little_GRE_area` | Trigger | `GRE_scripted_triggers.txt:63-76` | state | 2 | 条件判定 |
| `GRE_state_has_dark_tide_impact` | Trigger | `GRE_scripted_triggers.txt:78-90` | country | 11 | 条件判定 |
| `GRE_monarchists_hostile_or_immaterial` | Trigger | `Middle_East_scripted_triggers.txt:167-176` | country / 入参:GRE_monarchist_loyalty | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `GRE_monarchists_indifferent_or_friendly_or_loyal` | Trigger | `Middle_East_scripted_triggers.txt:178-187` | country / 入参:GRE_monarchist_loyalty | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `GRE_republicans_indifferent_or_friendly_or_loyal` | Trigger | `Middle_East_scripted_triggers.txt:189-198` | country / 入参:GRE_republican_loyalty | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `GRE_communists_indifferent_or_friendly_or_loyal` | Trigger | `Middle_East_scripted_triggers.txt:200-209` | country / 入参:GRE_communist_loyalty | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `GRE_fascists_indifferent_or_friendly_or_loyal` | Trigger | `Middle_East_scripted_triggers.txt:211-220` | country / 入参:GRE_fascist_loyalty | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `GRE_enable_new_tarot` | Effect | `GRE_scripted_effects.txt:1-17` | country / 入参:GRE_Iuno_Tarot_pie_chart_array / 数组:GRE_Iuno_Tarot_pie_chart_array | 12 | 脚本效果 |
| `GRE_TDT_refresh_map` | Effect | `GRE_scripted_effects.txt:19-38` | country / 入参:GRE_TDT_map_gui_refresh_var / 数组:GRE_TDT_map_state_array | 6 | 脚本效果 |
| `GRE_TDT_state_id_from_map_to_decision` | Effect | `GRE_scripted_effects.txt:40-56` | state / 入参:si | 1 | 脚本效果 |
| `GRE_TDT_calc_state_dark_tide_impact` | Effect | `GRE_scripted_effects.txt:58-88` | country | 7 | 脚本效果 |
| `GRE_dark_tide_deepin` | Effect | `GRE_scripted_effects.txt:90-122` | country | 4 | 脚本效果 |
| `GRE_end_the_third_dark_tide` | Effect | `GRE_scripted_effects.txt:124-171` | country | 1 | 脚本效果 |
| `GRE_Augusta_route` | Effect | `GRE_scripted_effects.txt:173-208` | country | 1 | 脚本效果 |
| `GRE_Iuno_route` | Effect | `GRE_scripted_effects.txt:210-240` | country | 1 | 脚本效果 |
| `GRE_Phoebe_route` | Effect | `GRE_scripted_effects.txt:242-273` | country | 1 | 脚本效果 |
| `GRE_Carlotta_Montelli_route` | Effect | `GRE_scripted_effects.txt:275-305` | country | 1 | 脚本效果 |
| `GRE_Lupa_route` | Effect | `GRE_scripted_effects.txt:307-349` | country | 1 | 脚本效果 |
| `GRE_init_NDF` | Effect | `GRE_scripted_effects.txt:351-361` | country | 1 | 脚本效果 |

## GXC（桂系军阀）

- **统计**：Triggers 0 条 / Effects 68 条 / 合计 68 条；**来源文件**：`GXC_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `GXC_remove_all_deputy_ideas` | Effect | `GXC_scripted_effects.txt:2-6` | country | 9 | 清除所有副领袖隐藏精神（复用 ROC_remove_all_ideas，同步清除汪兆铭与三位 GXC 副领袖精神及 deputy_country_leader_var） |
| `GXC_transfer_iron_army_defectors` | Effect | `GXC_scripted_effects.txt:9-61` | country | 2 | 铁军救国派倒戈归附：转移张发葵、唐生芷至 ROOT，晋升陆军元帅并强化属性与将领特质 |
| `GXC_purge_iron_army_characters` | Effect | `GXC_scripted_effects.txt:64-95` | country / 入参:deputy_country_leader_var | 2 | 清算铁军救国派与清流骨干（曾仲茗、顾梦予、黄琪湘、张发葵、唐生芷） |
| `GXC_purge_mansion_clique_characters` | Effect | `GXC_scripted_effects.txt:98-115` | country | 1 | 清算七十六号与亲樱通敌骨干（李诗群、林柏笙、任媛道、叶芃；保全陈璧珺与陈瑶珠送往庐山静养） |
| `GXC_kill_wang_clique_characters` | Effect | `GXC_scripted_effects.txt:118-195` | country / 入参:deputy_country_leader_var | 0 | 帝国（CHI）释放两广藩属时处决广西境内的全部 11 名汪派人物（仅作用于当前作用域内已有角色，不波及仍在 ROC 的角色，且不触动陆裕光与斗罗人物） |
| `GXC_init_roc_military_modifiers` | Effect | `GXC_scripted_effects.txt:198-219` | country | 1 | 接入 ROC 共享军事树动态修正（移除旧军阀腐败精神，挂载国民革命军动态修正） |
| `GXC_promote_wang_neutrality` | Effect | `GXC_scripted_effects.txt:222-252` | country / 入参:deputy_country_leader_var | 3 | 汪兆铭正式出任中立（三民主义）国家领袖 |
| `GXC_promote_wang_fascism` | Effect | `GXC_scripted_effects.txt:255-301` | country / 入参:deputy_country_leader_var | 1 | 汪兆铭切换军国主义（法西斯）国家领袖并更换领袖特质为共荣大总统 |
| `GXC_init_vassal_tribute` | Effect | `GXC_scripted_effects.txt:304-319` | country | 1 | 初始化分支 A 东亚附庸条约与宗主统制动态修正 |
| `GXC_upgrade_vassal_tribute_conference` | Effect | `GXC_scripted_effects.txt:322-327` | country | 1 | 大东亚会议后缓解宗主吸血惩罚并提高工业产出 |
| `GXC_clear_vassal_tribute` | Effect | `GXC_scripted_effects.txt:330-337` | country | 3 | 解除东亚附庸条约与宗主统制动态修正 |
| `GXC_spawn_fourth_army_divisions` | Effect | `GXC_scripted_effects.txt:340-397` | country | 1 | 重举第四军老旗：创建第四军铁军师编制并在南宁（594）刷出 3 支精锐步炮师（仅玩家 GXC 刷出，防止 AI 广西额外刷兵打爆 AI ROC） |
| `GXC_sakura_infiltration_add_5` | Effect | `GXC_scripted_effects.txt:400-414` | country | 4 | 樱花国渗透率变动共享效果（范围 0~100，步长均为 5%） |
| `GXC_sakura_infiltration_add_10` | Effect | `GXC_scripted_effects.txt:416-430` | country | 9 | 脚本效果 |
| `GXC_sakura_infiltration_add_15` | Effect | `GXC_scripted_effects.txt:432-446` | country | 3 | 脚本效果 |
| `GXC_sakura_infiltration_sub_5` | Effect | `GXC_scripted_effects.txt:448-462` | country | 2 | 脚本效果 |
| `GXC_sakura_infiltration_sub_10` | Effect | `GXC_scripted_effects.txt:464-478` | country | 2 | 脚本效果 |
| `GXC_sakura_infiltration_clear` | Effect | `GXC_scripted_effects.txt:480-489` | country | 2 | 脚本效果 |
| `GXC_sync_jap_infiltration_buff` | Effect | `GXC_scripted_effects.txt:492-579` | country / 入参:GXC_sakura_infiltration_var | 11 | 同步刷新 JAP 华南渗透红利（在 GXC 作用域调用，5 档严格 5% 倍数） |
| `GXC_reduce_crushed_country` | Effect | `GXC_scripted_effects.txt:582-611` | country | 9 | 逐步削弱并消除统一中国后的战争创伤（ROC_crushed_country_1 -> 2 -> 3 -> 4 -> 移除） |
| `GXC_warlords_rebel_against_vassalage` | Effect | `GXC_scripted_effects.txt:614-684` | country / 目标:GXC_rebel_cuf_leader | 3 | GXC 归附樱花国（奴隶线）时，麾下所有中国附庸军阀立刻独立并成立「中华统一战线」向 GXC 宣战 |
| `GXC_apply_jap_economic_backlash` | Effect | `GXC_scripted_effects.txt:687-760` | country / 入参:GXC_peak_infiltration_before_rupture | 2 | 曲线救国线或 C2 大陆下克上线对樱宣战时，按反目前渗透率（经济依赖度）对 JAP 施加限时阶梯式供应链断链反噬 debuff |
| `GXC_init_JAP_vassal_tribute_modifier` | Effect | `GXC_scripted_effects.txt:767-788` | country | 2 | 脚本效果 |
| `GXC_step_JAP_vassal_tribute_modifier` | Effect | `GXC_scripted_effects.txt:790-798` | country | 41 | 脚本效果 |
| `GXC_notify_JAP_vassal_sync_alert` | Effect | `GXC_scripted_effects.txt:800-807` | country | 41 | 脚本效果 |
| `GXC_A_sync_jap_01` | Effect | `GXC_scripted_effects.txt:810-839` | country | 1 | 01: GXC_A_slaves_of_samurai — 政治点数修正 +5%、稳定度 +5% |
| `GXC_A_sync_jap_02` | Effect | `GXC_scripted_effects.txt:842-871` | country | 1 | 02: GXC_A_purge_iron_army — 抵抗目标 -5%、陆军经验 +15 |
| `GXC_A_sync_jap_03` | Effect | `GXC_scripted_effects.txt:874-902` | country | 1 | 03: GXC_A_no76_nationwide — 情报网增长 +10% |
| `GXC_A_sync_jap_04` | Effect | `GXC_scripted_effects.txt:905-934` | country | 1 | 04: GXC_A_rural_pacification — 顺从度增长 +5%、驻军需求 -5% |
| `GXC_A_sync_jap_05` | Effect | `GXC_scripted_effects.txt:937-966` | country | 1 | 05: GXC_A_mansion_clique_rule — 政治点数修正 +5%、生活消费品系数 -5% |
| `GXC_A_sync_jap_06` | Effect | `GXC_scripted_effects.txt:969-998` | country | 1 | 06: GXC_A_new_citizens_movement — 战争支持度 +5%、稳定度 +5% |
| `GXC_A_sync_jap_07` | Effect | `GXC_scripted_effects.txt:1001-1030` | country | 1 | 07: GXC_A_peace_national_army — 适役人口修正 +5%、人力 +20000 |
| `GXC_A_sync_jap_08` | Effect | `GXC_scripted_effects.txt:1033-1062` | country | 1 | 08: GXC_A_samurai_advisory_corps — 陆军经验获取 +5%、陆军经验 +25 |
| `GXC_A_sync_jap_09` | Effect | `GXC_scripted_effects.txt:1065-1093` | country | 1 | 09: GXC_A_central_china_dev_corp — 建造速度 +5% |
| `GXC_A_sync_jap_10` | Effect | `GXC_scripted_effects.txt:1096-1124` | country | 1 | 10: GXC_A_north_china_dev_corp — 战略资源获取率 +5% |
| `GXC_A_sync_jap_11` | Effect | `GXC_scripted_effects.txt:1127-1155` | country | 1 | 11: GXC_A_controlled_war_economy — 工厂产出 +5% |
| `GXC_A_sync_jap_12` | Effect | `GXC_scripted_effects.txt:1158-1187` | country | 1 | 12: GXC_A_sakura_machine_tools — 生产效率上限 +5%、生产效率增长 +5% |
| `GXC_A_sync_jap_13` | Effect | `GXC_scripted_effects.txt:1190-1219` | country | 1 | 13: GXC_A_forced_labor_corridors — 补给消耗 -5%、基础设施建造速度 +5% |
| `GXC_A_sync_jap_14` | Effect | `GXC_scripted_effects.txt:1222-1251` | country | 1 | 14: GXC_A_central_reserve_bank — 生活消费品系数 -5%、政治点数 +75 |
| `GXC_A_sync_jap_15` | Effect | `GXC_scripted_effects.txt:1254-1283` | country | 1 | 15: GXC_A_industrial_conglomerates — 工厂产出 +5%、船坞产出 +5% |
| `GXC_A_sync_jap_16` | Effect | `GXC_scripted_effects.txt:1286-1314` | country | 1 | 16: GXC_A_grain_requisition — 损耗 -5% |
| `GXC_A_sync_jap_17` | Effect | `GXC_scripted_effects.txt:1317-1345` | country | 1 | 17: GXC_A_co_prosperity_arsenals — 军用工厂建造速度 +5% |
| `GXC_A_sync_jap_18` | Effect | `GXC_scripted_effects.txt:1348-1377` | country | 1 | 18: GXC_A_auxiliary_laser_samurai — 特种部队上限 +5%、陆军经验 +20 |
| `GXC_A_sync_jap_19` | Effect | `GXC_scripted_effects.txt:1380-1409` | country | 1 | 19: GXC_A_joint_east_asia_command — 计划速度 +5%、指挥点数增长 +10% |
| `GXC_A_sync_jap_20` | Effect | `GXC_scripted_effects.txt:1412-1441` | country | 1 | 20: GXC_A_strike_ryukyu_and_hk — 登陆准备时间 -5%、海军经验 +20 |
| `GXC_A_sync_jap_21` | Effect | `GXC_scripted_effects.txt:1444-1476` | country | 1 | 21: GXC_A_assist_seizing_shanghai — 船坞产出 +5%、运输船 +100 |
| `GXC_A_sync_jap_22` | Effect | `GXC_scripted_effects.txt:1479-1507` | country | 1 | 22: GXC_A_northern_anti_comintern — 严寒损耗 -5% |
| `GXC_A_sync_jap_23` | Effect | `GXC_scripted_effects.txt:1510-1538` | country | 1 | 23: GXC_A_strike_grail_india — 战略资源获取率 +5% |
| `GXC_A_sync_jap_24` | Effect | `GXC_scripted_effects.txt:1541-1570` | country | 1 | 24: GXC_A_war_against_oceania_ngd — 舰载机出击效率 +5%、海军经验 +25 |
| `GXC_A_sync_jap_25` | Effect | `GXC_scripted_effects.txt:1573-1602` | country | 1 | 25: GXC_A_deal_with_sorcerer_kingdom — 科研速度 +5%、政治点数 +50 |
| `GXC_A_sync_jap_26` | Effect | `GXC_scripted_effects.txt:1605-1634` | country | 1 | 26: GXC_A_greater_east_asia_conference — 战争支持度 +5%、政治点数修正 +5% |
| `GXC_A_sync_jap_27` | Effect | `GXC_scripted_effects.txt:1637-1666` | country | 1 | 27: GXC_A_total_mobilization_1944 — 工厂产出 +5%、动员速度 +10% |
| `GXC_A_sync_jap_28` | Effect | `GXC_scripted_effects.txt:1669-1697` | country | 1 | 28: GXC_A_chen_gongbo_regency — 政治点数 +50 |
| `GXC_C_init_directorate_modifier` | Effect | `GXC_scripted_effects.txt:1704-1715` | country | 1 | 初始化樱花督军府动态修正 |
| `GXC_C_execute_yuikawa_coup` | Effect | `GXC_scripted_effects.txt:1718-1824` | country | 1 | 执行结川悠娜军部政变：接管南京中枢、陈公珀任副领袖、展开 Branch C 国策树 |
| `GXC_C_sync_jap_01` | Effect | `GXC_scripted_effects.txt:1831-1860` | country | 1 | C01: GXC_C_midnight_ultimatum — 政治点数修正 +5%、稳定度 +5% |
| `GXC_C_sync_jap_02` | Effect | `GXC_scripted_effects.txt:1863-1893` | country | 1 | C02: GXC_C_kempeitai_takeover — 抵抗目标 -5%、顺从度增长 +5%、情报网增长 +5% |
| `GXC_C_sync_jap_03` | Effect | `GXC_scripted_effects.txt:1896-1925` | country | 1 | C03: GXC_C_appoint_chen_gongbo — 政治点数修正 +5%、建造速度 +5% |
| `GXC_C_sync_jap_04` | Effect | `GXC_scripted_effects.txt:1928-1958` | country | 1 | C04: GXC_C_sakura_chinese_corps — 可征募人口修正 +5%、陆军经验获取 +5%、陆军经验 +25 |
| `GXC_C_sync_jap_05` | Effect | `GXC_scripted_effects.txt:1961-1991` | country | 1 | C05: GXC_C_directorate_high_command — 计划速度 +5%、指挥点增长 +10%、补给消耗 -5% |
| `GXC_C_sync_jap_06` | Effect | `GXC_scripted_effects.txt:1994-2023` | country | 1 | C06: GXC_C_armored_instructor_brigade — 特种部队容量上限 +5%、损耗 -5% |
| `GXC_C_sync_jap_07` | Effect | `GXC_scripted_effects.txt:2026-2056` | country | 1 | C07: GXC_C_east_china_naval_base — 船坞产出 +5%、登陆准备时间 -5%、海军经验 +25 |
| `GXC_C_sync_jap_08` | Effect | `GXC_scripted_effects.txt:2059-2088` | country | 1 | C08: GXC_C_jiangnan_customs_control — 消费品工厂系数 -5%、工厂产出 +5% |
| `GXC_C_sync_jap_09` | Effect | `GXC_scripted_effects.txt:2091-2120` | country | 1 | C09: GXC_C_iron_artery_north_central — 战略资源获取 +10%、军用工厂建造速度 +5% |
| `GXC_C_sync_jap_10` | Effect | `GXC_scripted_effects.txt:2123-2153` | country | 1 | C10: GXC_C_reorganized_bureaucracy — 科研速度 +5%、生产效率上限 +5%、生产效率增长 +5% |
| `GXC_C_sync_jap_11` | Effect | `GXC_scripted_effects.txt:2156-2186` | country | 1 | C11: GXC_C_nanjing_sakura_parade — 战争支持度 +5%、动员速度 +10%、政治点数 +50 |
| `GXC_C_sync_jap_c1_a` | Effect | `GXC_scripted_effects.txt:2189-2220` | country | 1 | C12a: GXC_C1_greater_east_asia_depot — 供奉樱花国（工厂产出 +10%、消费品 -5%、战略资源 +10%、陆军经验 +35） |
| `GXC_C_sync_jap_c1_b` | Effect | `GXC_scripted_effects.txt:2223-2254` | country | 1 | C13a: GXC_C1_crown_jewel_of_empire — 终极供奉樱花国（工厂产出 +10%、船坞产出 +10%、稳定度 +5%、战争支持度 +5%） |

## HUN（宝石王国）

- **统计**：Triggers 2 条 / Effects 1 条 / 合计 3 条；**来源文件**：`HUN_scripted_effects.txt`, `HUN_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_available_fighter_HUN` | Trigger | `HUN_scripted_triggers.txt:2-44` | country | 9 | 从原版复制过来的喵 |
| `is_available_heavy_fighter_HUN` | Trigger | `HUN_scripted_triggers.txt:46-88` | country | 9 | 条件判定 |
| `HUN_Alleviate_Great_Depression` | Effect | `HUN_scripted_effects.txt:2-45` | country | 1 | 缓解大萧条 |

## ITA（意呆莉王国）

- **统计**：Triggers 5 条 / Effects 3 条 / 合计 8 条；**来源文件**：`ITA_scripted_effects.txt`, `ITA_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ITA_is_northern_designer` | Trigger | `ITA_scripted_triggers.txt:3-10` | country | 29 | Only meant to be used for tooltip purposes |
| `ITA_is_southern_designer` | Trigger | `ITA_scripted_triggers.txt:12-19` | country | 11 | Only meant to be used for tooltip purposes |
| `ITA_is_northern_designer_improved` | Trigger | `ITA_scripted_triggers.txt:21-28` | country | 16 | Only meant to be used for tooltip purposes |
| `ITA_is_southern_designer_improved` | Trigger | `ITA_scripted_triggers.txt:30-37` | country | 6 | Only meant to be used for tooltip purposes |
| `ITA_is_italian_tag_for_music` | Trigger | `ITA_scripted_triggers.txt:39-47` | country | 0 | 条件判定 |
| `ITA_add_super_heavy_tank` | Effect | `ITA_scripted_effects.txt:1-21` | country | 0 | CV40 |
| `ITA_add_small_plane` | Effect | `ITA_scripted_effects.txt:22-34` | country | 0 | 脚本效果 |
| `ITA_add_big_plane` | Effect | `ITA_scripted_effects.txt:35-53` | country | 0 | 脚本效果 |

## JAP（樱花幕府）

- **统计**：Triggers 0 条 / Effects 8 条 / 合计 8 条；**来源文件**：`ENG_scripted_effects.txt`, `JAP_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `ENG_scripted_effects.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`Greater_East_Asia_Coprosperity_Sphere_effect` (`JAP_scripted_effects.txt:337`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `JAP_bomb_surrender` | Effect | `ENG_scripted_effects.txt:3928-4186` | country / 目标:JAP_Chinese_occupied_areas | 2 | [跨文件宿主: ENG_scripted_effects.txt] 日本投降 |
| `JAP_interservice_rivalry_towards_army` | Effect | `JAP_scripted_effects.txt:1-84` | country | 15 | 脚本效果 |
| `JAP_interservice_rivalry_towards_navy` | Effect | `JAP_scripted_effects.txt:86-167` | country | 17 | 脚本效果 |
| `JAP_daxiaotaio_dengji` | Effect | `JAP_scripted_effects.txt:170-199` | country | 4 | 脚本效果 |
| `JAP_fading_sun` | Effect | `JAP_scripted_effects.txt:202-334` | country / 目标:JAP_peace_conference_tag | 1 | 落日 |
| `JAP_add_or_modify_rounouha_modifier` | Effect | `JAP_scripted_effects.txt:349-360` | country | 2 | 脚本效果 |
| `JAP_add_or_modify_early_industrialization` | Effect | `JAP_scripted_effects.txt:362-385` | country | 6 | 脚本效果 |
| `JAP_big_zaibatsu_faction_loss` | Effect | `JAP_scripted_effects.txt:387-452` | country / 入参:JAP_zaibatsu_faction_influence_level | 0 | Zaibatsu WON'T level down |

## JSZ（江浙军阀）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`JSZ_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `JSZ_national_update` | Effect | `JSZ_scripted_effects.txt:1-38` | country / 入参:JSZ_national_influence_var | 0 | 脚本效果 |
| `JSZ_remove_national_idea` | Effect | `JSZ_scripted_effects.txt:39-45` | country | 1 | 脚本效果 |

## KMK（红魔馆）

- **统计**：Triggers 1 条 / Effects 2 条 / 合计 3 条；**来源文件**：`KMK_scripted_effects.txt`, `KMK_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `KMK_propaganda_poster_slot_available` | Trigger | `KMK_scripted_triggers.txt:1-13` | country / 入参:KMK_pub_slot_A,KMK_pub_slot_B,KMK_pub_slot_C | 9 | 宣传海报槽位管理 |
| `KMK_set_pubilcity_slot` | Effect | `KMK_scripted_effects.txt:1-32` | country / 入参:KMK_pub_slot_A,KMK_pub_slot_B,KMK_pub_slot_C | 9 | 宣传海报槽位管理 |
| `KMK_clr_pubilcity_slot` | Effect | `KMK_scripted_effects.txt:34-65` | country / 入参:KMK_pub_slot_A,KMK_pub_slot_B,KMK_pub_slot_C | 9 | 宣传海报槽位管理 |

## KMS（帝国海军部）

- **统计**：Triggers 12 条 / Effects 30 条 / 合计 42 条；**来源文件**：`KMS_scripted_effects.txt`, `KMS_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `KMS_is_player_route_active` | Trigger | `KMS_scripted_triggers.txt:4-12` | country | 1 | 判定 KMS 是否处于玩家主导或已激活方案 1 路线状态（用于跨国兼容双轨分流） |
| `KMS_is_baltic_target_state` | Trigger | `KMS_scripted_triggers.txt:15-37` | state | 5 | 判定当前州是否为波罗的海德裔团结体系目标州（四圈全量 15 州 ID） |
| `KMS_is_ostland_charter_state` | Trigger | `KMS_scripted_triggers.txt:40-66` | state | 6 | 判定当前州是否为忠臣线「德土换东方领核心」全部 20 个东方领目标州 |
| `KMS_can_core_this_baltic_state` | Trigger | `KMS_scripted_triggers.txt:69-131` | state / 入参:KMS_baltic_german_ties,can_integrate_@KMS | 15 | 判定当前州（State 作用域）是否满足启用波海德裔 50% 顺从度整合的条件 |
| `KMS_has_baltic_ring_1_cored` | Trigger | `KMS_scripted_triggers.txt:134-137` | country | 1 | 各圈层全核心化触发器 |
| `KMS_has_baltic_ring_2_cored` | Trigger | `KMS_scripted_triggers.txt:139-143` | country | 1 | 核心领土添加/清理判定 |
| `KMS_has_baltic_ring_3_coastal_cored` | Trigger | `KMS_scripted_triggers.txt:145-150` | country | 1 | 核心领土添加/清理判定 |
| `KMS_has_baltic_ring_3_inland_cored` | Trigger | `KMS_scripted_triggers.txt:152-157` | country | 1 | 核心领土添加/清理判定 |
| `KMS_has_baltic_ring_4_cored` | Trigger | `KMS_scripted_triggers.txt:159-162` | country | 1 | 核心领土添加/清理判定 |
| `KMS_has_valid_war_raiding_target_baltic` | Trigger | `KMS_scripted_triggers.txt:165-173` | country | 2 | 波海战时合法破交目标校验（仅限交战国） |
| `KMS_has_valid_war_raiding_target_north_sea` | Trigger | `KMS_scripted_triggers.txt:176-183` | country | 2 | 北海/巴伦支海远洋合法破交目标校验（仅限交战国） |
| `KMS_owns_any_returnable_german_core` | Trigger | `KMS_scripted_triggers.txt:186-206` | country | 1 | 忠臣线：检测 KMS 是否仍持有可交还 GER 的德国本土核心州（且有保底领土防自吞） |
| `KMS_init_startup_effect` | Effect | `KMS_scripted_effects.txt:6-35` | country | 1 | 1. 开局初始化（由 GER_on_actions.txt on_startup 调用，幂等） |
| `KMS_update_supply_modifier_effect` | Effect | `KMS_scripted_effects.txt:40-143` | country / 入参:KMS_supply_strain | 27 | 2. 系统一：孤岛补给压力与波海舰队后勤网 |
| `KMS_monthly_supply_tick_effect` | Effect | `KMS_scripted_effects.txt:146-203` | country / 入参:KMS_supply_strain | 1 | 每 30 天孤岛压力结算（供决议倒计时任务调用） |
| `KMS_update_fleet_stance_modifier_effect` | Effect | `KMS_scripted_effects.txt:208-287` | country / 入参:KMS_admiralty_authority,KMS_fleet_stance | 48 | 3. 系统二：舰队权威与路线倾向动态修正 |
| `KMS_init_baltic_states_effect` | Effect | `KMS_scripted_effects.txt:292-373` | state | 1 | 4. 系统三：波罗的海德裔团结与 4 圈核心化 |
| `KMS_update_baltic_deutschtum_effect` | Effect | `KMS_scripted_effects.txt:376-426` | country | 6 | 刷新波罗的海四圈动态修正与已核心化计数 |
| `KMS_baltic_hansa_autonomy_state_effect` | Effect | `KMS_scripted_effects.txt:429-462` | state | 15 | 州作用域：汉萨市政自治 |
| `KMS_baltic_military_settlement_state_effect` | Effect | `KMS_scripted_effects.txt:465-496` | state | 15 | 州作用域：海军部军屯移民 |
| `KMS_baltic_core_selected_state_effect` | Effect | `KMS_scripted_effects.txt:499-558` | state / 入参:can_integrate_@KMS | 15 | 州作用域：颁布公民令纳入顺从度整合（顺从度达 50% 自动核心化） |
| `KMS_baltic_refugee_convoy_effect` | Effect | `KMS_scripted_effects.txt:561-608` | country / 入参:KMS_baltic_refugee_runs | 1 | 国家作用域：北境难民归乡船队 |
| `KMS_sync_selected_state_cd_effect` | Effect | `KMS_scripted_effects.txt:611-769` | state / 入参:KMS_selected_baltic_state,KMS_selected_state_cd_days | 21 | 国家作用域：同步当前选中州冷却倒计时与进度条帧数（1..21） |
| `KMS_daily_baltic_cd_tick_effect` | Effect | `KMS_scripted_effects.txt:772-809` | country / 入参:KMS_baltic_refugee_cd_days,KMS_baltic_state_cd_days | 1 | 国家作用域：每日轻量递减波海核心化冷却计数并刷新弹窗 |
| `KMS_update_smuggling_heat_effect` | Effect | `KMS_scripted_effects.txt:814-874` | country / 入参:KMS_contraband_stock,KMS_smuggling_heat | 18 | 5. 系统五：波海暗线走私热度与暗仓结算 |
| `KMS_monthly_smuggling_decay_effect` | Effect | `KMS_scripted_effects.txt:876-891` | country / 入参:KMS_smuggling_heat | 1 | 脚本效果 |
| `KMS_loyalist_exchange_german_cores_for_ostland` | Effect | `KMS_scripted_effects.txt:896-987` | country | 3 | 6. 忠臣线「德土换东方领核心」机制（用户拍板 #22）与双线 Endtag |
| `KMS_establish_baltic_teutonic_order_effect` | Effect | `KMS_scripted_effects.txt:990-994` | country | 1 | 忠臣线终局：建立波罗的德意志骑士团 |
| `KMS_establish_german_empire_effect` | Effect | `KMS_scripted_effects.txt:997-1015` | country | 0 | 决裂线终局：建立德意志帝国（白底德二海军旗） |
| `KMS_grant_sixth_research_slot_effect` | Effect | `KMS_scripted_effects.txt:1018-1027` | country | 2 | 统一德国 6 科研槽兜底（腓特烈线国策 51 / 忠臣线 GER 亡国独力复德） |
| `KMS_transfer_vienna_shipgirls_effect` | Effect | `KMS_scripted_effects.txt:1034-1047` | country | 3 | 安全移籍维也纳三舰娘（欧根亲王 / 美因茨 / Z23）归建 KMS |
| `KMS_detain_bismarck_effect` | Effect | `KMS_scripted_effects.txt:1050-1056` | country | 1 | 决裂线软禁俾斯麦（使用 flag + AHM 中转，保留召回可能） |
| `KMS_restore_bismarck_effect` | Effect | `KMS_scripted_effects.txt:1059-1073` | country | 1 | 决裂线国策 52 重召俾斯麦（与可能随姐离队的提尔比茨） |
| `KMS_suspend_innovators_effect` | Effect | `KMS_scripted_effects.txt:1076-1087` | country | 1 | 忠臣线低凝聚暂卸腓特烈与胡滕（AHM 中转，待国策 28 特赦） |
| `KMS_reconcile_innovators_effect` | Effect | `KMS_scripted_effects.txt:1090-1103` | country | 2 | 忠臣线国策 28 特赦复职腓特烈与胡滕 |
| `KMS_join_vienna_convention_effect` | Effect | `KMS_scripted_effects.txt:1106-1114` | country | 1 | 忠臣线接入新版经济阵营：维也纳互助公约 |
| `KMS_found_hanseatic_iron_league_effect` | Effect | `KMS_scripted_effects.txt:1117-1124` | country | 1 | 决裂线创立新版经济阵营：铁血汉萨同盟 |
| `KMS_fire_loyalist_news_effect` | Effect | `KMS_scripted_effects.txt:1127-1139` | country | 1 | 忠臣线普通世界新闻广播（不触发超事件，避免与德国本土超事件冲突） |
| `KMS_fire_superevent_friedrich_effect` | Effect | `KMS_scripted_effects.txt:1142-1154` | country | 2 | 联机安全广播超事件 180《铁旗北来》（腓特烈大帝决裂线·德意志帝国，配乐 das_Deutschlandlied.ogg；major = no + every_country is_ai = no，立即置位防 1 日竞 |
| `KMS_show_ending_ui_loyalist_effect` | Effect | `KMS_scripted_effects.txt:1157-1163` | country | 1 | 新版结语 UI（忠臣线 1 / 决裂线 2，决裂线附带超事件 180 幂等兜底） |
| `KMS_show_ending_ui_friedrich_effect` | Effect | `KMS_scripted_effects.txt:1165-1172` | country | 1 | 脚本效果 |
| `KMS_spawn_kansen_marine_division_effect` | Effect | `KMS_scripted_effects.txt:1175-1230` | country | 2 | 编练并刷出 1 支铁血舰装突击师（供国策 71 与心智魔方决议调用） |

## KOR（朝鲜王国）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`KOR_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `KOR_jingjizhangkong_dengji` | Effect | `KOR_scripted_effects.txt:1-44` | country | 4 | 脚本效果 |
| `KOR_caifa_dengji` | Effect | `KOR_scripted_effects.txt:46-61` | country | 2 | 脚本效果 |

## LAN（阿斯特莱雅王国）

- **统计**：Triggers 4 条 / Effects 7 条 / 合计 11 条；**来源文件**：`Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `LAN_prisoner_threat_low` | Trigger | `Middle_East_scripted_triggers.txt:1-10` | country / 入参:LAN_prisoner_threat | 24 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `LAN_prisoner_threat_medium` | Trigger | `Middle_East_scripted_triggers.txt:12-21` | country / 入参:LAN_prisoner_threat | 30 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `LAN_prisoner_threat_high` | Trigger | `Middle_East_scripted_triggers.txt:23-32` | country / 入参:LAN_prisoner_threat | 18 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `LAN_prisoner_threat_completed` | Trigger | `Middle_East_scripted_triggers.txt:34-43` | country / 入参:LAN_prisoner_threat | 8 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `LAN_reorganize_government` | Effect | `Middle_East_scripted_effects.txt:105-110` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_reform_upgrade` | Effect | `Middle_East_scripted_effects.txt:112-139` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_reform_upgrade_2` | Effect | `Middle_East_scripted_effects.txt:141-168` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_reform_upgrade_3` | Effect | `Middle_East_scripted_effects.txt:170-197` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_identity_down` | Effect | `Middle_East_scripted_effects.txt:199-249` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_identity_up` | Effect | `Middle_East_scripted_effects.txt:251-304` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `LAN_inland_urbanization_ing` | Effect | `Middle_East_scripted_effects.txt:306-328` | country | 4 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |

## LFC（露斯契亚远征军）

- **统计**：Triggers 39 条 / Effects 108 条 / 合计 147 条；**来源文件**：`LFC_scripted_effects.txt`, `LFC_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `LFC_frontier_expedition_target` | Trigger | `LFC_scripted_triggers.txt:3-17` | state | 1 | 露斯契亚边疆 |
| `LFC_frontier_expedition_show_report` | Trigger | `LFC_scripted_triggers.txt:19-29` | country / 入参:LFC_frontier_selected_state,VAR_LFC_Rainforest_state | 42 | 当前选中的是正在远征的州 |
| `LFC_frontier_expedition_show_form` | Trigger | `LFC_scripted_triggers.txt:31-45` | country / 入参:LFC_frontier_selected_state | 95 | 远征筹备页 |
| `LFC_frontier_expedition_show_page` | Trigger | `LFC_scripted_triggers.txt:47-52` | country | 4 | 远征页公共控件 |
| `LFC_frontier_expedition_idle` | Trigger | `LFC_scripted_triggers.txt:55-59` | country | 2 | 派遣条件 |
| `LFC_frontier_expedition_adjacent` | Trigger | `LFC_scripted_triggers.txt:61-67` | country / 入参:LFC_frontier_selected_state | 2 | 已与核心领土接壤 |
| `LFC_frontier_expedition_short_funds` | Trigger | `LFC_scripted_triggers.txt:70-72` | country / 入参:ubs_save | 3 | 库存不足 |
| `LFC_frontier_expedition_short_manpower` | Trigger | `LFC_scripted_triggers.txt:74-76` | country / 入参:LFC_frontier_cost_manpower | 3 | 人力不足 |
| `LFC_frontier_expedition_short_rifles` | Trigger | `LFC_scripted_triggers.txt:78-80` | country / 入参:num_equipment@infantry_equipment | 3 | 步兵装备不足 |
| `LFC_frontier_expedition_short_support` | Trigger | `LFC_scripted_triggers.txt:82-84` | country / 入参:num_equipment@support_equipment | 3 | 支援装备不足 |
| `LFC_frontier_expedition_short_trucks` | Trigger | `LFC_scripted_triggers.txt:86-89` | country / 入参:LFC_frontier_cost_trucks,num_equipment@motorized_equipment | 3 | 卡车不足 |
| `LFC_frontier_expedition_short_knights` | Trigger | `LFC_scripted_triggers.txt:91-94` | country / 入参:LFC_frontier_cost_knights,num_equipment@construct_knight_equipment | 3 | 构装骑士不足 |
| `LFC_frontier_expedition_can_depart` | Trigger | `LFC_scripted_triggers.txt:97-119` | country | 1 | 派遣校验 |
| `LFC_frontier_exp_manpower_low` | Trigger | `LFC_scripted_triggers.txt:122-126` | country / 入参:LFC_VAR_Rainforest_manpower | 6 | 远征进行应急驰援与低值门槛 |
| `LFC_frontier_exp_supply_low` | Trigger | `LFC_scripted_triggers.txt:128-132` | country / 入参:LFC_VAR_Rainforest_supply | 6 | 剩余补给低值变红与空投解锁门槛 (<=50) |
| `LFC_frontier_exp_can_reinforce` | Trigger | `LFC_scripted_triggers.txt:134-153` | country / 入参:num_equipment@infantry_equipment,num_equipment@support_equipment,ubs_save | 3 | 紧急增援可用条件（一次远征限1次，人力<=800） |
| `LFC_frontier_exp_can_airdrop` | Trigger | `LFC_scripted_triggers.txt:155-170` | country / 入参:num_equipment@support_equipment,ubs_save | 3 | 空投补给可用条件（一次远征限1次，补给<=50） |
| `LFC_frontier_is_map_state` | Trigger | `LFC_scripted_triggers.txt:173-186` | state | 5 | 调试调档 |
| `LFC_frontier_debug_visible` | Trigger | `LFC_scripted_triggers.txt:188-197` | country / 入参:LFC_frontier_selected_state | 8 | 调试栏显示条件 |
| `LFC_frontier_dev_show_page` | Trigger | `LFC_scripted_triggers.txt:200-213` | country / 入参:LFC_frontier_selected_state | 52 | 地区建设页（已控制核心边疆州） |
| `LFC_frontier_dev_tier_4` | Trigger | `LFC_scripted_triggers.txt:215-219` | country / 入参:LFC_frontier_selected_state | 10 | IV阶：雨林城市群 |
| `LFC_frontier_dev_tier_3` | Trigger | `LFC_scripted_triggers.txt:221-226` | country / 入参:LFC_frontier_selected_state | 11 | III阶：发展中的殖民地 |
| `LFC_frontier_dev_tier_2` | Trigger | `LFC_scripted_triggers.txt:228-234` | country / 入参:LFC_frontier_selected_state | 10 | II阶：早期定居点 |
| `LFC_frontier_dev_tier_1` | Trigger | `LFC_scripted_triggers.txt:236-240` | country | 6 | I阶：远征军前哨站（兜底） |
| `LFC_frontier_dev_relic_3` | Trigger | `LFC_scripted_triggers.txt:242-246` | country / 入参:LFC_frontier_selected_state | 7 | 大型先驱者遗迹 |
| `LFC_frontier_dev_relic_2` | Trigger | `LFC_scripted_triggers.txt:248-253` | country / 入参:LFC_frontier_selected_state | 6 | 中型先驱者遗迹 |
| `LFC_frontier_dev_relic_1` | Trigger | `LFC_scripted_triggers.txt:255-261` | country / 入参:LFC_frontier_selected_state | 5 | 小型先驱者遗迹 |
| `LFC_frontier_dev_relic_0` | Trigger | `LFC_scripted_triggers.txt:263-267` | country | 2 | 尚未探明遗迹 |
| `LFC_frontier_dev_main_is_running` | Trigger | `LFC_scripted_triggers.txt:269-277` | country / 入参:LFC_frontier_selected_state | 16 | 任一主拓殖工程正在施工中 |
| `LFC_frontier_dev_survey_target` | Trigger | `LFC_scripted_triggers.txt:279-292` | country / 入参:LFC_frontier_selected_state | 6 | 可开展遗迹勘探的8个州 |
| `LFC_frontier_dev_survey_is_done` | Trigger | `LFC_scripted_triggers.txt:294-304` | country / 入参:LFC_frontier_selected_state,VAR_LFC_Rainforest_yjktcs | 4 | 已完成勘探或属无需勘探州 |
| `LFC_frontier_dev_can_infra` | Trigger | `LFC_scripted_triggers.txt:306-314` | country / 入参:LFC_frontier_selected_state | 1 | 推进基础建设可点条件 |
| `LFC_frontier_dev_can_immig` | Trigger | `LFC_scripted_triggers.txt:316-324` | country / 入参:LFC_frontier_selected_state | 1 | 鼓励移民可点条件 |
| `LFC_frontier_dev_can_urban` | Trigger | `LFC_scripted_triggers.txt:326-334` | country / 入参:LFC_frontier_selected_state | 1 | 地区城市化可点条件 |
| `LFC_frontier_dev_can_survey` | Trigger | `LFC_scripted_triggers.txt:336-346` | country / 入参:LFC_frontier_selected_state,VAR_LFC_Rainforest_yjktcs | 1 | 遗迹勘探可点条件（已修复开局yjktcs=1误锁） |
| `LFC_relic_selected_is_owned` | Trigger | `LFC_scripted_triggers.txt:349-368` | country / 入参:LFC_relic_selected | 3 | 先驱者遗珍馆触发器 |
| `LFC_relic_selected_not_on_cd` | Trigger | `LFC_scripted_triggers.txt:370-389` | country / 入参:LFC_relic_cd_01,LFC_relic_cd_02,LFC_relic_cd_03 | 1 | 当前选中的遗珍未处于单独冷却 |
| `LFC_relic_global_ready` | Trigger | `LFC_scripted_triggers.txt:391-393` | country / 入参:LFC_relic_global_cd | 1 | 公共冷却已就绪 |
| `LFC_relic_selected_has_enough_relics` | Trigger | `LFC_scripted_triggers.txt:395-397` | country / 入参:LFC_VAR_Rainforest_product | 1 | 当前先驱者遗物库存足够激发选中遗珍 |
| `LFC_Preset_yulin_event_effect_0` | Effect | `LFC_scripted_effects.txt:2-66` | country | 4 | LFC预设 |
| `LFC_Preset_yulin_event_effect` | Effect | `LFC_scripted_effects.txt:68-192` | country | 1 | 随机触发雨林事件 |
| `LFC_yulin_xuanxiang_effect` | Effect | `LFC_scripted_effects.txt:194-224` | country / 入参:LFC_VAR_Rainforest_manpower,LFC_VAR_Rainforest_progress,LFC_VAR_Rainforest_supply | 65 | 雨林事件选项判定是否触发成功 |
| `LFC_yulin_dikuai_control_effect` | Effect | `LFC_scripted_effects.txt:226-397` | country / 入参:VAR_LFC_Rainforest_state | 1 | 判定哪个雨林地块被控制 |
| `LFC_ER_jisuan_attention` | Effect | `LFC_scripted_effects.txt:400-811` | country | 42 | 计算关注度 |
| `LFC_Preset_monthly_license_calculation` | Effect | `LFC_scripted_effects.txt:814-1014` | country | 7 | 每月调度许可获取量计算 |
| `LFC_frontier_open_map` | Effect | `LFC_scripted_effects.txt:1021-1082` | country / 入参:LFC_frontier_selected_state,VAR_LFC_Rainforest_state | 3 | 露斯契亚边疆 |
| `LFC_relic_vault_open_window` | Effect | `LFC_scripted_effects.txt:1084-1090` | country | 2 | 打开先驱者遗珍馆独立大窗并互斥关闭边疆窗 |
| `LFC_frontier_infrastructure_pay` | Effect | `LFC_scripted_effects.txt:1094-1115` | country / 入参:LFC_frontier_request_state | 1 | 地区开发（州运行标记防止重复扣费） |
| `LFC_frontier_infrastructure_request` | Effect | `LFC_scripted_effects.txt:1117-1149` | country / 入参:LFC_frontier_selected_state | 1 | 修筑基建发起（独立任务，无民工占用） |
| `LFC_frontier_tjjj_complete` | Effect | `LFC_scripted_effects.txt:1151-1173` | state | 10 | 修筑基建完工效果（州作用域） |
| `LFC_frontier_settlement_pay` | Effect | `LFC_scripted_effects.txt:1176-1195` | country / 入参:LFC_frontier_request_state | 1 | 鼓励移民 |
| `LFC_frontier_settlement_request` | Effect | `LFC_scripted_effects.txt:1197-1229` | country / 入参:LFC_frontier_selected_state | 1 | 鼓励移民发起（独立任务，无民工占用） |
| `LFC_frontier_glym_complete` | Effect | `LFC_scripted_effects.txt:1231-1253` | state | 10 | 鼓励移民完工效果（州作用域） |
| `LFC_frontier_urbanization_pay` | Effect | `LFC_scripted_effects.txt:1256-1275` | country / 入参:LFC_frontier_request_state | 1 | 推进城市化 |
| `LFC_frontier_urbanization_request` | Effect | `LFC_scripted_effects.txt:1277-1308` | country / 入参:LFC_frontier_selected_state | 1 | 推进城市化发起（独立任务，无民工占用） |
| `LFC_frontier_tjcsh_complete` | Effect | `LFC_scripted_effects.txt:1310-1337` | state | 10 | 推进城市化完工效果（州作用域） |
| `LFC_frontier_survey_pay` | Effect | `LFC_scripted_effects.txt:1340-1359` | country / 入参:LFC_frontier_request_state | 1 | 遗迹勘探 |
| `LFC_frontier_survey_request` | Effect | `LFC_scripted_effects.txt:1361-1390` | country / 入参:LFC_frontier_selected_state,VAR_LFC_Rainforest_yjktcs | 1 | 遗迹勘探发起（独立任务，无民工占用） |
| `LFC_frontier_yjkt_complete` | Effect | `LFC_scripted_effects.txt:1392-1434` | state | 8 | 遗迹勘探完工效果（州作用域） |
| `LFC_frontier_research_pay` | Effect | `LFC_scripted_effects.txt:1437-1456` | country | 2 | 遗物应用（全国项目） |
| `LFC_frontier_research_request` | Effect | `LFC_scripted_effects.txt:1458-1482` | country / 入参:LFC_VAR_Rainforest_product | 0 | 破译遗物发起 |
| `LFC_frontier_solar_pay` | Effect | `LFC_scripted_effects.txt:1484-1503` | country | 2 | 配发太阳引擎扣费 |
| `LFC_frontier_solar_request` | Effect | `LFC_scripted_effects.txt:1505-1529` | country / 入参:LFC_VAR_Rainforest_product | 0 | 配发太阳引擎发起 |
| `LFC_frontier_field_pay` | Effect | `LFC_scripted_effects.txt:1531-1550` | country | 2 | 一次性偏导力场扣费 |
| `LFC_frontier_field_request` | Effect | `LFC_scripted_effects.txt:1552-1576` | country / 入参:LFC_VAR_Rainforest_product | 0 | 一次性偏导力场发起 |
| `LFC_frontier_network_pay` | Effect | `LFC_scripted_effects.txt:1578-1597` | country | 2 | 共鸣灵脉巨网扣费 |
| `LFC_frontier_network_request` | Effect | `LFC_scripted_effects.txt:1599-1623` | country / 入参:LFC_VAR_Rainforest_product | 0 | 共鸣灵脉巨网发起 |
| `LFC_frontier_command_pay` | Effect | `LFC_scripted_effects.txt:1625-1644` | country | 2 | 谐振指挥节点扣费 |
| `LFC_frontier_command_request` | Effect | `LFC_scripted_effects.txt:1646-1670` | country / 入参:LFC_VAR_Rainforest_product | 0 | 谐振指挥节点发起 |
| `LFC_frontier_probe_pay` | Effect | `LFC_scripted_effects.txt:1672-1691` | country | 2 | 高频共振探针扣费 |
| `LFC_frontier_probe_request` | Effect | `LFC_scripted_effects.txt:1693-1717` | country / 入参:LFC_VAR_Rainforest_product | 0 | 高频共振探针发起 |
| `LFC_frontier_refresh_state_frame` | Effect | `LFC_scripted_effects.txt:1720-1760` | country | 17 | 正式开发档位（0未实控，1-4实控档位） |
| `LFC_frontier_refresh_map_frames` | Effect | `LFC_scripted_effects.txt:1762-1793` | country | 2 | 刷新十州开发帧 |
| `LFC_frontier_clear_development_modifiers` | Effect | `LFC_scripted_effects.txt:1796-1837` | country | 8 | 调试真调档（直接切换州归属、核心、开发修正与完成标记） |
| `LFC_frontier_debug_level_up` | Effect | `LFC_scripted_effects.txt:1839-1899` | country / 入参:LFC_frontier_development_frame,LFC_frontier_selected_state | 1 | 选中州实际升一档 |
| `LFC_frontier_debug_level_down` | Effect | `LFC_scripted_effects.txt:1901-1961` | country / 入参:LFC_frontier_development_frame,LFC_frontier_selected_state | 1 | 选中州实际降一档 |
| `LFC_frontier_initialize_expedition_draft` | Effect | `LFC_scripted_effects.txt:1964-1982` | country / 入参:LFC_frontier_draft_size | 2 | 远征筹备 |
| `LFC_frontier_update_expedition_cost` | Effect | `LFC_scripted_effects.txt:1984-2043` | country / 入参:LFC_frontier_draft_equipment | 10 | 同一套出库量供界面显示和扣费 |
| `LFC_frontier_begin_expedition` | Effect | `LFC_scripted_effects.txt:2045-2144` | country / 入参:LFC_frontier_cost_knights,LFC_frontier_cost_trucks | 1 | 确认派遣并进入原遭遇事件 |
| `LFC_frontier_update_expedition_report` | Effect | `LFC_scripted_effects.txt:2147-2240` | country / 入参:LFC_frontier_departure_manpower,LFC_frontier_departure_supply,LFC_frontier_report_progress | 5 | 远征报告 |
| `LFC_frontier_expedition_reinforce` | Effect | `LFC_scripted_effects.txt:2242-2277` | country / 入参:LFC_frontier_departure_manpower | 1 | 紧急增援（+500前线人力，不超出发上限，限1次） |
| `LFC_frontier_expedition_airdrop` | Effect | `LFC_scripted_effects.txt:2279-2309` | country / 入参:LFC_frontier_departure_supply | 1 | 空投补给（+30前线补给，不超出发上限，限1次） |
| `LFC_relic_vault_init` | Effect | `LFC_scripted_effects.txt:2312-2340` | country | 2 | 先驱者遗珍馆核心逻辑 |
| `LFC_relic_unlock_01` | Effect | `LFC_scripted_effects.txt:2342-2349` | country | 0 | 解锁遗珍 01：查夸黄金炼金匣 |
| `LFC_relic_unlock_02` | Effect | `LFC_scripted_effects.txt:2350-2357` | country | 0 | 解锁遗珍 02：古圣律法金板 |
| `LFC_relic_unlock_03` | Effect | `LFC_scripted_effects.txt:2358-2365` | country | 0 | 解锁遗珍 03：帕花拉夏演算魔方 |
| `LFC_relic_unlock_04` | Effect | `LFC_scripted_effects.txt:2366-2373` | country | 0 | 解锁遗珍 04：奎特扎地脉探针 |
| `LFC_relic_unlock_05` | Effect | `LFC_scripted_effects.txt:2374-2381` | country | 0 | 解锁遗珍 05：乔提克太阳引擎 |
| `LFC_relic_unlock_06` | Effect | `LFC_scripted_effects.txt:2382-2389` | country | 0 | 解锁遗珍 06：伊塔扎偏导圣盾 |
| `LFC_relic_unlock_07` | Effect | `LFC_scripted_effects.txt:2390-2397` | country | 0 | 解锁遗珍 07：索提克黑曜战刃 |
| `LFC_relic_unlock_08` | Effect | `LFC_scripted_effects.txt:2398-2405` | country | 0 | 解锁遗珍 08：奥克西奥特自动铸炉 |
| `LFC_relic_unlock_09` | Effect | `LFC_scripted_effects.txt:2406-2413` | country | 0 | 解锁遗珍 09：赫斯欧塔灵脉星盘 |
| `LFC_relic_unlock_10` | Effect | `LFC_scripted_effects.txt:2414-2421` | country | 0 | 解锁遗珍 10：史兰灵能谐振塔 |
| `LFC_relic_unlock_11` | Effect | `LFC_scripted_effects.txt:2422-2429` | country | 0 | 解锁遗珍 11：特帕克风暴呼唤器 |
| `LFC_relic_unlock_12` | Effect | `LFC_scripted_effects.txt:2430-2437` | country | 0 | 解锁遗珍 12：古圣全息密典 |
| `LFC_relic_unlock_13` | Effect | `LFC_scripted_effects.txt:2438-2445` | country | 0 | 解锁遗珍 13：创世孵化池圣种 |
| `LFC_relic_unlock_14` | Effect | `LFC_scripted_effects.txt:2446-2453` | country | 0 | 解锁遗珍 14：玛兹达蒙迪悬浮圣座 |
| `LFC_relic_unlock_15` | Effect | `LFC_scripted_effects.txt:2454-2461` | country | 0 | 解锁遗珍 15：星门时间结晶 |
| `LFC_relic_unlock_16` | Effect | `LFC_scripted_effects.txt:2462-2469` | country | 0 | 解锁遗珍 16：古圣大计划星门核 |
| `LFC_relic_vault_recalc_passives` | Effect | `LFC_scripted_effects.txt:2471-2683` | country / 入参:LFC_relic_set_1_count,LFC_relic_set_2_count,LFC_relic_set_3_count | 19 | 重算 16 件常驻被动 + 4 套装共鸣写入单一动态民族精神 |
| `LFC_relic_vault_refresh_ui` | Effect | `LFC_scripted_effects.txt:2685-2951` | country / 入参:LFC_relic_global_cd,LFC_relic_selected | 39 | 刷新展框状态帧、套装徽章帧、公共冷却条与选中遗珍缓存 |
| `LFC_relic_vault_daily_tick` | Effect | `LFC_scripted_effects.txt:2953-2978` | country / 入参:LFC_relic_cd_01,LFC_relic_cd_02,LFC_relic_cd_03 | 1 | 每日递减公共冷却与各遗珍单独冷却 |
| `LFC_relic_select_01` | Effect | `LFC_scripted_effects.txt:2980-2983` | country | 1 | 选中遗珍 01：查夸黄金炼金匣 |
| `LFC_relic_select_02` | Effect | `LFC_scripted_effects.txt:2984-2987` | country | 1 | 选中遗珍 02：古圣律法金板 |
| `LFC_relic_select_03` | Effect | `LFC_scripted_effects.txt:2988-2991` | country | 1 | 选中遗珍 03：帕花拉夏演算魔方 |
| `LFC_relic_select_04` | Effect | `LFC_scripted_effects.txt:2992-2995` | country | 1 | 选中遗珍 04：奎特扎地脉探针 |
| `LFC_relic_select_05` | Effect | `LFC_scripted_effects.txt:2996-2999` | country | 1 | 选中遗珍 05：乔提克太阳引擎 |
| `LFC_relic_select_06` | Effect | `LFC_scripted_effects.txt:3000-3003` | country | 1 | 选中遗珍 06：伊塔扎偏导圣盾 |
| `LFC_relic_select_07` | Effect | `LFC_scripted_effects.txt:3004-3007` | country | 1 | 选中遗珍 07：索提克黑曜战刃 |
| `LFC_relic_select_08` | Effect | `LFC_scripted_effects.txt:3008-3011` | country | 1 | 选中遗珍 08：奥克西奥特自动铸炉 |
| `LFC_relic_select_09` | Effect | `LFC_scripted_effects.txt:3012-3015` | country | 1 | 选中遗珍 09：赫斯欧塔灵脉星盘 |
| `LFC_relic_select_10` | Effect | `LFC_scripted_effects.txt:3016-3019` | country | 1 | 选中遗珍 10：史兰灵能谐振塔 |
| `LFC_relic_select_11` | Effect | `LFC_scripted_effects.txt:3020-3023` | country | 1 | 选中遗珍 11：特帕克风暴呼唤器 |
| `LFC_relic_select_12` | Effect | `LFC_scripted_effects.txt:3024-3027` | country | 1 | 选中遗珍 12：古圣全息密典 |
| `LFC_relic_select_13` | Effect | `LFC_scripted_effects.txt:3028-3031` | country | 1 | 选中遗珍 13：创世孵化池圣种 |
| `LFC_relic_select_14` | Effect | `LFC_scripted_effects.txt:3032-3035` | country | 1 | 选中遗珍 14：玛兹达蒙迪悬浮圣座 |
| `LFC_relic_select_15` | Effect | `LFC_scripted_effects.txt:3036-3039` | country | 1 | 选中遗珍 15：星门时间结晶 |
| `LFC_relic_select_16` | Effect | `LFC_scripted_effects.txt:3040-3043` | country | 1 | 选中遗珍 16：古圣大计划星门核 |
| `LFC_relic_activate_selected` | Effect | `LFC_scripted_effects.txt:3045-3169` | country / 入参:LFC_relic_selected | 1 | 激发当前选中的遗珍（扣费、触发公共冷却与单独冷却、施加效果） |
| `LFC_relic_debug_toggle_selected` | Effect | `LFC_scripted_effects.txt:3171-3334` | country / 入参:LFC_relic_selected | 1 | 调试：切换当前选中遗珍解锁/锁定状态 |
| `LFC_relic_debug_unlock_all` | Effect | `LFC_scripted_effects.txt:3336-3355` | country | 1 | 调试：一键解锁全部 16 件遗珍 |
| `LFC_relic_debug_clear_cd` | Effect | `LFC_scripted_effects.txt:3357-3376` | country | 1 | 调试：一键清空公共冷却与全部单独冷却 |
| `LFC_relic_debug_add_relics` | Effect | `LFC_scripted_effects.txt:3378-3380` | country | 1 | 调试：增加 500 先驱者遗物 |
| `LFC_ER_sync_console_ui` | Effect | `LFC_scripted_effects.txt:3383-3533` | country / 入参:LFC_ER_lobby_faction,LFC_VAR_attention_hjhj,LFC_VAR_attention_myxh | 26 | 帝国援军总控台与白厅季度三选一弹窗 |
| `LFC_ER_select_faction_1` | Effect | `LFC_scripted_effects.txt:3535-3542` | country | 1 | 切换皇家海军 |
| `LFC_ER_select_faction_2` | Effect | `LFC_scripted_effects.txt:3543-3550` | country | 1 | 切换联邦事务部 |
| `LFC_ER_select_faction_3` | Effect | `LFC_scripted_effects.txt:3551-3558` | country | 1 | 切换露斯契亚贸易协会 |
| `LFC_ER_select_faction_4` | Effect | `LFC_scripted_effects.txt:3559-3566` | country | 1 | 切换加拉哈德骑士团 |
| `LFC_ER_select_faction_5` | Effect | `LFC_scripted_effects.txt:3567-3574` | country | 1 | 切换时钟塔 |
| `LFC_ER_lobby_current_faction` | Effect | `LFC_scripted_effects.txt:3576-3583` | country | 1 | 定向游说：锁定当前选中派系必出下季第1席 |
| `LFC_ER_quarterly_init` | Effect | `LFC_scripted_effects.txt:3585-3595` | country / 入参:LFC_ER_lobby_faction,LFC_ER_quarter_count | 1 | 开局初始化季度拨款系统 |
| `LFC_ER_quarterly_draw_3_factions` | Effect | `LFC_scripted_effects.txt:3597-3661` | country / 入参:LFC_ER_lobby_faction,LFC_ER_qdrop_1_fac,LFC_ER_qdrop_2_fac | 2 | 无放回抽3个不同派系（若有定向游说则锁定第1席） |
| `LFC_ER_quarterly_roll_slot_1` | Effect | `LFC_scripted_effects.txt:3663-3801` | country / 入参:LFC_ER_qdrop_1_fac,LFC_ER_qdrop_1_rarity,LFC_ER_tmp_att | 2 | 为席位1按关注度抽取品级与具体提案 |
| `LFC_ER_quarterly_roll_slot_2` | Effect | `LFC_scripted_effects.txt:3802-3940` | country / 入参:LFC_ER_qdrop_2_fac,LFC_ER_qdrop_2_rarity,LFC_ER_tmp_att | 2 | 为席位2按关注度抽取品级与具体提案 |
| `LFC_ER_quarterly_roll_slot_3` | Effect | `LFC_scripted_effects.txt:3941-4079` | country / 入参:LFC_ER_qdrop_3_fac,LFC_ER_qdrop_3_rarity,LFC_ER_tmp_att | 2 | 为席位3按关注度抽取品级与具体提案 |
| `LFC_ER_quarterly_roll_new` | Effect | `LFC_scripted_effects.txt:4081-4094` | country | 2 | 开启新一季白厅三选一密电并弹窗 |
| `LFC_ER_quarterly_reroll` | Effect | `LFC_scripted_effects.txt:4096-4107` | country | 1 | 每季限1次重新电询伦敦（25 PP） |
| `LFC_ER_spawn_gold_flotilla` | Effect | `LFC_scripted_effects.txt:4109-4190` | country | 3 | 鎏金海军特批：按船体科技自适应编入3艘驱逐舰 |
| `LFC_ER_quarterly_claim_slot_1` | Effect | `LFC_scripted_effects.txt:4192-4420` | country / 入参:LFC_ER_qdrop_1_id | 2 | 签署批准席位1提案 |
| `LFC_ER_quarterly_claim_slot_2` | Effect | `LFC_scripted_effects.txt:4421-4649` | country / 入参:LFC_ER_qdrop_2_id | 2 | 签署批准席位2提案 |
| `LFC_ER_quarterly_claim_slot_3` | Effect | `LFC_scripted_effects.txt:4650-4878` | country / 入参:LFC_ER_qdrop_3_id | 2 | 签署批准席位3提案 |
| `LFC_ER_quarterly_cashout` | Effect | `LFC_scripted_effects.txt:4880-4888` | country | 1 | 第4项固定折现：+100 调度许可 |
| `LFC_ER_debug_add_attention` | Effect | `LFC_scripted_effects.txt:4890-4911` | country / 入参:LFC_ER_active_faction | 1 | 调试：当前派系关注度 +25 |
| `LFC_ER_ensure_spitfire_1` | Effect | `LFC_scripted_effects.txt:4914-4932` | country | 1 | 本土空军变体防重创建器（取自ENG喷火/喷火Ⅱ/巴特尔/台风设计，去除了ENG专属MIO） |
| `LFC_ER_ensure_spitfire_2` | Effect | `LFC_scripted_effects.txt:4934-4954` | country | 1 | 1940 战斗机：喷火Ⅱ |
| `LFC_ER_ensure_battle_1` | Effect | `LFC_scripted_effects.txt:4956-4973` | country | 1 | 1936 近距支援机：巴特尔 |
| `LFC_ER_ensure_typhoon_2` | Effect | `LFC_scripted_effects.txt:4975-4994` | country | 1 | 1940 近距支援机：台风 |

## LHS（野火革命军）

- **统计**：Triggers 0 条 / Effects 10 条 / 合计 10 条；**来源文件**：`LHS_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `LHS_calculate_infrastructure_bonus` | Effect | `LHS_scripted_effects.txt:3-12` | country | 19 | === 计算基建加成 === |
| `LHS_calculate_welfare_bonus` | Effect | `LHS_scripted_effects.txt:15-29` | country | 18 | === 计算福利加成=== |
| `LHS_calculate_education_bonus` | Effect | `LHS_scripted_effects.txt:33-39` | country | 13 | === 计算教育加成 === |
| `LHS_calculate_industry_bonus` | Effect | `LHS_scripted_effects.txt:43-52` | country | 24 | === 计算产业加成 === |
| `LHS_calculate_balance_bonus` | Effect | `LHS_scripted_effects.txt:56-126` | country / 入参:kapok_balance_civilian_bonus,kapok_balance_penalty,kapok_balance_political_power | 20 | === 计算平衡奖励 === |
| `LHS_calculate_synergy_bonus` | Effect | `LHS_scripted_effects.txt:135-182` | country / 入参:kapok_education,kapok_industry,kapok_infrastructure | 20 | 协同加成：两两指数联动红利 |
| `LHS_check_milestones` | Effect | `LHS_scripted_effects.txt:184-290` | country / 入参:kapok_education,kapok_industry,kapok_infrastructure | 28 | 基建里程碑 |
| `LHS_calculate_muddy_diplomacy_bonus` | Effect | `LHS_scripted_effects.txt:295-320` | country | 9 | 变量说明 |
| `LHS_mumian_jinji` | Effect | `LHS_scripted_effects.txt:322-390` | country | 19 | 减少指定国策完成时间 |
| `LHS_mumian_junshi` | Effect | `LHS_scripted_effects.txt:392-472` | country | 17 | 减少指定国策完成时间 |

## MAN（辽满政府）

- **统计**：Triggers 0 条 / Effects 21 条 / 合计 21 条；**来源文件**：`MAN_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `MAN_become_subject_of_JAP` | Effect | `MAN_scripted_effects.txt:2-233` | country | 4 | 被日本傀儡 |
| `MAN_clamp_Troop_loyalty_effect` | Effect | `MAN_scripted_effects.txt:236-242` | country | 2 | 部队忠诚度 |
| `MAN_check_Troop_loyalty_effect` | Effect | `MAN_scripted_effects.txt:243-257` | country / 入参:MAN_troop_loyalty_var | 3 | 脚本效果 |
| `MAN_add_Troop_loyalty_effect` | Effect | `MAN_scripted_effects.txt:258-266` | country | 2 | 脚本效果 |
| `MAN_sub_Troop_loyalty_effect` | Effect | `MAN_scripted_effects.txt:267-275` | country | 0 | 脚本效果 |
| `MAN_clamp_Japan_Attitude_effect` | Effect | `MAN_scripted_effects.txt:279-285` | country | 2 | 樱花国对我们的态度 |
| `MAN_check_Japan_Attitude_effect` | Effect | `MAN_scripted_effects.txt:286-324` | country / 入参:JAP_attitude_towards_us_VAR | 3 | 脚本效果 |
| `MAN_add_Japan_Attitude_effect` | Effect | `MAN_scripted_effects.txt:325-333` | country | 1 | 脚本效果 |
| `MAN_sub_Japan_Attitude_effect` | Effect | `MAN_scripted_effects.txt:334-342` | country | 5 | 脚本效果 |
| `MAN_clamp_Army_Allowed_effect` | Effect | `MAN_scripted_effects.txt:346-352` | country | 2 | 樱花国允许我们的军队规模（师数量） |
| `MAN_add_Army_Allowed_effect` | Effect | `MAN_scripted_effects.txt:353-360` | country | 1 | 脚本效果 |
| `MAN_sub_Army_Allowed_effect` | Effect | `MAN_scripted_effects.txt:361-368` | country | 0 | 脚本效果 |
| `MAN_clamp_ROC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:372-378` | country | 2 | 改组国民政府内部抵抗势力 |
| `MAN_check_ROC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:379-393` | country / 入参:ROC_resistance_forces_VAR | 2 | 脚本效果 |
| `MAN_add_ROC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:394-402` | country | 1 | 脚本效果 |
| `MAN_sub_ROC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:403-411` | country | 0 | 脚本效果 |
| `MAN_clamp_PRC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:415-421` | country | 2 | 岭南根据地势力 |
| `MAN_check_PRC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:422-436` | country / 入参:PRC_resistance_forces_VAR | 2 | 脚本效果 |
| `MAN_add_PRC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:437-445` | country | 1 | 脚本效果 |
| `MAN_sub_PRC_Resistance_effect` | Effect | `MAN_scripted_effects.txt:446-454` | country | 0 | 脚本效果 |
| `MAN_remove_all_ideas` | Effect | `MAN_scripted_effects.txt:457-469` | country | 6 | 批量清除相关民族精神 |

## MGU（魔法少女联盟）

- **统计**：Triggers 0 条 / Effects 5 条 / 合计 5 条；**来源文件**：`MGU_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `MGU_remove_economy_modifier` | Effect | `MGU_scripted_effects.txt:2-26` | country / 入参:MGU_economy_industrial_capacity_factor,MGU_economy_production_efficiency_gain_factor,MGU_economy_production_max_efficiency_factor | 0 | 经济指标/危机修正更新 |
| `MGU_science_expansion_occupy` | Effect | `MGU_scripted_effects.txt:28-50` | country | 0 | 脚本效果 |
| `MGU_YH_troop_assembly` | Effect | `MGU_scripted_effects.txt:52-104` | country | 1 | 名字 |
| `MGU_Walpurgisnacht_warning_act` | Effect | `MGU_scripted_effects.txt:106-304` | country / 入参:global.MGU_Walpurgisnacht_warning_act_zs | 1 | 脚本效果 |
| `MGU_Five_Years_Plan_var_effect` | Effect | `MGU_scripted_effects.txt:306-317` | country | 1 | 脚本效果 |

## MON（安北都指挥使司）

- **统计**：Triggers 1 条 / Effects 11 条 / 合计 12 条；**来源文件**：`MON_scripted_effects.txt`, `MON_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `MON_is_allied_trigger` | Trigger | `MON_scripted_triggers.txt:1-3` | country | 31 | 条件判定 |
| `MON_yua_black_effect` | Effect | `MON_scripted_effects.txt:1-160` | country | 1 | 脚本效果 |
| `MON_yua_zhongli_effect` | Effect | `MON_scripted_effects.txt:161-373` | country | 1 | 脚本效果 |
| `MON_mge_effect1` | Effect | `MON_scripted_effects.txt:374-472` | country | 0 | 脚本效果 |
| `MON_hjj_effect` | Effect | `MON_scripted_effects.txt:473-493` | country | 0 | 脚本效果 |
| `MON_civil_war_effect` | Effect | `MON_scripted_effects.txt:494-1011` | country | 0 | 内战事件/部队/结算脚本 |
| `ROOT_get_in_the_competition_for_MGE_reunification` | Effect | `MON_scripted_effects.txt:1012-1096` | country | 2 | 脚本效果 |
| `MON_fuck_regional` | Effect | `MON_scripted_effects.txt:1098-1330` | country | 1 | 降低地区类型 |
| `MON_difangzhujun` | Effect | `MON_scripted_effects.txt:1331-1365` | country | 4 | 脚本效果 |
| `MON_manrenyingxiang` | Effect | `MON_scripted_effects.txt:1366-1403` | country | 4 | 脚本效果 |
| `MON_hjj_qiyi_effect` | Effect | `MON_scripted_effects.txt:1404-2263` | country | 3 | 脚本效果 |
| `MON_remove_second_leader_idea` | Effect | `MON_scripted_effects.txt:2265-2274` | country | 4 | 脚本效果 |

## MOR（黎博利国）

- **统计**：Triggers 0 条 / Effects 1 条 / 合计 1 条；**来源文件**：`NPT_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `NPT_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `MOR_recover_country_super_event` | Effect | `NPT_scripted_effects.txt:1375-1384` | country | 1 | [跨文件宿主: NPT_scripted_effects.txt] 触发国家专属超事件 |

## NFA（法兰西第二王国）

- **统计**：Triggers 2 条 / Effects 5 条 / 合计 7 条；**来源文件**：`NFA_scripted_effects.txt`, `NFA_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`American_Economic_Union_effect` (`NFA_scripted_effects.txt:120`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_in_NFA_faction_south_america` | Trigger | `NFA_scripted_triggers.txt:1-11` | country | 34 | 条件判定 |
| `is_south_america_ally_in_NFA` | Trigger | `NFA_scripted_triggers.txt:13-20` | country | 22 | 条件判定 |
| `NFA_zhengfukongzhili_dengji` | Effect | `NFA_scripted_effects.txt:1-23` | country | 6 | 脚本效果 |
| `NFA_zhandoucongweijieshu_dengji` | Effect | `NFA_scripted_effects.txt:25-47` | country | 3 | 脚本效果 |
| `NFA_zhanhouchuangyi_dengji` | Effect | `NFA_scripted_effects.txt:49-85` | country | 10 | 脚本效果 |
| `NFA_shehuidongdang_dengji` | Effect | `NFA_scripted_effects.txt:87-113` | country | 8 | 脚本效果 |
| `NFA_unit_NA_effect` | Effect | `NFA_scripted_effects.txt:115-117` | country | 2 | 脚本效果 |

## NGD（远洋共和国）

- **统计**：Triggers 2 条 / Effects 31 条 / 合计 33 条；**来源文件**：`NGD_scripted_effects.txt`, `NGD_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `NGD_Republican_winning_trigger` | Trigger | `NGD_scripted_triggers.txt:2-7` | country | 4 | Balance of Power Triggers |
| `NGD_Democrat_winning_trigger` | Trigger | `NGD_scripted_triggers.txt:8-13` | country | 4 | 条件判定 |
| `NGD_unit_NA_effect` | Effect | `NGD_scripted_effects.txt:2-15` | country | 1 | 统一北美 |
| `NGD_unit_NA_super_event` | Effect | `NGD_scripted_effects.txt:17-45` | country | 1 | 统一北美 |
| `NGD_Alleviating_the_Great_Depression` | Effect | `NGD_scripted_effects.txt:47-118` | country | 0 | 经济恢复 |
| `NGD_Calculate_impact` | Effect | `NGD_scripted_effects.txt:120-155` | country | 0 | 计算影响力 |
| `NGD_Compute_seats_communism` | Effect | `NGD_scripted_effects.txt:157-214` | country / 数组:NGD_legco_frame,ROOT.NGD_legco_frame | 1 | 计算席位 |
| `NGD_recover_from_Black_Tuesday` | Effect | `NGD_scripted_effects.txt:235-279` | country | 30 | 经济恢复 |
| `NGD_clamp_rad_effect` | Effect | `NGD_scripted_effects.txt:286-292` | country | 10 | Radicalism Base Effect |
| `NGD_RAD_warning_event_effect` | Effect | `NGD_scripted_effects.txt:293-325` | country / 入参:NGD_radicalism_var | 5 | Out of the Shadows |
| `NGD_add_rad_small_effect` | Effect | `NGD_scripted_effects.txt:326-334` | country | 1 | 脚本效果 |
| `NGD_add_rad_medium_effect` | Effect | `NGD_scripted_effects.txt:335-343` | country | 1 | 脚本效果 |
| `NGD_add_rad_large_effect` | Effect | `NGD_scripted_effects.txt:344-352` | country | 2 | 脚本效果 |
| `NGD_add_rad_mega_effect` | Effect | `NGD_scripted_effects.txt:353-361` | country | 0 | 脚本效果 |
| `NGD_add_rad_giga_effect` | Effect | `NGD_scripted_effects.txt:362-370` | country | 1 | 脚本效果 |
| `NGD_sub_rad_small_effect` | Effect | `NGD_scripted_effects.txt:371-378` | country | 1 | 脚本效果 |
| `NGD_sub_rad_medium_effect` | Effect | `NGD_scripted_effects.txt:379-386` | country | 2 | 脚本效果 |
| `NGD_sub_rad_large_effect` | Effect | `NGD_scripted_effects.txt:387-394` | country | 1 | 脚本效果 |
| `NGD_sub_rad_mega_effect` | Effect | `NGD_scripted_effects.txt:395-402` | country | 0 | 脚本效果 |
| `NGD_clamp_EXT_effect` | Effect | `NGD_scripted_effects.txt:405-411` | country | 8 | Extremist Base Effect |
| `NGD_EXT_warning_event_effect` | Effect | `NGD_scripted_effects.txt:412-444` | country / 入参:NGD_extremist_var | 5 | Out of the Shadows |
| `NGD_add_ext_small_effect` | Effect | `NGD_scripted_effects.txt:445-453` | country | 1 | 脚本效果 |
| `NGD_add_ext_medium_effect` | Effect | `NGD_scripted_effects.txt:454-462` | country | 1 | 脚本效果 |
| `NGD_add_ext_large_effect` | Effect | `NGD_scripted_effects.txt:463-471` | country | 2 | 脚本效果 |
| `NGD_add_ext_mega_effect` | Effect | `NGD_scripted_effects.txt:472-480` | country | 0 | 脚本效果 |
| `NGD_add_ext_giga_effect` | Effect | `NGD_scripted_effects.txt:481-489` | country | 1 | 脚本效果 |
| `NGD_sub_ext_small_effect` | Effect | `NGD_scripted_effects.txt:490-497` | country | 1 | 脚本效果 |
| `NGD_sub_ext_medium_effect` | Effect | `NGD_scripted_effects.txt:498-505` | country | 2 | 脚本效果 |
| `NGD_sub_ext_large_effect` | Effect | `NGD_scripted_effects.txt:506-513` | country | 1 | 脚本效果 |
| `NGD_sub_ext_mega_effect` | Effect | `NGD_scripted_effects.txt:514-521` | country | 0 | 脚本效果 |
| `NA_War_political_recovery` | Effect | `NGD_scripted_effects.txt:528-569` | country | 0 | 政治恢复 |
| `NA_War_depression_recovery` | Effect | `NGD_scripted_effects.txt:572-606` | country | 5 | 经济恢复 |
| `NGD_improve_legitimacy_effect` | Effect | `NGD_scripted_effects.txt:612-642` | country | 37 | - 第四节：战后政治 - |

## NOR（特恩佩斯特联邦）

- **统计**：Triggers 1 条 / Effects 0 条 / 合计 1 条；**来源文件**：`NOR_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `NOR_AAT` | Trigger | `NOR_scripted_triggers.txt:1-4` | country | 9 | Trigger to check if playing as Norway while having AAT some code need this |

## NPT（超次元游汐联邦（蕾伊））

- **统计**：Triggers 0 条 / Effects 17 条 / 合计 17 条；**来源文件**：`NPT_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `NPT_gain_starting_equipment_variants` | Effect | `NPT_scripted_effects.txt:1-280` | country | 3 | 脚本效果 |
| `NPT_test_effect` | Effect | `NPT_scripted_effects.txt:282-325` | country | 0 | 脚本效果 |
| `NPT_obtain_troops_civil_war` | Effect | `NPT_scripted_effects.txt:327-433` | country | 0 | 内战事件/部队/结算脚本 |
| `NPT_eve_of_the_civil_war` | Effect | `NPT_scripted_effects.txt:618-641` | country | 2 | 内战事件/部队/结算脚本 |
| `NPT_civil_war_game_rule_setting` | Effect | `NPT_scripted_effects.txt:643-680` | country | 2 | 内战事件/部队/结算脚本 |
| `NPT_civil_war_between_two_sides` | Effect | `NPT_scripted_effects.txt:682-755` | country | 3 | 内战事件/部队/结算脚本 |
| `NPT_civil_war_between_three_sides` | Effect | `NPT_scripted_effects.txt:757-902` | country | 3 | 内战事件/部队/结算脚本 |
| `NPT_rule_is_stabilizing` | Effect | `NPT_scripted_effects.txt:922-950` | country | 25 | 脚本效果 |
| `NPT_inspiration_index_rise` | Effect | `NPT_scripted_effects.txt:1010-1025` | country | 2 | 脚本效果 |
| `NPT_establishment_of_the_senate` | Effect | `NPT_scripted_effects.txt:1027-1037` | country | 2 | 脚本效果 |
| `NPT_rebuilding_the_seven_sages` | Effect | `NPT_scripted_effects.txt:1039-1053` | country | 2 | 脚本效果 |
| `NPT_check_if_it_is_too_large` | Effect | `NPT_scripted_effects.txt:1055-1084` | country / 入参:game_DN_var | 9 | 脚本效果 |
| `NPT_lock_the_target` | Effect | `NPT_scripted_effects.txt:1086-1175` | state | 1 | 脚本效果 |
| `NPT_sacrifice_sword` | Effect | `NPT_scripted_effects.txt:1177-1327` | country | 1 | 脚本效果 |
| `NPT_breaking_dimensional_wall_super_event` | Effect | `NPT_scripted_effects.txt:1340-1343` | country | 1 | 触发国家专属超事件 |
| `NPT_remove_all_head_of_government` | Effect | `NPT_scripted_effects.txt:1345-1356` | country | 10 | 脚本效果 |
| `NPT_cohesion_index_rise` | Effect | `NPT_scripted_effects.txt:1358-1373` | country | 2 | 脚本效果 |

## ONM（平安京）

- **统计**：Triggers 54 条 / Effects 107 条 / 合计 161 条；**来源文件**：`ONM_scripted_effects.txt`, `ONM_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`onm_eco_system_effect` (`ONM_scripted_effects.txt:565`), `onm_eco_system_leader_modifier_effect` (`ONM_scripted_effects.txt:575`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ONM_yamata_seal_not_broken` | Trigger | `ONM_scripted_triggers.txt:2-7` | country | 16 | 国策 |
| `ONM_balance_of_power_after` | Trigger | `ONM_scripted_triggers.txt:8-12` | country | 7 | 条件判定 |
| `ONM_balance_of_power_after_1` | Trigger | `ONM_scripted_triggers.txt:13-17` | country | 0 | 条件判定 |
| `onm_army_ui_window_1_0_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:19-28` | country / 入参:onm_army_ui_array | 2 | 平安京陆军 |
| `onm_army_ui_window_1_0_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:29-38` | country / 入参:onm_army_ui_array | 5 | 条件判定 |
| `onm_army_ui_window_1_0_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:39-48` | country / 入参:onm_army_ui_array | 8 | 条件判定 |
| `onm_army_ui_window_1_0_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:49-58` | country / 入参:onm_army_ui_array | 11 | 条件判定 |
| `onm_army_ui_window_1_0_is_lv_negative_1` | Trigger | `ONM_scripted_triggers.txt:59-68` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_1_1_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:71-80` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_1_1_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:81-90` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_1_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:91-100` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_1_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:101-110` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_1_2_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:113-122` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_1_2_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:123-132` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_2_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:133-142` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_2_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:143-152` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_1_3_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:154-163` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_1_3_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:164-173` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_3_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:174-183` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_1_3_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:184-193` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_2_0_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:195-204` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_2_0_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:205-214` | country / 入参:onm_army_ui_array | 5 | 条件判定 |
| `onm_army_ui_window_2_0_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:215-224` | country / 入参:onm_army_ui_array | 8 | 条件判定 |
| `onm_army_ui_window_2_0_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:225-234` | country / 入参:onm_army_ui_array | 11 | 条件判定 |
| `onm_army_ui_window_2_0_is_lv_negative_1` | Trigger | `ONM_scripted_triggers.txt:235-244` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_2_1_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:246-255` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_1_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:256-265` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_1_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:266-275` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_1_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:276-285` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_2_2_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:287-296` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_2_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:297-306` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_2_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:307-316` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_2_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:317-326` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_2_3_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:328-337` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_3_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:338-347` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_3_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:348-357` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_2_3_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:358-367` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_0_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:369-378` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_3_0_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:379-388` | country / 入参:onm_army_ui_array | 5 | 条件判定 |
| `onm_army_ui_window_3_0_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:389-398` | country / 入参:onm_army_ui_array | 8 | 条件判定 |
| `onm_army_ui_window_3_0_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:399-408` | country / 入参:onm_army_ui_array | 11 | 条件判定 |
| `onm_army_ui_window_3_0_is_lv_negative_1` | Trigger | `ONM_scripted_triggers.txt:409-418` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_3_1_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:420-429` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_1_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:430-439` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_3_1_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:440-449` | country / 入参:onm_army_ui_array | 4 | 条件判定 |
| `onm_army_ui_window_3_1_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:450-459` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_2_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:461-470` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_3_2_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:471-480` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_2_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:481-490` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_2_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:491-500` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_3_is_lv_0` | Trigger | `ONM_scripted_triggers.txt:502-511` | country / 入参:onm_army_ui_array | 2 | 条件判定 |
| `onm_army_ui_window_3_3_is_lv_1` | Trigger | `ONM_scripted_triggers.txt:512-521` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_3_is_lv_2` | Trigger | `ONM_scripted_triggers.txt:522-531` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `onm_army_ui_window_3_3_is_lv_3` | Trigger | `ONM_scripted_triggers.txt:532-541` | country / 入参:onm_army_ui_array | 3 | 条件判定 |
| `ONM_clr_super_event_flag` | Effect | `ONM_scripted_effects.txt:4-12` | country | 1 | 超事件 |
| `ONM_fire_super_event_music` | Effect | `ONM_scripted_effects.txt:14-26` | country / 入参:adorable_heart_super_event_music_button_var | 1 | 触发国家专属超事件 |
| `ONM_calculate_social_stability` | Effect | `ONM_scripted_effects.txt:28-49` | country | 18 | 废案 |
| `ONM_pm_happy_increase_5_effect` | Effect | `ONM_scripted_effects.txt:51-59` | country | 6 | 脚本效果 |
| `ONM_gz_happy_increase_5_effect` | Effect | `ONM_scripted_effects.txt:60-68` | country | 3 | 脚本效果 |
| `ONM_jy_happy_increase_5_effect` | Effect | `ONM_scripted_effects.txt:69-77` | country | 6 | 脚本效果 |
| `ONM_pm_happy_increase_10_effect` | Effect | `ONM_scripted_effects.txt:78-86` | country | 3 | 脚本效果 |
| `ONM_jy_happy_increase_10_effect` | Effect | `ONM_scripted_effects.txt:87-95` | country | 4 | 脚本效果 |
| `ONM_gz_happy_increase_10_effect` | Effect | `ONM_scripted_effects.txt:96-104` | country | 4 | 脚本效果 |
| `ONM_pm_happy_increase_15_effect` | Effect | `ONM_scripted_effects.txt:105-113` | country | 1 | 脚本效果 |
| `ONM_jy_happy_increase_15_effect` | Effect | `ONM_scripted_effects.txt:114-122` | country | 1 | 脚本效果 |
| `ONM_gz_happy_increase_15_effect` | Effect | `ONM_scripted_effects.txt:123-131` | country | 1 | 脚本效果 |
| `ONM_pm_happy_increase_20_effect` | Effect | `ONM_scripted_effects.txt:132-140` | country | 3 | 脚本效果 |
| `ONM_jy_happy_increase_20_effect` | Effect | `ONM_scripted_effects.txt:141-149` | country | 3 | 脚本效果 |
| `ONM_gz_happy_increase_20_effect` | Effect | `ONM_scripted_effects.txt:150-158` | country | 2 | 脚本效果 |
| `ONM_pm_happy_increase_30_effect` | Effect | `ONM_scripted_effects.txt:159-167` | country | 0 | 脚本效果 |
| `ONM_jy_happy_increase_30_effect` | Effect | `ONM_scripted_effects.txt:168-176` | country | 0 | 脚本效果 |
| `ONM_gz_happy_increase_30_effect` | Effect | `ONM_scripted_effects.txt:177-185` | country | 1 | 脚本效果 |
| `ONM_gz_happy_decrease_10_effect` | Effect | `ONM_scripted_effects.txt:186-194` | country | 1 | 脚本效果 |
| `ONM_jy_power_increase_10_effect` | Effect | `ONM_scripted_effects.txt:195-202` | country | 1 | 脚本效果 |
| `ONM_jy_power_increase_50_effect` | Effect | `ONM_scripted_effects.txt:203-210` | country | 1 | 脚本效果 |
| `ONM_jy_power_decrease_50_effect` | Effect | `ONM_scripted_effects.txt:211-218` | country | 1 | 脚本效果 |
| `ONM_gz_power_increase_100_effect` | Effect | `ONM_scripted_effects.txt:220-227` | country | 2 | 脚本效果 |
| `ONM_gz_power_decrease_50_effect` | Effect | `ONM_scripted_effects.txt:228-235` | country | 1 | 脚本效果 |
| `ONM_pm_power_decrease_50_effect` | Effect | `ONM_scripted_effects.txt:236-243` | country | 1 | 脚本效果 |
| `ONM_pm_power_increase_50_effect` | Effect | `ONM_scripted_effects.txt:244-251` | country | 1 | 脚本效果 |
| `ONM_pm_power_decrease_90_effect` | Effect | `ONM_scripted_effects.txt:252-259` | country | 1 | 脚本效果 |
| `ONM_pm_power_increase_10_effect` | Effect | `ONM_scripted_effects.txt:260-267` | country | 1 | 脚本效果 |
| `ONM_pm_power_increase_100_effect` | Effect | `ONM_scripted_effects.txt:268-275` | country | 1 | 脚本效果 |
| `ONM_total_state_population_k` | Effect | `ONM_scripted_effects.txt:279-285` | country | 1 | 工业系统 |
| `ONM_Worker_calculate` | Effect | `ONM_scripted_effects.txt:286-294` | country | 1 | 脚本效果 |
| `ONM_education_calculate` | Effect | `ONM_scripted_effects.txt:295-303` | country | 1 | 脚本效果 |
| `ONM_Farm_worker_calculate` | Effect | `ONM_scripted_effects.txt:304-318` | country / 入参:ONM_Farm_worker | 2 | 脚本效果 |
| `ONM_industry_worker_calculate` | Effect | `ONM_scripted_effects.txt:319-339` | country / 入参:ONM_Farm_worker,ONM_industry_worker | 1 | 脚本效果 |
| `ONM_industry_efficiency_calculate` | Effect | `ONM_scripted_effects.txt:340-486` | country | 1 | 脚本效果 |
| `ONM_Food_self_calculate` | Effect | `ONM_scripted_effects.txt:487-502` | country / 入参:ONM_industry_worker | 1 | 脚本效果 |
| `ONM_Industrial_level_calculate` | Effect | `ONM_scripted_effects.txt:503-509` | country | 1 | 脚本效果 |
| `ONM_Food_levelup` | Effect | `ONM_scripted_effects.txt:510-513` | country | 1 | 脚本效果 |
| `ONM_edu_levelup` | Effect | `ONM_scripted_effects.txt:514-523` | country / 入参:onm_proportion_of_education | 1 | 脚本效果 |
| `ONM_Food_Modifier_calculate` | Effect | `ONM_scripted_effects.txt:524-535` | country | 1 | 脚本效果 |
| `ONM_Industrial_Modifier_calculate` | Effect | `ONM_scripted_effects.txt:536-547` | country | 1 | 脚本效果 |
| `ONM_Industrial_total_calculate` | Effect | `ONM_scripted_effects.txt:548-561` | country | 3 | 脚本效果 |
| `onm_0_stage_up` | Effect | `ONM_scripted_effects.txt:584-623` | country | 3 | 神谕机关 |
| `onm_1_stage_up` | Effect | `ONM_scripted_effects.txt:624-663` | country | 3 | 脚本效果 |
| `onm_2_stage_up` | Effect | `ONM_scripted_effects.txt:664-703` | country | 3 | 脚本效果 |
| `onm_3_stage_up` | Effect | `ONM_scripted_effects.txt:704-743` | country | 3 | 脚本效果 |
| `onm_4_stage_up` | Effect | `ONM_scripted_effects.txt:744-783` | country | 3 | 脚本效果 |
| `onm_5_stage_up` | Effect | `ONM_scripted_effects.txt:784-823` | country | 3 | 脚本效果 |
| `onm_0_stage_up_event` | Effect | `ONM_scripted_effects.txt:825-838` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `onm_1_stage_up_event` | Effect | `ONM_scripted_effects.txt:839-852` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `onm_2_stage_up_event` | Effect | `ONM_scripted_effects.txt:853-866` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `onm_3_stage_up_event` | Effect | `ONM_scripted_effects.txt:867-880` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `onm_4_stage_up_event` | Effect | `ONM_scripted_effects.txt:881-894` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `onm_5_stage_up_event` | Effect | `ONM_scripted_effects.txt:895-908` | country / 入参:onm_six_god | 1 | 脚本效果 |
| `ONM_yamata_seal_check` | Effect | `ONM_scripted_effects.txt:910-922` | country / 入参:onm_yamata_side_point | 2 | 八岐大蛇封印 |
| `ONM_yamata_seal_decline_5` | Effect | `ONM_scripted_effects.txt:923-927` | country | 7 | 脚本效果 |
| `ONM_yamata_seal_decline_10` | Effect | `ONM_scripted_effects.txt:928-932` | country | 9 | 脚本效果 |
| `ONM_remove_all_second_leader` | Effect | `ONM_scripted_effects.txt:935-946` | country | 3 | 副领袖 |
| `ONM_bop_wx_check` | Effect | `ONM_scripted_effects.txt:949-966` | country / 入参:ONM_balance_of_power_wx | 3 | 高天原干预 |
| `ONM_balance_of_power_wx_decline_5` | Effect | `ONM_scripted_effects.txt:967-971` | country | 1 | 脚本效果 |
| `ONM_balance_of_power_wx_decline_10` | Effect | `ONM_scripted_effects.txt:972-976` | country | 4 | 脚本效果 |
| `ONM_balance_of_power_wx_decline_20` | Effect | `ONM_scripted_effects.txt:977-981` | country | 1 | 脚本效果 |
| `ONM_balance_of_power_wx_up_10` | Effect | `ONM_scripted_effects.txt:982-985` | country | 1 | 脚本效果 |
| `ONM_balance_of_power_sl_up_5` | Effect | `ONM_scripted_effects.txt:986-989` | country | 0 | 脚本效果 |
| `ONM_balance_of_power_sl_up_10` | Effect | `ONM_scripted_effects.txt:990-993` | country | 5 | 脚本效果 |
| `ONM_balance_of_power_sl_up_15` | Effect | `ONM_scripted_effects.txt:994-997` | country | 1 | 脚本效果 |
| `ONM_balance_of_power_sl_up_20` | Effect | `ONM_scripted_effects.txt:998-1001` | country | 1 | 脚本效果 |
| `ONM_balance_of_power_sl_decline_10` | Effect | `ONM_scripted_effects.txt:1002-1005` | country | 1 | 脚本效果 |
| `onm_navy_ui_Initialization` | Effect | `ONM_scripted_effects.txt:1008-1027` | country / 数组:ONM.ONM_navy_ui_Sailor,ONM.ONM_navy_ui_roll_dice_2_Array | 1 | 黄金爪号 |
| `onm_navy_ui_reset_stage` | Effect | `ONM_scripted_effects.txt:1029-1048` | country / 入参:ONM.onm_navy_ui_phase_end_event_num / 数组:ONM.ONM_navy_ui_roll_dice_2_Array,ONM.ONM_navy_ui_roll_dice_Array | 16 | 每阶段开始都要手动设置难度和阶段，还要设置天气 |
| `onm_navy_ui_chance_calculate` | Effect | `ONM_scripted_effects.txt:1050-1062` | country | 2 | 脚本效果 |
| `onm_navy_ui_result_calculate` | Effect | `ONM_scripted_effects.txt:1064-1105` | country / 入参:ONM.onm_navy_ui_roll_dice / 数组:ONM.ONM_navy_ui_roll_dice_2_Array,ONM.ONM_navy_ui_roll_dice_result_Array | 1 | 脚本效果 |
| `onm_navy_ui_phase_end` | Effect | `ONM_scripted_effects.txt:1107-1133` | country / 入参:ONM.onm_navy_ui_phase_end_event_num | 2 | 脚本效果 |
| `onm_navy_ui_roll_dice` | Effect | `ONM_scripted_effects.txt:1135-1147` | country / 数组:ONM.ONM_navy_ui_roll_dice_Array,ONM.ONM_navy_ui_roll_dice_Index_Array | 1 | 脚本效果 |
| `onm_navy_ui_set_weather` | Effect | `ONM_scripted_effects.txt:1149-1224` | country | 1 | 在这之前先设定阶段和难度 |
| `onm_navy_ui_diff_add_1` | Effect | `ONM_scripted_effects.txt:1226-1230` | country | 3 | 脚本效果 |
| `onm_navy_ui_new_phase_start_diff0` | Effect | `ONM_scripted_effects.txt:1232-1236` | country | 12 | 脚本效果 |
| `onm_navy_ui_new_phase_start_diff1` | Effect | `ONM_scripted_effects.txt:1238-1242` | country | 1 | 脚本效果 |
| `onm_navy_ui_new_phase_start_diff2` | Effect | `ONM_scripted_effects.txt:1243-1247` | country | 1 | 脚本效果 |
| `onm_navy_ui_new_phase_start_diff3` | Effect | `ONM_scripted_effects.txt:1248-1252` | country | 1 | 脚本效果 |
| `onm_navy_ui_gain_treasure` | Effect | `ONM_scripted_effects.txt:1256-1268` | country | 8 | 脚本效果 |
| `onm_army_ui_Initialization` | Effect | `ONM_scripted_effects.txt:1272-1284` | country / 数组:onm_army_ui_array | 1 | 平安京陆军派系 |
| `onm_army_ui_set_1_0_to_lv_negative_1` | Effect | `ONM_scripted_effects.txt:1285-1294` | country | 1 | 脚本效果 |
| `onm_army_ui_set_1_0_to_lv_0` | Effect | `ONM_scripted_effects.txt:1295-1304` | country | 1 | 脚本效果 |
| `onm_army_ui_set_1_0_to_lv_1` | Effect | `ONM_scripted_effects.txt:1305-1314` | country | 2 | 脚本效果 |
| `onm_army_ui_set_1_0_to_lv_2` | Effect | `ONM_scripted_effects.txt:1315-1324` | country | 0 | 脚本效果 |
| `onm_army_ui_set_1_0_to_lv_3` | Effect | `ONM_scripted_effects.txt:1325-1334` | country | 1 | 脚本效果 |
| `onm_army_ui_set_2_0_to_lv_negative_1` | Effect | `ONM_scripted_effects.txt:1337-1346` | country | 0 | 脚本效果 |
| `onm_army_ui_set_2_0_to_lv_0` | Effect | `ONM_scripted_effects.txt:1347-1356` | country | 0 | 脚本效果 |
| `onm_army_ui_set_2_0_to_lv_1` | Effect | `ONM_scripted_effects.txt:1357-1366` | country | 1 | 脚本效果 |
| `onm_army_ui_set_2_0_to_lv_2` | Effect | `ONM_scripted_effects.txt:1367-1376` | country | 0 | 脚本效果 |
| `onm_army_ui_set_2_0_to_lv_3` | Effect | `ONM_scripted_effects.txt:1377-1386` | country | 0 | 脚本效果 |
| `onm_army_ui_set_3_0_to_lv_negative_1` | Effect | `ONM_scripted_effects.txt:1390-1399` | country | 0 | 脚本效果 |
| `onm_army_ui_set_3_0_to_lv_0` | Effect | `ONM_scripted_effects.txt:1400-1409` | country | 0 | 脚本效果 |
| `onm_army_ui_set_3_0_to_lv_1` | Effect | `ONM_scripted_effects.txt:1410-1419` | country | 0 | 脚本效果 |
| `onm_army_ui_set_3_0_to_lv_2` | Effect | `ONM_scripted_effects.txt:1420-1429` | country | 0 | 脚本效果 |
| `onm_army_ui_set_3_0_to_lv_3` | Effect | `ONM_scripted_effects.txt:1430-1439` | country | 1 | 脚本效果 |
| `onm_army_ui_1_1_lv_up` | Effect | `ONM_scripted_effects.txt:1443-1463` | country | 2 | 脚本效果 |
| `onm_army_ui_1_2_lv_up` | Effect | `ONM_scripted_effects.txt:1465-1485` | country | 2 | 脚本效果 |
| `onm_army_ui_1_3_lv_up` | Effect | `ONM_scripted_effects.txt:1487-1507` | country | 1 | 脚本效果 |
| `onm_army_ui_2_1_lv_up` | Effect | `ONM_scripted_effects.txt:1512-1532` | country | 2 | 脚本效果 |
| `onm_army_ui_2_2_lv_up` | Effect | `ONM_scripted_effects.txt:1534-1554` | country | 2 | 脚本效果 |
| `onm_army_ui_2_3_lv_up` | Effect | `ONM_scripted_effects.txt:1556-1576` | country | 1 | 脚本效果 |
| `onm_army_ui_3_1_lv_up` | Effect | `ONM_scripted_effects.txt:1580-1600` | country | 2 | 脚本效果 |
| `onm_trial_ceremony_Initialization` | Effect | `ONM_scripted_effects.txt:1605-1708` | country / 入参:ONM.onm_trial_ceremony_total_amount / 数组:ONM.onm_trial_ceremony_num,ONM.onm_trial_ceremony_num_jap | 1 | 审判仪式 |
| `onm_trial_ceremony_Initialization_remove_vin` | Effect | `ONM_scripted_effects.txt:1711-1817` | country / 入参:ONM.onm_trial_ceremony_total_amount / 数组:ONM.onm_trial_ceremony_num,ONM.onm_trial_ceremony_num_jap | 0 | 脚本效果 |
| `onm_trial_ceremony_ratio_progress_Calculate` | Effect | `ONM_scripted_effects.txt:1820-1886` | country / 入参:ONM.onm_trial_ceremony_state_id,ONM.onm_trial_ceremony_state_id_jap / 数组:ONM.onm_trial_ceremony_state_complete_id | 3 | 平安京 |

## OTT（奥斯曼帝国）

- **统计**：Triggers 0 条 / Effects 2 条 / 合计 2 条；**来源文件**：`Middle_East_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `DEBUG_OTT` | Effect | `Middle_East_scripted_effects.txt:1-11` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `OTT_invade_turkey` | Effect | `Middle_East_scripted_effects.txt:2135-2449` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 1119 1005 1122	4124 10056 11810 |

## PAL（卡兹戴尔）

- **统计**：Triggers 0 条 / Effects 8 条 / 合计 8 条；**来源文件**：`Middle_East_scripted_effects.txt`, `PAL_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `PAL_state_of_mind_improve` | Effect | `Middle_East_scripted_effects.txt:13-57` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `PAL_state_of_mind_reduce` | Effect | `Middle_East_scripted_effects.txt:59-103` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `PAL_remove_all_ideas` | Effect | `PAL_scripted_effects.txt:1-12` | country | 11 | 批量清除相关民族精神 |
| `PAL_Alleviate_Food_shortages` | Effect | `PAL_scripted_effects.txt:15-35` | country | 3 | 缓解粮食短缺 |
| `PAL_load_in_Blackjack` | Effect | `PAL_scripted_effects.txt:38-84` | country / 数组:PAL.PAL_RIS_Blackjack_hands_array,RIS.PAL_RIS_Blackjack_hands_array | 3 | 载入21点 |
| `PAL_Gacha_Blackjack` | Effect | `PAL_scripted_effects.txt:87-240` | country / 数组:ROOT.PAL_RIS_Blackjack_hands_array,global.PAL_RIS_Blackjack_array | 1 | 抽牌21点 |
| `PAL_settle_Blackjack` | Effect | `PAL_scripted_effects.txt:243-288` | country / 入参:PAL.RCIW_hands_total_point,RIS.RCIW_hands_total_point | 2 | 结算21点 |
| `PAL_compute_Kazdel_clique` | Effect | `PAL_scripted_effects.txt:291-354` | country | 56 | 卡兹戴尔派系计算 |

## PAM（莉兰迪亚王国）

- **统计**：Triggers 0 条 / Effects 5 条 / 合计 5 条；**来源文件**：`PAM_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `PAM_endwar_zdw` | Effect | `PAM_scripted_effects.txt:2-294` | country / 入参:PAM_ZDW_number | 2 | 随着时间推移逐渐减少的debuff |
| `pam_creat_unit_hg_lxly2` | Effect | `PAM_scripted_effects.txt:295-643` | country | 1 | 初始部队 |
| `pam_creat_unit_hg_lxly` | Effect | `PAM_scripted_effects.txt:645-896` | country | 1 | 初始部队 |
| `ZDW_creat_unit_wl` | Effect | `PAM_scripted_effects.txt:898-1408` | country | 5 | zdw增加的部队 |
| `PAM_bop_se` | Effect | `PAM_scripted_effects.txt:1411-3859` | country / 入参:PAM_yy_bop_max_limit,PAM_yy_bop_min_limit,pam_am | 1 | 检测权力平衡 |

## PAQ（阿德莱希帝国）

- **统计**：Triggers 5 条 / Effects 25 条 / 合计 30 条；**来源文件**：`PAQ_scripted_effects.txt`, `PAQ_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `paq_target_matches_filter` | Trigger | `PAQ_scripted_triggers.txt:2-32` | country / 入参:paq_target_filter | 8 | 目标大洲筛选 |
| `paq_zbx_has_unified_sa` | Trigger | `PAQ_scripted_triggers.txt:35-42` | country | 4 | 战败线南美统一 |
| `paq_5th_war_all_three_sides_are_ai` | Trigger | `PAQ_scripted_triggers.txt:45-57` | country | 11 | 第五次扩张战争AI判定 |
| `paq_is_other_south_american_country` | Trigger | `PAQ_scripted_triggers.txt:60-74` | country | 6 | 南美其他国家 |
| `paq_sa_not_busy_with_undead_war` | Trigger | `PAQ_scripted_triggers.txt:77-165` | country | 6 | 南美他国未处于亡灵战争 |
| `paq_jiangdiguanxi_yes` | Effect | `PAQ_scripted_effects.txt:1-67` | country | 4 | 脚本效果 |
| `paq_jiangdiguanxi_zz` | Effect | `PAQ_scripted_effects.txt:69-75` | country | 19 | 脚本效果 |
| `paq_jiangdiguanxi_gj` | Effect | `PAQ_scripted_effects.txt:77-83` | country | 16 | 脚本效果 |
| `paq_jiangdiguanxi_sy` | Effect | `PAQ_scripted_effects.txt:85-91` | country | 15 | 脚本效果 |
| `paq_jiangdiguanxi_cs` | Effect | `PAQ_scripted_effects.txt:93-99` | country | 16 | 脚本效果 |
| `paq_tishengguanxi_zz` | Effect | `PAQ_scripted_effects.txt:101-107` | country | 29 | 脚本效果 |
| `paq_tishengguanxi_gj` | Effect | `PAQ_scripted_effects.txt:109-115` | country | 43 | 脚本效果 |
| `paq_tishengguanxi_sy` | Effect | `PAQ_scripted_effects.txt:117-123` | country | 51 | 脚本效果 |
| `paq_tishengguanxi_cs` | Effect | `PAQ_scripted_effects.txt:125-131` | country | 31 | 脚本效果 |
| `paq_zbx_refresh_xxh_cd` | Effect | `PAQ_scripted_effects.txt:134-163` | country | 6 | 战败线：伟大游戏对应神明胜出时，立刻刷新对应神明所有邪恶显化CD |
| `paq_sy_update_duoluo` | Effect | `PAQ_scripted_effects.txt:166-210` | country / 入参:paq_sy_duoluo | 20 | 色欲线：更新莉娅堕落度(0~100)并同步五阶段平衡民族精神 |
| `paq_sy_corrupt_one_core_state` | Effect | `PAQ_scripted_effects.txt:213-230` | state | 21 | 色欲线：在当前目标国作用域的一个尚未被腐蚀的核心州散播混沌腐蚀 |
| `paq_zz_update_shixue` | Effect | `PAQ_scripted_effects.txt:233-262` | country / 入参:paq_zz_shixue | 13 | 战争线：更新嗜血度(0~100)并同步四阶段血祭民族精神 |
| `paq_zz_ensure_xuejun_template` | Effect | `PAQ_scripted_effects.txt:265-292` | country | 3 | 战争线：确保恐虐血军精锐模板已创建（印记改由部队勋章 PAQ_medal_war 提供） |
| `paq_gj_ensure_mojun_template` | Effect | `PAQ_scripted_effects.txt:295-319` | country | 2 | 诡计线：确保万变魔君亲卫模板已创建（4师精锐，完美契合大鸟将领4师上限） |
| `paq_gj_south_america_collapse` | Effect | `PAQ_scripted_effects.txt:322-440` | country | 1 | 诡计线：格蕾清醒反抗成功 -> 全南美老TAG原地炸出并围攻PAQ + 致命必输崩溃debuff |
| `paq_gj_complete_unification` | Effect | `PAQ_scripted_effects.txt:443-527` | country | 1 | 诡计线：反抗失败/放弃 -> 彻底疯狂沦为赠予诡计之主并完成南美统一 |
| `paq_cs_ensure_yijun_template` | Effect | `PAQ_scripted_effects.txt:530-557` | country | 1 | 长生线：确保长生不朽疫军精锐模板已创建（印记改由部队勋章 PAQ_medal_longevity 提供） |
| `paq_sy_ensure_shengwei_template` | Effect | `PAQ_scripted_effects.txt:560-587` | country | 1 | 色欲线：确保色欲混沌勇士精锐模板只创建一次（不重复堆叠锁定编制） |
| `paq_grant_medal_war_2` | Effect | `PAQ_scripted_effects.txt:590-603` | country | 4 | 动态给2支混沌精锐师颁发对应四神印记勋章（国家作用域 every_country_division，稳妥生效） |
| `paq_grant_medal_deception_2` | Effect | `PAQ_scripted_effects.txt:604-617` | country | 2 | 脚本效果 |
| `paq_grant_medal_lust_2` | Effect | `PAQ_scripted_effects.txt:618-631` | country | 1 | 脚本效果 |
| `paq_grant_medal_longevity_2` | Effect | `PAQ_scripted_effects.txt:632-645` | country | 1 | 脚本效果 |
| `paq_cycle_target_filter_effect` | Effect | `PAQ_scripted_effects.txt:648-656` | country / 入参:paq_target_filter | 3 | 循环切换决议国家目标大洲筛选器（0->1->2->3->4->5->0） |
| `paq_debug_clear_zbx_routes` | Effect | `PAQ_scripted_effects.txt:659-682` | country | 4 | DEBUG：清理四条战败线互斥状态，便于一键无缝切换测试 |

## PAU（莉兰迪亚军团）

- **统计**：Triggers 32 条 / Effects 146 条 / 合计 178 条；**来源文件**：`PAU_baiye_mailbox_effects.txt`, `PAU_scripted_triggers.txt`, `PAU_system_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `PAU_reform_desk_unlocked` | Trigger | `PAU_scripted_triggers.txt:2-17` | country | 21 | 改革事务解锁 |
| `PAU_xfxy_reform_visible` | Trigger | `PAU_scripted_triggers.txt:20-28` | country / 入参:PAU_xfxy_eco,PAU_xfxy_mil | 14 | 晓枫入队或晓枫雪伊改革分支解锁后才显示页签（防前期剧透） |
| `PAU_xy_reform_visible` | Trigger | `PAU_scripted_triggers.txt:31-40` | country / 入参:PAU_xiaoyao_eco,PAU_xiaoyao_mil | 18 | 小遥入队或小遥改革分支解锁后才显示页签（防极早期剧透） |
| `PAU_no_mil_reform_in_progress` | Trigger | `PAU_scripted_triggers.txt:43-54` | country / 入参:PAU_timer_axia_armor,PAU_timer_axia_medics,PAU_timer_axia_recon | 5 | 当前无正在推行的军事改革 |
| `PAU_no_eco_reform_in_progress` | Trigger | `PAU_scripted_triggers.txt:57-68` | country / 入参:PAU_timer_axia_granary,PAU_timer_axia_trade,PAU_timer_axia_workshop | 5 | 当前无正在推行的经济改革 |
| `PAU_has_actionable_mil_axia` | Trigger | `PAU_scripted_triggers.txt:71-80` | country / 入参:PAU_axia_mil,PAU_cnt_axia_armor,PAU_cnt_axia_medics | 2 | 分项可推行改革提案检测（供案头页签与负责人红点精准提醒） |
| `PAU_has_actionable_mil_xfxy` | Trigger | `PAU_scripted_triggers.txt:82-91` | country / 入参:PAU_cnt_xfxy_command,PAU_cnt_xfxy_signal,PAU_cnt_xfxy_winter | 2 | 条件判定 |
| `PAU_has_actionable_mil_xy` | Trigger | `PAU_scripted_triggers.txt:93-102` | country / 入参:PAU_cnt_xy_expedition,PAU_cnt_xy_landing,PAU_cnt_xy_navy | 2 | 条件判定 |
| `PAU_has_actionable_eco_axia` | Trigger | `PAU_scripted_triggers.txt:104-112` | country / 入参:PAU_axia_eco,PAU_cnt_axia_granary,PAU_cnt_axia_trade | 2 | 条件判定 |
| `PAU_has_actionable_eco_xfxy` | Trigger | `PAU_scripted_triggers.txt:114-124` | country / 入参:PAU_cnt_xfxy_audit,PAU_cnt_xfxy_currency,PAU_cnt_xfxy_procurement | 2 | 条件判定 |
| `PAU_has_actionable_eco_xy` | Trigger | `PAU_scripted_triggers.txt:126-135` | country / 入参:PAU_cnt_xy_food,PAU_cnt_xy_land,PAU_cnt_xy_market | 2 | 条件判定 |
| `PAU_has_actionable_mil` | Trigger | `PAU_scripted_triggers.txt:137-150` | country / 入参:PAU_axia_mil,PAU_xfxy_mil,PAU_xiaoyao_mil | 6 | 条件判定 |
| `PAU_has_actionable_eco` | Trigger | `PAU_scripted_triggers.txt:152-165` | country / 入参:PAU_axia_eco,PAU_xfxy_eco,PAU_xiaoyao_eco | 6 | 条件判定 |
| `PAU_has_actionable_reform_card` | Trigger | `PAU_scripted_triggers.txt:168-190` | country / 入参:PAU_axia_eco,PAU_axia_mil,PAU_xfxy_eco | 3 | 存在可推行改革提案（先做O(1)政治点与提案点变量短路，避免顶栏每帧重复扫描国策数组） |
| `PAU_has_active_deadair_threat` | Trigger | `PAU_scripted_triggers.txt:193-196` | country | 8 | 死气边缘着色器触发 |
| `PAU_is_deadair_stage2` | Trigger | `PAU_scripted_triggers.txt:199-208` | country | 2 | 深层死气着色器触发 |
| `PAU_auto_can_spend_pp_10` | Trigger | `PAU_scripted_triggers.txt:211-217` | country / 入参:PAU_auto_pp_reserve | 3 | 自动托管政治点保留线检查 |
| `PAU_auto_can_spend_pp_15` | Trigger | `PAU_scripted_triggers.txt:219-225` | country / 入参:PAU_auto_pp_reserve | 40 | 条件判定 |
| `PAU_auto_can_spend_pp_20` | Trigger | `PAU_scripted_triggers.txt:227-233` | country / 入参:PAU_auto_pp_reserve | 2 | 条件判定 |
| `PAU_auto_can_spend_pp_25` | Trigger | `PAU_scripted_triggers.txt:235-241` | country / 入参:PAU_auto_pp_reserve | 13 | 条件判定 |
| `PAU_auto_can_spend_pp_30` | Trigger | `PAU_scripted_triggers.txt:243-249` | country / 入参:PAU_auto_pp_reserve | 1 | 条件判定 |
| `PAU_auto_can_spend_pp_40` | Trigger | `PAU_scripted_triggers.txt:251-257` | country / 入参:PAU_auto_pp_reserve | 1 | 条件判定 |
| `PAU_auto_can_spend_pp_75` | Trigger | `PAU_scripted_triggers.txt:259-265` | country / 入参:PAU_auto_pp_reserve | 0 | 条件判定 |
| `PAU_council_has_ready_action` | Trigger | `PAU_scripted_triggers.txt:268-297` | country / 入参:PAU_council_members_array / 数组:PAU_council_members_array | 1 | 议事厅可操作红点检查 |
| `PAU_can_batch_brigade` | Trigger | `PAU_scripted_triggers.txt:300-316` | country / 数组:PAU_council_members_array | 2 | 战时批量志愿支队检查 |
| `PAU_has_any_wartime_factory_pact` | Trigger | `PAU_scripted_triggers.txt:319-405` | country | 40 | 持有战时产线协作 |
| `PAU_can_batch_factory` | Trigger | `PAU_scripted_triggers.txt:408-427` | country / 数组:PAU_council_members_array | 2 | 战时批量产线互助检查 |
| `PAU_can_cast_or_change_doctrine_vote` | Trigger | `PAU_scripted_triggers.txt:430-445` | country / 入参:PAU_member_voted_option,PAU_vote_ui_selected_opt | 3 | 表决期可投票或改投检查 |
| `PAU_has_lobbyable_voter` | Trigger | `PAU_scripted_triggers.txt:448-471` | country / 入参:PAU_member_voted_option | 4 | 表决期存在可游说改投对象 |
| `PAU_has_any_unlocked_auto_ops` | Trigger | `PAU_scripted_triggers.txt:474-499` | country / 入参:PAU_built_dams_count,PAU_harbor_dev | 4 | 已解锁托管项检查 |
| `PAU_has_baiye_gear_deficit` | Trigger | `PAU_scripted_triggers.txt:502-510` | country | 1 | 制式装备赤字检查 |
| `PAU_is_sakura_homeland_state` | Trigger | `PAU_scripted_triggers.txt:513-559` | state | 5 | 樱花本土核心州判定 |
| `PAU_baiye_play_hint_voice` | Effect | `PAU_baiye_mailbox_effects.txt:4-19` | country | 19 | 提示语音 |
| `PAU_baiye_play_click_voice` | Effect | `PAU_baiye_mailbox_effects.txt:22-33` | country | 3 | 点击语音 |
| `PAU_sync_mail_count` | Effect | `PAU_baiye_mailbox_effects.txt:36-43` | country / 入参:PAU_mail_count | 4 | 同步计数 |
| `PAU_fire_mail_event_by_id` | Effect | `PAU_baiye_mailbox_effects.txt:46-205` | country / 入参:pau_mail_id | 3 | 按号弹事件 |
| `PAU_check_mail_already_fired` | Effect | `PAU_baiye_mailbox_effects.txt:208-428` | country / 入参:pau_mail_id | 1 | 单次防重检查 |
| `PAU_mail_set_rem_by_id` | Effect | `PAU_baiye_mailbox_effects.txt:431-560` | country / 入参:pau_mail_id | 1 | 设倒计时 |
| `PAU_mail_clear_rem_by_id` | Effect | `PAU_baiye_mailbox_effects.txt:563-692` | country / 入参:pau_mail_id | 2 | 清倒计时 |
| `PAU_enqueue_mail` | Effect | `PAU_baiye_mailbox_effects.txt:695-727` | country / 入参:PAU_baiye_pet_bubble_timer,temp_pau_mail_already_fired / 数组:PAU_mail_queue | 64 | 入箱 |
| `PAU_enqueue_mail_delayed` | Effect | `PAU_baiye_mailbox_effects.txt:730-966` | country / 入参:PAU_mail_wait_1,PAU_mail_wait_10,PAU_mail_wait_11 | 5 | 延迟入箱 |
| `PAU_deliver_mail_by_id` | Effect | `PAU_baiye_mailbox_effects.txt:969-974` | country / 数组:PAU_mail_queue | 32 | 出队送达 |
| `PAU_open_mail_by_id` | Effect | `PAU_baiye_mailbox_effects.txt:977-985` | country / 数组:PAU_mail_queue | 1 | 拆阅 |
| `PAU_baiye_mailbox_daily_tick` | Effect | `PAU_baiye_mailbox_effects.txt:988-1933` | country / 入参:PAU_mail_queue,PAU_mail_rem_1,PAU_mail_rem_10 / 数组:PAU_mail_queue | 1 | 每日巡检 |
| `PAU_debug_fill_sample_mails` | Effect | `PAU_baiye_mailbox_effects.txt:1936-1967` | country / 入参:PAU_mail_count | 0 | 调试塞信 |
| `PAU_news_south_america` | Effect | `PAU_system_effects.txt:2-7` | country | 1 | PAU系统效果 |
| `PAU_end_settlement` | Effect | `PAU_system_effects.txt:9-25` | country | 1 | 脚本效果 |
| `PAU_sync_desk_plum_frame` | Effect | `PAU_system_effects.txt:27-56` | country / 入参:PAU_eco_reform_progress,PAU_mil_reform_progress | 7 | 脚本效果 |
| `PAU_sync_reform_durations` | Effect | `PAU_system_effects.txt:59-72` | country / 入参:PAU_eco_focus_reduced_days,PAU_mil_focus_reduced_days | 76 | 同步改革所需时间 |
| `PAU_sync_reform_stamp_frames` | Effect | `PAU_system_effects.txt:75-136` | country | 3 | 印槽帧号同步 |
| `PAU_trigger_desk_stamp_burst` | Effect | `PAU_system_effects.txt:138-148` | country | 45 | 脚本效果 |
| `PAU_trigger_nb_stamp_burst` | Effect | `PAU_system_effects.txt:150-159` | country | 17 | 脚本效果 |
| `PAU_refresh_mil_reform_tiers` | Effect | `PAU_system_effects.txt:161-315` | country / 入参:PAU_axia_eco,PAU_axia_mil,PAU_mil_reform_progress | 40 | 脚本效果 |
| `PAU_refresh_eco_reform_tiers` | Effect | `PAU_system_effects.txt:317-450` | country / 入参:PAU_axia_eco,PAU_axia_mil,PAU_built_dams_count | 45 | 脚本效果 |
| `PAU_refresh_harbor_spillover_states` | Effect | `PAU_system_effects.txt:451-491` | country / 入参:PAU_harbor_dev | 7 | 避风港发展度=每次扩建+1，上限6 |
| `PAU_ensure_mercenary_ship_variants` | Effect | `PAU_system_effects.txt:494-558` | country | 6 | 雇佣与军港共用舰船变体初始化 |
| `PAU_ensure_escort_carrier_variant` | Effect | `PAU_system_effects.txt:561-606` | country | 1 | 商船改装护航航母变体初始化 |
| `PAU_pull_into_white_night_faction` | Effect | `PAU_system_effects.txt:608-673` | country | 3 | 脚本效果 |
| `PAU_update_coop_stage_cap` | Effect | `PAU_system_effects.txt:677-691` | country / 入参:PAU_south_america_development | 4 | 刷新合作小组阶段上限 |
| `PAU_sync_south_america_all` | Effect | `PAU_system_effects.txt:694-790` | country / 入参:PAU_south_america_development,pau_unity_casualty_trickleback,pau_unity_cic_construction_boost | 1 | 同步联合协同度与共识 |
| `PAU_refresh_council_members` | Effect | `PAU_system_effects.txt:793-796` | country | 34 | 刷新白夜同盟联席议事厅成员列表与进度条帧数 |
| `PAU_build_council_roster` | Effect | `PAU_system_effects.txt:799-833` | country / 数组:PAU_council_roster_array | 2 | 收集白夜同盟成员花名册 |
| `PAU_apply_council_members_from_roster` | Effect | `PAU_system_effects.txt:836-899` | country / 入参:PAU_council_members_array,PAU_council_selected_member,PAU_south_america_development / 数组:PAU.PAU_council_roster_array,PAU_council_members_array | 3 | 从成员花名册同步当前国议事厅列表 |
| `PAU_refresh_council_batch_previews` | Effect | `PAU_system_effects.txt:902-1040` | country / 入参:PAU_auto_pp_reserve,PAU_batch_brigade_eligible,PAU_batch_brigade_targets / 数组:PAU_batch_brigade_eligible,PAU_batch_brigade_preview_arr | 5 | 刷新全盟批量请求目标预览 |
| `PAU_refresh_south_america_development` | Effect | `PAU_system_effects.txt:1043-1121` | country / 入参:PAU_south_america_development / 数组:PAU_council_roster_array | 28 | 脚本效果 |
| `PAU_clear_dev_program_ideas` | Effect | `PAU_system_effects.txt:1124-1149` | country | 7 | 清除轮值精神 |
| `PAU_distribute_dev_program_idea_from_scope` | Effect | `PAU_system_effects.txt:1152-1389` | country | 7 | 分发轮值精神 |
| `PAU_recover_dev_program_loop` | Effect | `PAU_system_effects.txt:1392-1471` | country / 入参:PAU.PAU_dev_program_current_leader,PAU_dev_program_current_leader | 6 | 切换阵营保持联合发展计划 |
| `PAU_advance_baiye_story` | Effect | `PAU_system_effects.txt:1473-1478` | country / 入参:PAU_baiye_patrol_count,PAU_baiye_story_stage | 2 | 白夜巡游计数=每巡游一个州+1 |
| `PAU_check_baiye_story_progression` | Effect | `PAU_system_effects.txt:1480-1595` | country / 入参:PAU_baiye_patrol_count,PAU_baiye_story_stage | 8 | 脚本效果 |
| `PAU_reset_current_reform_branch` | Effect | `PAU_system_effects.txt:1598-1762` | country / 入参:PAU_gui_mode | 1 | 消耗重置次数重置当前所选改革分支 |
| `PAU_daily_reform_tick` | Effect | `PAU_system_effects.txt:1765-2443` | country / 入参:PAU_cnt_axia_armor,PAU_cnt_axia_granary,PAU_cnt_axia_medics | 1 | PAU每日改革进度结算 |
| `PAU_sync_reform_alert_cache` | Effect | `PAU_system_effects.txt:2446-2454` | country | 12 | 刷新改革红点缓存 |
| `PAU_record_pre_mercenary_wars` | Effect | `PAU_system_effects.txt:2456-2477` | country / 数组:PAU_contract_enemies,PAU_pre_contract_enemies | 3 | 雇佣系统：记录既有敌国 |
| `PAU_record_mercenary_enemy` | Effect | `PAU_system_effects.txt:2480-2532` | country / 入参:PAU.PAU_loan_provider,PAU_loan_provider / 数组:PAU.PAU_contract_enemies | 5 | 雇佣系统：登记雇佣目标敌国 |
| `PAU_sync_contract_enemies` | Effect | `PAU_system_effects.txt:2534-2589` | country / 入参:PAU.PAU_loan_provider,PAU_loan_provider / 数组:PAU.PAU_contract_enemies,PAU.PAU_pre_contract_enemies | 3 | 雇佣系统：补录中途参战敌国 |
| `PAU_mercenary_retreat_peace` | Effect | `PAU_system_effects.txt:2592-2751` | country / 入参:PAU.PAU_loan_provider,PAU_loan_provider / 数组:PAU.PAU_contract_enemies,PREV.PAU_pre_contract_enemies | 5 | 雇佣系统：撤军白和雇佣敌国 |
| `PAU_revoke_mercenary_military_access` | Effect | `PAU_system_effects.txt:2755-2811` | country / 入参:PAU.PAU_loan_provider,PAU_loan_provider / 数组:PAU.PAU_mercenary_access_partners | 9 | 雇佣系统：取消双方军事通行权 |
| `PAU_clear_mercenary_tracking` | Effect | `PAU_system_effects.txt:2814-2832` | country / 入参:PAU_pre_contract_enemies / 数组:PAU_contract_enemies,PAU_mercenary_access_partners | 9 | 雇佣系统：清理合同追踪数据 |
| `PAU_reduce_mil_focus_cost_step` | Effect | `PAU_system_effects.txt:2833-2866` | country / 入参:PAU_mil_focus_reduced_days | 32 | 脚本效果 |
| `PAU_check_baiye_byq_credit_bonus` | Effect | `PAU_system_effects.txt:2868-2934` | country / 入参:PAU_baiye_patrol_count | 3 | 白夜巡游与白夜券联动 |
| `PAU_check_baiye_snack_overflow` | Effect | `PAU_system_effects.txt:2937-2950` | country / 入参:PAU_baiye_snack_count | 4 | 投喂计数器溢出检查 |
| `PAU_reduce_eco_focus_cost_step` | Effect | `PAU_system_effects.txt:2951-2984` | country / 入参:PAU_eco_focus_reduced_days | 41 | 脚本效果 |
| `PAU_sync_active_ally_pre_contract_wars` | Effect | `PAU_system_effects.txt:2986-3125` | country / 入参:PAU.PAU_loan_provider,PAU_loan_provider / 数组:PAU.PAU_contract_enemies,PAU.PAU_pre_contract_enemies | 3 | 雇佣系统：同步新增非合同敌国 |
| `PAU_refresh_targeted_spirit_visibility` | Effect | `PAU_system_effects.txt:3128-3268` | country | 5 | 隐藏已击败国家的特攻修正 |
| `PAU_apply_baiye_form_portraits` | Effect | `PAU_system_effects.txt:3272-3351` | country | 5 | 白夜决议栏GUI变量同步 |
| `PAU_toggle_baiye_human_form` | Effect | `PAU_system_effects.txt:3354-3367` | country | 4 | 切换白夜形态 |
| `PAU_sync_baiye_gui_vars` | Effect | `PAU_system_effects.txt:3369-3513` | country / 入参:PAU_baiye_patrol_count,PAU_baiye_story_stage,PAU_baiye_total_progress | 13 | 刷新自定义 GUI 界面状态/图标帧 |
| `PAU_daily_baiye_tick` | Effect | `PAU_system_effects.txt:3515-3802` | country / 入参:PAU_baiye_body_state,PAU_baiye_flare_active,PAU_baiye_flare_cooldown | 1 | 脚本效果 |
| `PAU_try_fire_grail_war_news` | Effect | `PAU_system_effects.txt:3804-3824` | country | 4 | 脚本效果 |
| `PAU_refresh_focus_storybook` | Effect | `PAU_system_effects.txt:3827-4051` | country / 入参:PAU_book_album_stage,PAU_book_view_mode,PAU_sb_tmp | 6 | 刷新国策树背景进度 |
| `PAU_sync_zdw_decay_vars` | Effect | `PAU_system_effects.txt:4056-4098` | country | 4 | 同步索拉娜反噬退潮数值 |
| `PAU_tick_zdw_decay_daily` | Effect | `PAU_system_effects.txt:4101-4116` | country / 入参:ZDW_decay_progress | 1 | 每日推进索拉娜反噬退潮 |
| `PAU_refresh_liberation_surge_vars` | Effect | `PAU_system_effects.txt:4119-4141` | country | 3 | 刷新白夜解放浪潮修正 |
| `PAU_ensure_militia_template` | Effect | `PAU_system_effects.txt:4144-4163` | country | 4 | 创建白夜民兵编制 |
| `PAU_ensure_vanguard_template` | Effect | `PAU_system_effects.txt:4166-4190` | country | 2 | 创建白夜抢滩突击旅编制 |
| `PAU_grant_vanguard_armor_cache` | Effect | `PAU_system_effects.txt:4193-4241` | country | 2 | 发放轻装甲补给 |
| `PAU_try_start_best_mil_reform` | Effect | `PAU_system_effects.txt:4244-4485` | country / 入参:PAU_axia_mil,PAU_cnt_axia_armor,PAU_cnt_axia_medics | 4 | 军事自动改革 |
| `PAU_try_start_best_eco_reform` | Effect | `PAU_system_effects.txt:4488-4884` | country / 入参:PAU_axia_eco,PAU_cnt_axia_granary,PAU_cnt_axia_trade | 4 | 经济自动改革 |
| `PAU_run_optimal_reform_step` | Effect | `PAU_system_effects.txt:4887-4947` | country / 入参:temp_pau_auto_manual_click | 2 | 自动改革调度 |
| `PAU_ai_weekly_auto_reform` | Effect | `PAU_system_effects.txt:4950-4976` | country / 入参:PAU_eco_reform_progress,PAU_mil_reform_progress | 1 | AI每周改革 |
| `PAU_sync_allies_overseas_coop` | Effect | `PAU_system_effects.txt:4979-5086` | country | 3 | 盟友远洋同步 |
| `PAU_spawn_579_homecoming_fx` | Effect | `PAU_system_effects.txt:5089-5204` | country / 入参:global.PAU_579_sl_count | 1 | 风暴抢滩炮火与探照灯特效 |
| `PAU_clear_579_homecoming_fx` | Effect | `PAU_system_effects.txt:5207-5258` | country / 入参:global.PAU_579_sl_count | 4 | PAU579归航特效回收 |
| `PAU_spawn_militia_searchlight_in_this_state` | Effect | `PAU_system_effects.txt:5261-5315` | country / 入参:global.PAU_extra_sl_cursor | 3 | 白夜民兵起义州探照灯 |
| `PAU_clear_militia_extra_searchlights` | Effect | `PAU_system_effects.txt:5318-5329` | country | 3 | 白夜民兵额外探照灯回收 |
| `PAU_notify_baiye_reform_complete` | Effect | `PAU_system_effects.txt:5332-5346` | country / 数组:adorable_heart_prompt_alert_operations | 20 | 改革完成弹窗 |
| `PAU_run_optimal_mil_reform_step` | Effect | `PAU_system_effects.txt:5349-5363` | country / 入参:temp_pau_auto_manual_click | 2 | 单独军事自动改革单步推进 |
| `PAU_run_optimal_eco_reform_step` | Effect | `PAU_system_effects.txt:5366-5380` | country / 入参:temp_pau_auto_manual_click | 2 | 单独经济自动改革单步推进 |
| `PAU_try_start_item_axia_recon` | Effect | `PAU_system_effects.txt:5382-5405` | country / 入参:PAU_axia_mil,PAU_cnt_axia_recon,PAU_timer_axia_recon | 2 | 脚本效果 |
| `PAU_try_start_item_axia_supply` | Effect | `PAU_system_effects.txt:5407-5430` | country / 入参:PAU_axia_mil,PAU_cnt_axia_supply,PAU_timer_axia_supply | 2 | 脚本效果 |
| `PAU_try_start_item_axia_medics` | Effect | `PAU_system_effects.txt:5432-5455` | country / 入参:PAU_axia_mil,PAU_cnt_axia_medics,PAU_timer_axia_medics | 2 | 脚本效果 |
| `PAU_try_start_item_axia_armor` | Effect | `PAU_system_effects.txt:5457-5480` | country / 入参:PAU_axia_mil,PAU_cnt_axia_armor,PAU_timer_axia_armor | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_command` | Effect | `PAU_system_effects.txt:5482-5505` | country / 入参:PAU_cnt_xfxy_command,PAU_timer_xfxy_command,PAU_xfxy_mil | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_signal` | Effect | `PAU_system_effects.txt:5507-5530` | country / 入参:PAU_cnt_xfxy_signal,PAU_timer_xfxy_signal,PAU_xfxy_mil | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_joint_defense` | Effect | `PAU_system_effects.txt:5532-5555` | country / 入参:PAU_cnt_xfxy_winter,PAU_timer_xfxy_joint_defense,PAU_xfxy_mil | 2 | 脚本效果 |
| `PAU_try_start_item_xy_navy` | Effect | `PAU_system_effects.txt:5557-5580` | country / 入参:PAU_cnt_xy_navy,PAU_timer_xy_navy,PAU_xiaoyao_mil | 2 | 脚本效果 |
| `PAU_try_start_item_xy_landing` | Effect | `PAU_system_effects.txt:5582-5605` | country / 入参:PAU_cnt_xy_landing,PAU_timer_xy_landing,PAU_xiaoyao_mil | 2 | 脚本效果 |
| `PAU_try_start_item_xy_expedition` | Effect | `PAU_system_effects.txt:5607-5630` | country / 入参:PAU_cnt_xy_expedition,PAU_timer_xy_expedition,PAU_xiaoyao_mil | 2 | 脚本效果 |
| `PAU_try_start_item_axia_granary` | Effect | `PAU_system_effects.txt:5632-5655` | country / 入参:PAU_axia_eco,PAU_cnt_axia_granary,PAU_timer_axia_granary | 2 | 脚本效果 |
| `PAU_try_start_item_axia_workshop` | Effect | `PAU_system_effects.txt:5657-5680` | country / 入参:PAU_axia_eco,PAU_cnt_axia_workshop,PAU_timer_axia_workshop | 2 | 脚本效果 |
| `PAU_try_start_item_axia_trade` | Effect | `PAU_system_effects.txt:5682-5705` | country / 入参:PAU_axia_eco,PAU_cnt_axia_trade,PAU_timer_axia_trade | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_audit` | Effect | `PAU_system_effects.txt:5707-5730` | country / 入参:PAU_cnt_xfxy_audit,PAU_timer_xfxy_audit,PAU_xfxy_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_wages` | Effect | `PAU_system_effects.txt:5732-5755` | country / 入参:PAU_cnt_xfxy_wages,PAU_timer_xfxy_wages,PAU_xfxy_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_currency` | Effect | `PAU_system_effects.txt:5757-5780` | country / 入参:PAU_cnt_xfxy_currency,PAU_timer_xfxy_currency,PAU_xfxy_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xfxy_procurement` | Effect | `PAU_system_effects.txt:5782-5805` | country / 入参:PAU_cnt_xfxy_procurement,PAU_timer_xfxy_procurement,PAU_xfxy_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xy_market` | Effect | `PAU_system_effects.txt:5807-5830` | country / 入参:PAU_cnt_xy_market,PAU_timer_xy_market,PAU_xiaoyao_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xy_land` | Effect | `PAU_system_effects.txt:5832-5855` | country / 入参:PAU_cnt_xy_land,PAU_timer_xy_land,PAU_xiaoyao_eco | 2 | 脚本效果 |
| `PAU_try_start_item_xy_food` | Effect | `PAU_system_effects.txt:5857-5880` | country / 入参:PAU_cnt_xy_food,PAU_timer_xy_food,PAU_xiaoyao_eco | 2 | 脚本效果 |
| `PAU_run_pinned_item_reforms` | Effect | `PAU_system_effects.txt:5883-5904` | country | 1 | 每日巡检所有已勾选的单项自动改革 |
| `PAU_create_best_dandelion_base_variant` | Effect | `PAU_system_effects.txt:5907-6207` | country | 3 | 蒲公英空投轻坦变体 |
| `PAU_try_grant_white_night_cannon_refit` | Effect | `PAU_system_effects.txt:6209-6227` | country | 0 | 脚本效果 |
| `PAU_grant_100_dandelion_tanks` | Effect | `PAU_system_effects.txt:6229-6285` | country | 1 | 脚本效果 |
| `PAU_grant_150_dandelion_refit_tanks` | Effect | `PAU_system_effects.txt:6287-6315` | country | 0 | 脚本效果 |
| `PAU_upgrade_dandelion_cannon_variant` | Effect | `PAU_system_effects.txt:6318-6328` | country | 4 | 空降主炮升级设计减免 |
| `PAU_spawn_allied_joint_brigades` | Effect | `PAU_system_effects.txt:6331-6427` | country / 入参:PAU_ally_non_core_atk_bonus,PAU_ally_sf_cap_bonus | 2 | 整编同盟混成志愿支队 |
| `PAU_refund_and_clear_joint_brigade_sender` | Effect | `PAU_system_effects.txt:6432-6451` | country / 入参:PAU_brigade_sent_manpower | 2 | 退还同盟志愿支队派遣国人力并清理状态 |
| `PAU_disband_allied_joint_brigades_postwar` | Effect | `PAU_system_effects.txt:6453-6501` | country / 入参:PAU_brigade_requester | 3 | 脚本效果 |
| `PAU_apply_wartime_factory_pact_from_sender` | Effect | `PAU_system_effects.txt:6504-6852` | country / 数组:PAU_factory_lenders_array | 1 | 授予战时产线协作 |
| `PAU_reconcile_wartime_factory_pacts` | Effect | `PAU_system_effects.txt:6855-7039` | country / 入参:PAU_factory_lenders_array,PAU_factory_lent_to / 数组:PAU_factory_lenders_array,PAU_factory_lenders_temp_arr | 7 | 战时产线台账对账 |
| `PAU_remove_all_wartime_factory_pacts` | Effect | `PAU_system_effects.txt:7042-7126` | country | 2 | 移除全部战时产线借出精神 |
| `PAU_eval_single_country_doctrine_vote` | Effect | `PAU_system_effects.txt:7129-7514` | country / 入参:PAU_session_hot_opt_a,PAU_session_hot_opt_b,PAU_session_init_opt | 6 | 联合参谋学说评议会：单国智能评估8大提案得分并决定本国投票方向（THIS作用域） |
| `PAU_calc_smart_doctrine_votes` | Effect | `PAU_system_effects.txt:7517-7655` | country / 入参:PAU_member_voted_option,PAU_vote_opt_2,PAU_vote_opt_3 / 数组:global.PAU_vote_opt_1_voters,global.PAU_vote_opt_2_voters | 1 | 评议会统计盟友投票 |
| `PAU_update_selected_vote_prediction` | Effect | `PAU_system_effects.txt:7658-7741` | country / 入参:PAU_leading_doctrine_opt,PAU_leading_vote_count,PAU_member_voted_option | 10 | 联合参谋学说评议会：根据当前GUI选中卡片（PAU_vote_ui_selected_opt）实时计算我方投出后该提案是否胜出 |
| `PAU_open_doctrine_vote_gui_effect` | Effect | `PAU_system_effects.txt:7744-7886` | country / 入参:PAU_last_vote_weight,PAU_member_voted_option,PAU_vote_ui_selected_opt / 数组:global.PAU_vote_opt_1_voters,global.PAU_vote_opt_2_voters | 1 | 打开评议会投票窗口 |
| `PAU_recount_doctrine_votes` | Effect | `PAU_system_effects.txt:7889-8014` | country / 入参:PAU_member_voted_option,PAU_vote_opt_1,PAU_vote_opt_2 / 数组:global.PAU_vote_opt_1_voters,global.PAU_vote_opt_2_voters | 6 | 实时重算公开选票与选民阵列 |
| `PAU_start_doctrine_vote_session` | Effect | `PAU_system_effects.txt:8017-8088` | country | 1 | 发起10日议会表决会期 |
| `PAU_advance_doctrine_vote_session_day` | Effect | `PAU_system_effects.txt:8091-8147` | country / 入参:PAU_session_pending_ai_count,PAU_vote_session_days | 1 | 每日推进表决会期与AI分批表态 |
| `PAU_lobby_swing_doctrine_vote` | Effect | `PAU_system_effects.txt:8150-8236` | country / 入参:PAU_member_voted_option | 1 | 会期游说拉票 |
| `PAU_finalize_doctrine_vote_session` | Effect | `PAU_system_effects.txt:8239-8284` | country / 入参:PAU_leading_doctrine_opt,PAU_south_america_development | 1 | 会期截止统一唱票颁布 |
| `PAU_resolve_joint_doctrine_vote` | Effect | `PAU_system_effects.txt:8287-8418` | country / 入参:PAU_member_voted_option,PAU_vote_opt_2,PAU_vote_opt_3 / 数组:global.PAU_vote_opt_1_voters,global.PAU_vote_opt_2_voters | 1 | 评议会唱票与颁布决议 |
| `PAU_apply_winning_doctrine_rewards` | Effect | `PAU_system_effects.txt:8421-8636` | country / 入参:PAU_vote_session_initiator,PAU_winning_doctrine_opt | 2 | 颁布胜出纲要奖励 |
| `PAU_apply_voter_outcome_bonus` | Effect | `PAU_system_effects.txt:8639-8694` | country / 入参:PAU_member_voted_option,PAU_south_america_development | 2 | 单国结算表决胜负附加奖励 |
| `PAU_council_start_coop_effect` | Effect | `PAU_system_effects.txt:8697-8715` | country / 入参:PAU_council_selected_member | 1 | 议事厅派出合作小组 |
| `PAU_council_finish_coop_effect` | Effect | `PAU_system_effects.txt:8718-8782` | country / 入参:PAU_coop_target_var,PAU_south_america_development | 1 | 议事厅合作小组结项 |
| `PAU_cycle_auto_pp_reserve` | Effect | `PAU_system_effects.txt:8785-8803` | country / 入参:PAU_auto_pp_reserve | 6 | 切换政治点保留线 |
| `PAU_tick_automation_cds_daily` | Effect | `PAU_system_effects.txt:8806-9038` | country / 入参:PAU_auto_barrage_cd,PAU_auto_bombard_cd,PAU_auto_bop_boiler_cd / 数组:PAU_council_members_array | 1 | 每日倒计时递减 |
| `PAU_auto_grail_fishing_step` | Effect | `PAU_system_effects.txt:9041-9068` | country / 入参:PAU_auto_fishing_cd,PAU_grail_rations | 3 | 低口粮自动捕捞 |
| `PAU_auto_undead_support_step` | Effect | `PAU_system_effects.txt:9071-9159` | country / 入参:PAU_auto_barrage_cd,PAU_auto_bombard_cd,PAU_auto_counterattack_cd | 3 | 亡灵战时自动支援 |
| `PAU_auto_baiye_buffs_step` | Effect | `PAU_system_effects.txt:9162-9232` | country / 入参:PAU_baiye_flare_active,PAU_baiye_flare_cooldown,PAU_baiye_lookout_active | 3 | 白夜协助自动续派 |
| `PAU_auto_bop_balance_step` | Effect | `PAU_system_effects.txt:9235-9253` | country / 入参:PAU_auto_bop_boiler_cd | 3 | 权力平衡自动调和 |
| `PAU_check_harbor_trade_observers` | Effect | `PAU_system_effects.txt:9256-9306` | country | 2 | 航线观察国检测 |
| `PAU_sync_harbor_and_neutrality_auras` | Effect | `PAU_system_effects.txt:9309-9325` | country | 1 | 航线与中立光环同步 |
| `PAU_auto_dispatch_coop_step` | Effect | `PAU_system_effects.txt:9328-9458` | country / 入参:PAU.pau_coop_cnt_infra,PAU.pau_coop_cnt_med,PAU.pau_coop_cnt_trade / 数组:PAU_council_members_array | 3 | 自动轮派合作小组 |
| `PAU_batch_request_brigades_effect` | Effect | `PAU_system_effects.txt:9461-9499` | country / 数组:PAU_council_members_array | 1 | 批量请求志愿支队 |
| `PAU_batch_request_factories_effect` | Effect | `PAU_system_effects.txt:9502-9540` | country / 数组:PAU_council_members_array | 1 | 批量借用战时产线 |
| `PAU_snapshot_mercenary_employer` | Effect | `PAU_system_effects.txt:9543-9562` | country / 入参:PAU_loan_provider | 4 | 快照雇佣合同雇主 |
| `PAU_auto_hydro_dam_step` | Effect | `PAU_system_effects.txt:9565-9663` | country / 入参:PAU_constructing_dam_count | 3 | 水电站自动顺次修建 |
| `PAU_weekly_player_automation_tick` | Effect | `PAU_system_effects.txt:9666-9687` | country / 入参:PAU_harbor_dev | 1 | 玩家每周托管调度 |
| `PAU_sync_auto_ops_rows` | Effect | `PAU_system_effects.txt:9690-9780` | country / 入参:PAU_auto_ops_rows_array,PAU_built_dams_count,PAU_harbor_dev / 数组:PAU_auto_ops_row_frame,PAU_auto_ops_rows_array | 12 | 内政托管动态行同步 |
| `PAU_notify_auto_infra_complete` | Effect | `PAU_system_effects.txt:9783-9797` | country / 数组:adorable_heart_prompt_alert_operations | 5 | 战地抢修竣工弹窗 |
| `PAU_auto_infra_repair_step` | Effect | `PAU_system_effects.txt:9800-10012` | country / 入参:PAU_auto_infra_cd | 4 | 自动基建与战地抢修 |
| `PAU_auto_ops_enable_all` | Effect | `PAU_system_effects.txt:10015-10088` | country / 入参:PAU_built_dams_count,PAU_harbor_dev | 1 | 内政托管一键全开 |
| `PAU_auto_ops_disable_all` | Effect | `PAU_system_effects.txt:10091-10105` | country | 1 | 内政托管一键全关 |
| `PAU_pgm_init_war_tracking` | Effect | `PAU_system_effects.txt:10108-10148` | country / 数组:PAU.PAU_pgm_guarantors,PAU.PAU_pgm_prewar_enemies | 2 | 港口托管领保独追踪初始化 |
| `PAU_pgm_sync_war_participants` | Effect | `PAU_system_effects.txt:10151-10242` | country / 数组:PAU.PAU_pgm_guarantors,PAU.PAU_pgm_war_participants | 2 | 港口托管领保独参战同步 |
| `PAU_pgm_clear_war_tracking` | Effect | `PAU_system_effects.txt:10245-10262` | country / 数组:PAU_pgm_guarantors,PAU_pgm_prewar_enemies | 7 | 港口托管领追踪清理 |
| `PAU_pgm_settle_guarantor_peace` | Effect | `PAU_system_effects.txt:10265-10552` | country / 目标:pau_pgm_victor_target / 数组:PAU.PAU_pgm_guarantors,PAU.PAU_pgm_war_participants | 5 | 港口托管领保独国停战 |

## PAW（翁法罗斯）

- **统计**：Triggers 2 条 / Effects 66 条 / 合计 68 条；**来源文件**：`PAW_scripted_effects.txt`, `PAW_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `PAW_wfrs_controlled_by_paw_or_xyk` | Trigger | `PAW_scripted_triggers.txt:2-12` | state | 66 | 翁法罗斯疆域 GUI 控制判定：PAW 本体或友好状态的小伊卡（XYK）均视为受控 |
| `PAW_wfrs_fully_controlled_by_paw_or_xyk` | Trigger | `PAW_scripted_triggers.txt:14-24` | state | 2 | 条件判定 |
| `PAW_wflszx_up_yes` | Effect | `PAW_scripted_effects.txt:1-84` | country | 1 | 脚本效果 |
| `PAW_wflszx_upup_yes` | Effect | `PAW_scripted_effects.txt:86-169` | country | 1 | 脚本效果 |
| `PAW_wflszx_upup_onlyone_yes` | Effect | `PAW_scripted_effects.txt:171-245` | country | 1 | 脚本效果 |
| `PAW_jsz_up_yes` | Effect | `PAW_scripted_effects.txt:247-369` | country | 2 | var = global.paw_jszsz_dysz_modifier |
| `PAW_jsz_up_jia` | Effect | `PAW_scripted_effects.txt:371-385` | country | 4 | 脚本效果 |
| `PAW_jsz_ktz_up_jia` | Effect | `PAW_scripted_effects.txt:387-401` | country | 1 | 脚本效果 |
| `PAW_msze_up_yes` | Effect | `PAW_scripted_effects.txt:403-442` | country / 入参:global.paw_mszesz_dysz_modifier / 数组:global.paw_msze_dysz_modifier | 3 | 脚本效果 |
| `PAW_zfz_up_yes` | Effect | `PAW_scripted_effects.txt:444-517` | country | 2 | var = global.paw_zfz_dysz_modifier |
| `PAW_zfz_upup_yes` | Effect | `PAW_scripted_effects.txt:519-592` | country | 1 | var = global.paw_zfz_dysz_modifier |
| `PAW_jsz_ktz_up_yes` | Effect | `PAW_scripted_effects.txt:594-671` | country | 2 | has_government = democratic |
| `PAW_zfz_ktz_up_yes` | Effect | `PAW_scripted_effects.txt:673-746` | country | 2 | var = global.paw_zfz_dysz_modifier |
| `PAW_msze_ktz_up_yes` | Effect | `PAW_scripted_effects.txt:748-787` | country / 入参:global.paw_mszesz_dysz_modifier / 数组:global.paw_msze_dysz_modifier | 2 | 脚本效果 |
| `PAW_jsz_ktz_upup_yes` | Effect | `PAW_scripted_effects.txt:789-865` | country | 1 | has_government = democratic |
| `PAW_zfz_ktz_upup_yes` | Effect | `PAW_scripted_effects.txt:867-940` | country | 1 | var = global.paw_zfz_dysz_modifier |
| `PAW_yjzb_recalc` | Effect | `PAW_scripted_effects.txt:942-957` | country | 8 | 脚本效果 |
| `PAW_yjzb_upup_onlyone_yes` | Effect | `PAW_scripted_effects.txt:959-987` | country | 1 | 脚本效果 |
| `PAW_yjzb_up_yes` | Effect | `PAW_scripted_effects.txt:989-1016` | country | 2 | 脚本效果 |
| `PAW_yjzb_upup_yes` | Effect | `PAW_scripted_effects.txt:1018-1060` | country | 2 | 脚本效果 |
| `PAW_rwss_up_yes` | Effect | `PAW_scripted_effects.txt:1062-1109` | country | 3 | 脚本效果 |
| `PAW_sjshz_refresh` | Effect | `PAW_scripted_effects.txt:1112-1173` | country | 17 | 世界守护者 / 灭世灾厄 · 刷新全球态势地图（不含南极洲；帧1=中立 帧2=我方与盟友 帧3=交战敌方） |
| `PAW_wfrs_one` | Effect | `PAW_scripted_effects.txt:1176-1201` | state | 30 | 当前局势 · 刷新单个翁法罗斯州地块颜色并累计统计（1=正常核心 2=失守核心 3=黑潮侵蚀 4=控制非核 5=域外未控） |
| `PAW_wfrs_refresh_all` | Effect | `PAW_scripted_effects.txt:1204-1242` | country | 41 | 当前局势 · 一键刷新全部 30 个翁法罗斯州地块颜色与状态统计 |
| `PAW_xd_add_soul_small` | Effect | `PAW_scripted_effects.txt:1245-1248` | country | 2 | === 遐蝶线：冥花增减辅助 === |
| `PAW_xd_add_soul_major` | Effect | `PAW_scripted_effects.txt:1250-1253` | country | 2 | 脚本效果 |
| `PAW_xyk_care_check` | Effect | `PAW_scripted_effects.txt:1256-1350` | country / 入参:paw_xyk_care_cnt | 9 | === 风堇线：小伊卡 1~5 阶成长与 PAW 双向反哺检查 === |
| `PAW_be_add_dawn_20` | Effect | `PAW_scripted_effects.txt:1353-1356` | country | 1 | === 蓝线白厄：黎明之火增减辅助 === |
| `PAW_be_add_dawn_35` | Effect | `PAW_scripted_effects.txt:1358-1361` | country | 1 | 脚本效果 |
| `PAW_tiemu_check_milestones` | Effect | `PAW_scripted_effects.txt:1364-1415` | country / 入参:paw_tiemu_progress | 4 | === 黑线白厄：铁墓演算进度 99.81% -> 100.00% 里程碑检查 === |
| `PAW_xl_add_recollection` | Effect | `PAW_scripted_effects.txt:1422-1441` | country / 入参:paw_xl_recollection | 5 | 通用追忆增减（使用临时变量 paw_xl_rec_delta） |
| `PAW_xl_alert_recollection_full` | Effect | `PAW_scripted_effects.txt:1445-1469` | country / 入参:paw_xl_ripple_cd / 数组:adorable_heart_prompt_alert_flags,adorable_heart_prompt_alert_flags2 | 2 | 昔涟线《如我所书》右下角弹窗：追忆充能满 24 层（弹窗编号 21） |
| `PAW_xl_alert_skill_ready` | Effect | `PAW_scripted_effects.txt:1472-1496` | country / 入参:paw_xl_recollection / 数组:adorable_heart_prompt_alert_flags,adorable_heart_prompt_alert_flags2 | 1 | 昔涟线《如我所书》右下角弹窗：主动技能冷却就绪（弹窗编号 22） |
| `PAW_xl_poem_focus_reward` | Effect | `PAW_scripted_effects.txt:1499-1514` | country / 入参:rwssdj_cs | 14 | 14 首诗篇国策完成后的统一联动奖励（+2 追忆 + 自动推进 1 层如我所书） |
| `PAW_xl_clear_resonance_ideas` | Effect | `PAW_scripted_effects.txt:1517-1534` | country | 1 | 清除旧的诗篇共鸣限时民族精神 |
| `PAW_xl_refresh_book_stats` | Effect | `PAW_scripted_effects.txt:1537-1647` | country / 入参:paw_xl_book_page,paw_xl_recollection | 24 | 刷新《如我所书》全部显示统计变量、进度条帧号、按钮帧号与前线检测 |
| `PAW_xl_refresh_cast_btn_frame` | Effect | `PAW_scripted_effects.txt:1650-1668` | country / 入参:paw_xl_has_front_enemy,paw_xl_recollection,paw_xl_ripple_cd | 2 | 轻量刷新主战技按钮 3 帧（不遍历州，供事件驱动快速同步） |
| `PAW_xl_cast_ripple` | Effect | `PAW_scripted_effects.txt:1671-1967` | country / 入参:paw_xl_recollection | 1 | 核心主动战技释放：共享 180 天 CD，常规「往昔的涟漪」 / 满 24 追忆超频「献予明日的诗篇」 + 13 位副领袖诗篇共鸣 |
| `PAW_xl_sync_compute_civ_use` | Effect | `PAW_scripted_effects.txt:1970-2009` | country / 入参:paw_xl_civ_cd,paw_xl_compute_civ_use,paw_xl_dock_cd | 4 | 昔涟线《如我所书》同步虚拟空间算力工程的民用工厂占用（民工/军工/船坞每项占用 6 民工） |
| `PAW_xl_weekly_tick` | Effect | `PAW_scripted_effects.txt:2012-2154` | country / 入参:paw_xl_civ_cd,paw_xl_dock_cd,paw_xl_mil_cd | 1 | 昔涟线《如我所书》每周冷却与虚拟算力建设结算（由 on_weekly_PAW 调用，每次推进 7 天，兼容旧存档） |
| `PAW_xl_exec_comp_civ` | Effect | `PAW_scripted_effects.txt:2157-2161` | country | 2 | === 昔涟线《如我所书》卷二右页：虚拟空间算力 5 项核心执行 & 自动化 === |
| `PAW_xl_exec_comp_mil` | Effect | `PAW_scripted_effects.txt:2162-2166` | country | 2 | 脚本效果 |
| `PAW_xl_exec_comp_dock` | Effect | `PAW_scripted_effects.txt:2167-2171` | country | 2 | 脚本效果 |
| `PAW_xl_exec_comp_slot` | Effect | `PAW_scripted_effects.txt:2172-2175` | country | 2 | 脚本效果 |
| `PAW_xl_exec_comp_trans` | Effect | `PAW_scripted_effects.txt:2176-2189` | country | 2 | 脚本效果 |
| `PAW_xl_validate_auto_flags` | Effect | `PAW_scripted_effects.txt:2192-2253` | country | 3 | 校验《如我所书》5 项算力自动化开关：非 PP 条件失效时自动取消开关（不影响已生效中的工程） |
| `PAW_xl_refresh_auto_frames` | Effect | `PAW_scripted_effects.txt:2256-2267` | country | 2 | 同步《如我所书》5 项自动化开关贴图帧号（1=关，2=开） |
| `PAW_xl_auto_compute_tick` | Effect | `PAW_scripted_effects.txt:2270-2371` | country / 入参:paw_xl_civ_cd,paw_xl_dock_cd,paw_xl_mil_cd | 6 | 每周执行《如我所书》5 项算力自动化（要求 PP > 300；同帧预约民工防止民/军/船坞连点超扣） |
| `PAW_rn_validate_auto_help` | Effect | `PAW_scripted_effects.txt:2378-2536` | country / 入参:age_gxz,changyeyue_gxz,fengjin_gxz | 3 | 校验 11 项帮助自动化开关：政体/结识/存活/关系值等非 PP 条件不满足时自动关闭对应开关（不取消已生效中的决议） |
| `PAW_rn_refresh_auto_frames` | Effect | `PAW_scripted_effects.txt:2539-2564` | country | 14 | 同步关系网大星图左侧折叠面板与 11 个自动帮助开关帧号（1=关，2=开） |
| `PAW_rn_try_help_kelv` | Effect | `PAW_scripted_effects.txt:2567-2585` | country / 入参:kelv_gxz | 2 | 单角色尝试激活帮助决议（采用 LFC 安全扣费写法：激活成功后再扣 PP） |
| `PAW_rn_try_help_age` | Effect | `PAW_scripted_effects.txt:2586-2604` | country / 入参:age_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_tibao` | Effect | `PAW_scripted_effects.txt:2605-2623` | country / 入参:tibao_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_nakexia` | Effect | `PAW_scripted_effects.txt:2624-2642` | country / 入参:nakexia_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_fengjin` | Effect | `PAW_scripted_effects.txt:2643-2661` | country / 入参:fengjin_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_wandi` | Effect | `PAW_scripted_effects.txt:2662-2680` | country / 入参:wandi_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_xiadie` | Effect | `PAW_scripted_effects.txt:2681-2699` | country / 入参:xiadie_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_dhth` | Effect | `PAW_scripted_effects.txt:2700-2717` | country / 入参:tenghuang_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_syq` | Effect | `PAW_scripted_effects.txt:2718-2735` | country / 入参:changyeyue_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_saifeier` | Effect | `PAW_scripted_effects.txt:2736-2754` | country / 入参:saifeier_gxz | 2 | 脚本效果 |
| `PAW_rn_try_help_haiseyin` | Effect | `PAW_scripted_effects.txt:2755-2773` | country / 入参:haiseyin_gxz | 2 | 脚本效果 |
| `PAW_rn_auto_help_weekly_tick` | Effect | `PAW_scripted_effects.txt:2776-2799` | country | 1 | 每周逐火之旅帮助自动化结算（由 on_weekly_PAW 调用） |
| `PAW_clear_all_deputy_ideas` | Effect | `PAW_scripted_effects.txt:2806-2826` | country | 35 | 统一清理所有 19 个副领袖 idea（13 黄金裔 + 6 红线新形态） |
| `PAW_red_refresh_synergy` | Effect | `PAW_scripted_effects.txt:2829-2876` | country | 38 | 刷新主副领袖彩蛋连携 |
| `PAW_red_apply_persona_day` | Effect | `PAW_scripted_effects.txt:2879-2901` | country | 1 | 切换至表人格：白昼 · 三月七 |
| `PAW_red_apply_persona_night` | Effect | `PAW_scripted_effects.txt:2904-2923` | country | 1 | 切换至里人格：长夜 · 长夜月 |
| `PAW_red_trailblaze_refresh` | Effect | `PAW_scripted_effects.txt:2926-3069` | country | 16 | 刷新三轨动态修正：列车启行 / 开拓银轨 / 抗争不公 |
| `PAW_red_check_forms_unlock` | Effect | `PAW_scripted_effects.txt:3072-3216` | country | 10 | 检测并解锁丹恒与开拓者的全部多形态 |

## PER（晓之王国）

- **统计**：Triggers 1 条 / Effects 8 条 / 合计 9 条；**来源文件**：`PER_scripted_effects.txt`, `PER_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `PER_PCW_will_done` | Trigger | `PER_scripted_triggers.txt:1-10` | country / 入参:PER_government_victory_var,PER_opposition_victory_var,PER_true_victory_var | 16 | 条件判定 |
| `PER_exacerbate_food_crisis` | Effect | `PER_scripted_effects.txt:1-37` | country | 5 | 脚本效果 |
| `PER_recovery_food_crisis` | Effect | `PER_scripted_effects.txt:39-80` | country | 9 | 脚本效果 |
| `PER_reduce_pressure` | Effect | `PER_scripted_effects.txt:82-129` | country | 24 | 脚本效果 |
| `PER_PCW_done` | Effect | `PER_scripted_effects.txt:131-139` | country | 18 | 脚本效果 |
| `PER_remove_deputy` | Effect | `PER_scripted_effects.txt:141-145` | country / 入参:deputy_country_leader_var | 9 | 脚本效果 |
| `PER_1936_interim_government` | Effect | `PER_scripted_effects.txt:147-176` | country | 1 | 脚本效果 |
| `PER_1936_pcw_fascist_wins` | Effect | `PER_scripted_effects.txt:178-248` | country | 5 | 脚本效果 |
| `PER_1936_pcw_communist_wins` | Effect | `PER_scripted_effects.txt:250-312` | country | 3 | 脚本效果 |

## POL（执念共和国）

- **统计**：Triggers 0 条 / Effects 23 条 / 合计 23 条；**来源文件**：`POL_scripted_effects.txt`, `SOV_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `SOV_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `POL_remove_all_head_of_government` | Effect | `POL_scripted_effects.txt:2-12` | country | 8 | 脚本效果 |
| `POL_spawn_SSS` | Effect | `POL_scripted_effects.txt:14-101` | country | 1 | 脚本效果 |
| `POL_spawn_ROY` | Effect | `POL_scripted_effects.txt:103-180` | country | 1 | 脚本效果 |
| `POL_spawn_ORT` | Effect | `POL_scripted_effects.txt:182-250` | country | 1 | 脚本效果 |
| `POL_check_cohesiveness_effect` | Effect | `POL_scripted_effects.txt:253-290` | country / 入参:DEN_sparks_progress_var | 2 | 脚本效果 |
| `POL_cohesiveness_increase_effect` | Effect | `POL_scripted_effects.txt:292-299` | country | 8 | 脚本效果 |
| `POL_cohesiveness_decrease_effect` | Effect | `POL_scripted_effects.txt:301-349` | country | 9 | 脚本效果 |
| `POL_secondary_faction_the_SSS_increase` | Effect | `POL_scripted_effects.txt:351-367` | country / 入参:POL_left_wing_army_var | 3 | 脚本效果 |
| `POL_secondary_faction_the_SSS_decrease` | Effect | `POL_scripted_effects.txt:369-378` | country / 入参:POL_left_wing_army_var | 1 | 脚本效果 |
| `POL_secondary_faction_the_NOB_increase` | Effect | `POL_scripted_effects.txt:380-396` | country / 入参:POL_noble_parliament_var | 4 | 脚本效果 |
| `POL_secondary_faction_the_NOB_decrease` | Effect | `POL_scripted_effects.txt:398-407` | country / 入参:POL_noble_parliament_var | 3 | 脚本效果 |
| `POL_obtain_small_scale_troops_support_effect` | Effect | `POL_scripted_effects.txt:409-434` | country | 1 | 脚本效果 |
| `POL_obtain_medium_scale_troops_support_effect` | Effect | `POL_scripted_effects.txt:436-462` | country | 8 | 脚本效果 |
| `POL_obtain_large_scale_troops_support_effect` | Effect | `POL_scripted_effects.txt:464-490` | country | 2 | 脚本效果 |
| `POL_obtain_support_for_small_weapons` | Effect | `POL_scripted_effects.txt:492-503` | country | 0 | 脚本效果 |
| `POL_obtain_support_for_medium_weapons` | Effect | `POL_scripted_effects.txt:505-521` | country | 11 | 脚本效果 |
| `POL_obtain_support_for_large_weapons` | Effect | `POL_scripted_effects.txt:523-544` | country | 2 | 脚本效果 |
| `POL_CW_additional_assistance_SSS` | Effect | `POL_scripted_effects.txt:546-628` | country / 入参:POL_left_wing_army_var | 1 | 脚本效果 |
| `POL_CW_additional_assistance_ROY` | Effect | `POL_scripted_effects.txt:630-712` | country / 入参:POL_noble_parliament_var | 1 | 脚本效果 |
| `POL_in_tense_standoff` | Effect | `POL_scripted_effects.txt:714-872` | country | 3 | 脚本效果 |
| `POL_civil_war_has_begun` | Effect | `POL_scripted_effects.txt:874-895` | country | 1 | 内战事件/部队/结算脚本 |
| `POL_focus_counter_effect` | Effect | `POL_scripted_effects.txt:898-911` | country / 入参:POL_civil_war_focus_counter | 0 | P社我爱你码:缩减任务倒计时不触发倒计时耗尽效果，我爱你码 |
| `POL_obtaining_the_general_of_Eltolia` | Effect | `SOV_scripted_effects.txt:1566-1682` | country | 1 | [跨文件宿主: SOV_scripted_effects.txt] 阿米蒂埃·弗洛利安 |

## PRC（中华苏维埃共和国（中国））

- **统计**：Triggers 5 条 / Effects 32 条 / 合计 37 条；**来源文件**：`PRC_scripted_effects.txt`, `PRC_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`gain_comintern_arms_aid_from_FROM` (`PRC_scripted_effects.txt:371`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_HUABEI_area` | Trigger | `PRC_scripted_triggers.txt:1-6` | state | 1 | 条件判定 |
| `is_HUADONG_area` | Trigger | `PRC_scripted_triggers.txt:8-14` | state | 1 | 条件判定 |
| `is_ZHONGYUAN_area` | Trigger | `PRC_scripted_triggers.txt:16-21` | state | 1 | 条件判定 |
| `is_CHINA_xibei_area` | Trigger | `PRC_scripted_triggers.txt:23-28` | state | 1 | 条件判定 |
| `is_CHINA_dongbei_area` | Trigger | `PRC_scripted_triggers.txt:30-35` | state | 1 | 条件判定 |
| `PRC_Count_support` | Effect | `PRC_scripted_effects.txt:1-47` | country | 12 | 脚本效果 |
| `support_of_li_add_5` | Effect | `PRC_scripted_effects.txt:49-59` | country | 3 | 脚本效果 |
| `support_of_li_lose_5` | Effect | `PRC_scripted_effects.txt:61-71` | country | 4 | 脚本效果 |
| `support_of_chen_add_5` | Effect | `PRC_scripted_effects.txt:73-83` | country | 2 | 脚本效果 |
| `support_of_chen_lose_5` | Effect | `PRC_scripted_effects.txt:85-95` | country | 2 | 脚本效果 |
| `support_of_zhang_add_5` | Effect | `PRC_scripted_effects.txt:97-107` | country | 2 | 脚本效果 |
| `support_of_zhang_lose_5` | Effect | `PRC_scripted_effects.txt:109-119` | country | 4 | 脚本效果 |
| `support_of_li_add_10` | Effect | `PRC_scripted_effects.txt:122-132` | country | 0 | 脚本效果 |
| `support_of_li_lose_10` | Effect | `PRC_scripted_effects.txt:134-144` | country | 1 | 脚本效果 |
| `support_of_chen_add_10` | Effect | `PRC_scripted_effects.txt:146-156` | country | 0 | 脚本效果 |
| `support_of_chen_lose_10` | Effect | `PRC_scripted_effects.txt:158-168` | country | 0 | 脚本效果 |
| `support_of_zhang_add_10` | Effect | `PRC_scripted_effects.txt:170-180` | country | 0 | 脚本效果 |
| `support_of_zhang_lose_10` | Effect | `PRC_scripted_effects.txt:182-192` | country | 0 | 脚本效果 |
| `PRC_Free_up_the_autonomous_communities` | Effect | `PRC_scripted_effects.txt:194-368` | country | 0 | 脚本效果 |
| `PRC_remove_all_ideas` | Effect | `PRC_scripted_effects.txt:394-405` | country | 6 | 批量清除相关民族精神 |
| `PRC_down_Anti_party_forces` | Effect | `PRC_scripted_effects.txt:407-444` | country | 1 | 脚本效果 |
| `clear_PRC_Anti_party_forces` | Effect | `PRC_scripted_effects.txt:446-452` | country | 1 | 脚本效果 |
| `gain_comintern_arms_aid_from_ENG` | Effect | `PRC_scripted_effects.txt:454-475` | country | 2 | 脚本效果 |
| `PRC_national_construction_state_select_initialization` | Effect | `PRC_scripted_effects.txt:477-521` | state | 71 | 省份界面初始化 |
| `PRC_national_construction_state_index_initialization` | Effect | `PRC_scripted_effects.txt:523-808` | state | 2 | 省份指数初始化 |
| `PRC_national_construction_state_index_calculate` | Effect | `PRC_scripted_effects.txt:810-1741` | country | 33 | 省份指数计算 |
| `PRC_state_select_PCDM_modifier_calculate` | Effect | `PRC_scripted_effects.txt:1743-1752` | state | 66 | 省份指数计算 |
| `PRC_national_construction_state_modifier_initialization` | Effect | `PRC_scripted_effects.txt:1754-2192` | state | 2 | 省份buff初始化 |
| `PRC_national_construction_agricultural_button_effect` | Effect | `PRC_scripted_effects.txt:2194-3591` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 工业补贴农业 |
| `PRC_national_construction_industrial_button_effect` | Effect | `PRC_scripted_effects.txt:3593-4990` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 农业补贴工业 |
| `PRC_industrial_index_up_button_effect` | Effect | `PRC_scripted_effects.txt:4992-5167` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配重工点数 |
| `PRC_light_industrial_index_up_button_effect` | Effect | `PRC_scripted_effects.txt:5169-5344` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配轻工点数 |
| `PRC_agricultural_index_up_button_effect` | Effect | `PRC_scripted_effects.txt:5346-5521` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配农业点数 |
| `PRC_industrial_index_down_button_effect` | Effect | `PRC_scripted_effects.txt:5523-5698` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配重工点数 |
| `PRC_light_industrial_index_down_button_effect` | Effect | `PRC_scripted_effects.txt:5700-5875` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配轻工点数 |
| `PRC_agricultural_index_down_button_effect` | Effect | `PRC_scripted_effects.txt:5877-6052` | country / 入参:1044.PRC_national_construction_state_select,1048.PRC_national_construction_state_select,1051.PRC_national_construction_state_select | 1 | 分配农业点数 |
| `PRC_national_construction_monthly_effect` | Effect | `PRC_scripted_effects.txt:6054-6558` | country | 1 | 安徽 |

## RAJ（艾恩葛朗特）

- **统计**：Triggers 7 条 / Effects 0 条 / 合计 7 条；**来源文件**：`RAJ_GOE_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_raj_or_raj_inheritor` | Trigger | `RAJ_GOE_scripted_triggers.txt:4-9` | country | 0 | 条件判定 |
| `is_raj_releasable` | Trigger | `RAJ_GOE_scripted_triggers.txt:11-19` | country / 数组:RAJ.raj_releasables | 0 | mostly as failsafe |
| `RAJ_swaraj_branch_open` | Trigger | `RAJ_GOE_scripted_triggers.txt:22-27` | country | 2 | Political branches that unlock advisors, true until a rival path closes them off |
| `RAJ_gandhian_branch_open` | Trigger | `RAJ_GOE_scripted_triggers.txt:29-32` | country | 0 | removed vanilla focus: RAJ_league_against_gandhism |
| `RAJ_league_branch_open` | Trigger | `RAJ_GOE_scripted_triggers.txt:34-37` | country | 1 | removed vanilla focus: RAJ_mahatma |
| `RAJ_forward_bloc_branch_open` | Trigger | `RAJ_GOE_scripted_triggers.txt:39-42` | country | 0 | removed vanilla focus: RAJ_red_in_the_shadows |
| `RAJ_eic_branch_open` | Trigger | `RAJ_GOE_scripted_triggers.txt:44-50` | country | 0 | removed vanilla focus: RAJ_his_majestys_loyal_government |

## RHI（莱茵兰）

- **统计**：Triggers 0 条 / Effects 1 条 / 合计 1 条；**来源文件**：`GER_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `GER_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `RHI_Alleviate_Great_Depression` | Effect | `GER_scripted_effects.txt:1676-1703` | country | 0 | [跨文件宿主: GER_scripted_effects.txt] 莱茵兰  大萧条 |

## RIS（罗德岛制药公司）

- **统计**：Triggers 0 条 / Effects 12 条 / 合计 12 条；**来源文件**：`Middle_East_scripted_effects.txt`, `RIS_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `RIS_power_up` | Effect | `Middle_East_scripted_effects.txt:1029-1061` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_bullion_up` | Effect | `Middle_East_scripted_effects.txt:1063-1095` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_money_up` | Effect | `Middle_East_scripted_effects.txt:1097-1129` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_remove_power_idea` | Effect | `Middle_East_scripted_effects.txt:1131-1152` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_remove_bullion_idea` | Effect | `Middle_East_scripted_effects.txt:1154-1175` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_remove_money_idea` | Effect | `Middle_East_scripted_effects.txt:1177-1198` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_change_num_of_tickets` | Effect | `Middle_East_scripted_effects.txt:1200-1210` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_check_member_in_theatre` | Effect | `Middle_East_scripted_effects.txt:1212-1255` | country / 入参:RIS_num_of_tickets / 数组:global.indu_countries | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_check_goods_tickets` | Effect | `Middle_East_scripted_effects.txt:1257-1296` | country / 入参:RIS_goods_box_var,RIS_goods_guest_var,RIS_goods_vip_var | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_time_of_share_goods` | Effect | `Middle_East_scripted_effects.txt:1298-1325` | country / 入参:RIS_guaranteed_country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_will_close_door` | Effect | `Middle_East_scripted_effects.txt:1327-1352` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `RIS_remove_all_ideas` | Effect | `RIS_scripted_effects.txt:1-7` | country | 1 | 批量清除相关民族精神 |

## RJE（真日本帝国）

- **统计**：Triggers 3 条 / Effects 6 条 / 合计 9 条；**来源文件**：`RJE_meeting_scripted_effects.txt`, `RJE_meeting_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `RJE_Official_position_1_available` | Trigger | `RJE_meeting_scripted_triggers.txt:1-5` | country / 入参:RJE_Official_position_A | 0 | 条件判定 |
| `RJE_Official_position_2_available` | Trigger | `RJE_meeting_scripted_triggers.txt:6-10` | country / 入参:RJE_Official_position_B | 0 | 条件判定 |
| `RJE_Official_position_3_available` | Trigger | `RJE_meeting_scripted_triggers.txt:11-15` | country / 入参:RJE_Official_position_C | 0 | 条件判定 |
| `RJE_set_Official_position_1` | Effect | `RJE_meeting_scripted_effects.txt:1-12` | country / 入参:RJE_Official_position_1_available | 0 | 脚本效果 |
| `RJE_set_Official_position_2` | Effect | `RJE_meeting_scripted_effects.txt:13-24` | country / 入参:RJE_Official_position_2_available | 0 | 脚本效果 |
| `RJE_set_Official_position_3` | Effect | `RJE_meeting_scripted_effects.txt:25-36` | country / 入参:RJE_Official_position_3_available | 0 | 脚本效果 |
| `RJE_clr_Official_position_1` | Effect | `RJE_meeting_scripted_effects.txt:38-49` | country / 入参:RJE_Official_position_1_available | 0 | 脚本效果 |
| `RJE_clr_Official_position_2` | Effect | `RJE_meeting_scripted_effects.txt:50-61` | country / 入参:RJE_Official_position_2_available | 0 | 脚本效果 |
| `RJE_clr_Official_position_3` | Effect | `RJE_meeting_scripted_effects.txt:62-73` | country / 入参:RJE_Official_position_3_available | 0 | 脚本效果 |

## ROC（中华民国）

- **统计**：Triggers 0 条 / Effects 99 条 / 合计 99 条；**来源文件**：`ROC_scripted_effects.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`Shanghai_Cooperation_Organization_effect` (`ROC_scripted_effects.txt:3672`), `Shanghai_Cooperation_Organization_leader_modifier_effect` (`ROC_scripted_effects.txt:3687`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `ROC_remove_all_ideas` | Effect | `ROC_scripted_effects.txt:3-42` | country | 38 | 批量清除相关民族精神 |
| `ROC_foreign_influence_effect` | Effect | `ROC_scripted_effects.txt:45-271` | country / 入参:InfluenceWithROC / 数组:ROC.ROC_foreign_influence_array | 13 | 对外关系部 |
| `ROC_add_idea_ENG_very_high_effect` | Effect | `ROC_scripted_effects.txt:274-311` | country | 1 | 民族精神 |
| `ROC_add_idea_ENG_high_effect` | Effect | `ROC_scripted_effects.txt:312-349` | country | 1 | 脚本效果 |
| `ROC_add_idea_ENG_middle_effect` | Effect | `ROC_scripted_effects.txt:350-387` | country | 1 | 脚本效果 |
| `ROC_add_idea_ENG_low_effect` | Effect | `ROC_scripted_effects.txt:388-425` | country | 1 | 脚本效果 |
| `ROC_add_idea_ENG_very_low_effect` | Effect | `ROC_scripted_effects.txt:426-463` | country | 1 | 脚本效果 |
| `ROC_add_idea_NGD_very_high_effect` | Effect | `ROC_scripted_effects.txt:464-501` | country | 1 | 脚本效果 |
| `ROC_add_idea_NGD_high_effect` | Effect | `ROC_scripted_effects.txt:502-539` | country | 1 | 脚本效果 |
| `ROC_add_idea_NGD_middle_effect` | Effect | `ROC_scripted_effects.txt:540-577` | country | 1 | 脚本效果 |
| `ROC_add_idea_NGD_low_effect` | Effect | `ROC_scripted_effects.txt:578-615` | country | 1 | 脚本效果 |
| `ROC_add_idea_NGD_very_low_effect` | Effect | `ROC_scripted_effects.txt:616-653` | country | 1 | 脚本效果 |
| `ROC_add_idea_JAP_very_high_effect` | Effect | `ROC_scripted_effects.txt:654-691` | country | 1 | 脚本效果 |
| `ROC_add_idea_JAP_high_effect` | Effect | `ROC_scripted_effects.txt:692-729` | country | 1 | 脚本效果 |
| `ROC_add_idea_JAP_middle_effect` | Effect | `ROC_scripted_effects.txt:730-767` | country | 1 | 脚本效果 |
| `ROC_add_idea_JAP_low_effect` | Effect | `ROC_scripted_effects.txt:768-805` | country | 1 | 脚本效果 |
| `ROC_add_idea_JAP_very_low_effect` | Effect | `ROC_scripted_effects.txt:806-843` | country | 1 | 脚本效果 |
| `ROC_add_idea_SOV_very_high_effect` | Effect | `ROC_scripted_effects.txt:844-881` | country | 1 | 脚本效果 |
| `ROC_add_idea_SOV_high_effect` | Effect | `ROC_scripted_effects.txt:882-919` | country | 1 | 脚本效果 |
| `ROC_add_idea_SOV_middle_effect` | Effect | `ROC_scripted_effects.txt:920-957` | country | 1 | 脚本效果 |
| `ROC_add_idea_SOV_low_effect` | Effect | `ROC_scripted_effects.txt:958-995` | country | 1 | 脚本效果 |
| `ROC_add_idea_SOV_very_low_effect` | Effect | `ROC_scripted_effects.txt:996-1033` | country | 1 | 脚本效果 |
| `ROC_Democratic_elections_vice_president` | Effect | `ROC_scripted_effects.txt:1036-1059` | country | 0 | 脚本效果 |
| `ROC_policy_window_button_open_effect` | Effect | `ROC_scripted_effects.txt:1061-1115` | country / 入参:v / 数组:ROC_policy_select_card_Diplomacy_array,ROC_policy_select_card_Diplomacy_array_true | 3 | 打开UI |
| `ROC_policy_window_button_close_effect` | Effect | `ROC_scripted_effects.txt:1117-1155` | country / 数组:ROC_policy_select_card_Diplomacy_array,ROC_policy_select_card_Diplomacy_array_true | 1 | 保存并关闭UI |
| `ROC_policy_card_modifier` | Effect | `ROC_scripted_effects.txt:1156-2876` | country / 入参:v / 数组:ROC_policy_select_card_Diplomacy_array_true,ROC_policy_select_card_Economy_array_true | 26 | 添加buff |
| `ROC_policy_delete_card` | Effect | `ROC_scripted_effects.txt:2878-2928` | country / 数组:ROC_policy_select_card_Diplomacy_array,ROC_policy_select_card_Diplomacy_array_true | 2 | 删除某个政策卡 |
| `ROC_policy_toast_refresh_frame` | Effect | `ROC_scripted_effects.txt:2930-2945` | country / 入参:ROC_policy_toast_current | 2 | 脚本效果 |
| `ROC_policy_toast_next_or_close` | Effect | `ROC_scripted_effects.txt:2947-2961` | country / 入参:ROC_policy_toast_queue / 数组:ROC_policy_toast_queue | 2 | 脚本效果 |
| `ROC_policy_unlock_card_with_toast` | Effect | `ROC_scripted_effects.txt:2963-2989` | country / 入参:ROC_policy_toast_current / 数组:ROC_policy_select_card_Diplomacy_array_true,ROC_policy_select_card_Economy_array_true | 20 | 脚本效果 |
| `ROC_check_generic_policy_card_unlocks` | Effect | `ROC_scripted_effects.txt:2991-3172` | country | 1 | 脚本效果 |
| `ROC_recalc_policy_owned_count` | Effect | `ROC_scripted_effects.txt:3174-3208` | country / 入参:v / 数组:ROC_policy_select_card_Diplomacy_array_true,ROC_policy_select_card_Economy_array_true | 7 | 统计累计已拥有的政策卡总数（未装备池 + 4类槽位非空卡） |
| `ROC_policy_toast_daily_tick` | Effect | `ROC_scripted_effects.txt:3210-3221` | country / 入参:ROC_policy_toast_current,ROC_policy_toast_timer | 1 | 脚本效果 |
| `ROC_policy_unlock_card_silent` | Effect | `ROC_scripted_effects.txt:3223-3238` | country / 数组:ROC_policy_select_card_Diplomacy_array_true,ROC_policy_select_card_Economy_array_true | 5 | 静默解锁单张政策卡（不弹窗，防重复） |
| `ROC_unlock_all_policy_cards_debug_effect` | Effect | `ROC_scripted_effects.txt:3240-3297` | country | 1 | Debug一键解锁全部88张已实装政策卡 |
| `ROC_policy_ai_refresh_cards` | Effect | `ROC_scripted_effects.txt:3299-3592` | country / 入参:ROC_policy_select_card_Diplomacy_array_true,ROC_policy_select_card_Economy_array_true,ROC_policy_select_card_Generic_array_true / 数组:ROC_ai_owned_pool_temp,ROC_ai_policy_prio_temp | 1 | AI按全局优先级无消耗重排已解锁政策卡（专属槽优先、满则溢入通配槽） |
| `ROC_factional_influence_calculation` | Effect | `ROC_scripted_effects.txt:3594-3646` | country / 入参:kmt_party_overlord / 数组:KMT_main_party_array,kmt_party_percent_true | 127 | 计算广府派系影响力 |
| `ROC_factional_influence_calculation_monthly` | Effect | `ROC_scripted_effects.txt:3647-3654` | country | 1 | 计算广府派系影响力（每月） |
| `ROC_if_not_have_give_EM_modifier_effect` | Effect | `ROC_scripted_effects.txt:3656-3669` | country | 100 | 脚本效果 |
| `ROC_monthly_check_effect` | Effect | `ROC_scripted_effects.txt:3697-3964` | country | 1 | 每月检测 |
| `ROC_Calculate_support_of_Ruling_Coalition_Vate` | Effect | `ROC_scripted_effects.txt:3969-3999` | country / 数组:Ruling_coalition_array | 1 | 计算执政联盟支持率 |
| `ROC_change_to_hoi_pie_chart` | Effect | `ROC_scripted_effects.txt:4000-4101` | country | 27 | 脚本效果 |
| `ROC_Counting_of_seats_in_National_Assembly` | Effect | `ROC_scripted_effects.txt:4103-4178` | country / 数组:ROC_National_Assembly_Array | 2 | 国民议会席位计算 |
| `ROC_PCC_modifier_effect` | Effect | `ROC_scripted_effects.txt:4182-4225` | country | 20 | 脚本效果 |
| `ROC_PCC_event_modifier_effect` | Effect | `ROC_scripted_effects.txt:4227-4264` | country | 1 | 蓝过低 |
| `ROC_Load_Collection` | Effect | `ROC_scripted_effects.txt:4267-4505` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 3 | 收藏品 |
| `ROC_collection_passive_idea_check` | Effect | `ROC_scripted_effects.txt:4506-4749` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 36 | 前30个藏品的被动精神同步：只要拥有（未激活/已激活数组里都有）却没有对应 idea，就补挂 |
| `ROC_collection_gain_effect` | Effect | `ROC_scripted_effects.txt:4751-4784` | country / 入参:ROC_collection_new_id_var | 39 | 藏品/钱币「获得时立刻生效」的效果派发器 |
| `ROC_collection_gain_random_one` | Effect | `ROC_scripted_effects.txt:4786-5321` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 2 | 随机获得一个当前尚未拥有的藏品（1-30） |
| `ROC_collection_39_leave_effect` | Effect | `ROC_scripted_effects.txt:5323-5327` | country | 1 | 39 花-烽火台：离开钱盒时的奖励 |
| `ROC_collection_12_bonus_calc` | Effect | `ROC_scripted_effects.txt:5329-5337` | country | 3 | 12 契心聆铃：按累计王牌飞行员数算加成（上限10） |
| `ROC_collection_8_bonus_calc` | Effect | `ROC_scripted_effects.txt:5339-5353` | country | 5 | 8 拳经三问：基础5%陆军攻击，每有一个集团军指挥部额外+2%（上限5个） |
| `ROC_coin_box_hua_coin_calc` | Effect | `ROC_scripted_effects.txt:5355-5376` | country / 入参:v / 数组:ROC_collection_coin_box | 4 | 统计钱盒里的花钱数量（38-43），并刷新 5 号酿山河的加成 |
| `ROC_coin_flipped_hua_coin_calc` | Effect | `ROC_scripted_effects.txt:5378-5394` | country / 入参:v / 数组:ROC_coin_flipped_id_array | 2 | 统计本轮投出的花钱数量（38-43），供 6 号吉运有三判定 |
| `ROC_coin_flipped_idea_effect` | Effect | `ROC_scripted_effects.txt:5396-5568` | country / 入参:ROC_hua_coin_flipped_num,v / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 1 | 投出时的一次性效果：遍历本轮投出的钱币，直接结算（不走 idea 的 on_add） |
| `ROC_collection_active_bonus_calc` | Effect | `ROC_scripted_effects.txt:5570-5592` | country / 入参:ROC_collection_using_num | 8 | 藏品主动效果的数值计算（依赖重复购买次数 ROC_collection_using_num^N） |
| `ROC_collection_coin_bonus_calc` | Effect | `ROC_scripted_effects.txt:5594-5614` | country / 入参:num_coin_tossed_33,num_coin_tossed_42 | 5 | 钱币投出效果的数值计算（依赖累计投出次数） |
| `ROC_collection_proactive_effect` | Effect | `ROC_scripted_effects.txt:5616-5857` | country / 入参:ROC_collection_active_id_var / 数组:KMT_sp_shop_goods_array,KMT_spnode_shop_goods_array | 1 | 藏品「主动激活」瞬间生效的效果派发器 |
| `ROC_Collection_daily` | Effect | `ROC_scripted_effects.txt:5859-5908` | country / 入参:ROC_coin_flipped_auto_countdown_days,i,v / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 2 | 刷新钱盒花钱统计（5 号）与 8 号加成 |
| `ROC_Collection_shop_refresh` | Effect | `ROC_scripted_effects.txt:5909-5917` | country / 数组:KMT_spnode_shop_goods_array | 2 | 行商 |
| `ROC_Collection_shop_refresh_effect` | Effect | `ROC_scripted_effects.txt:5918-6672` | country / 入参:ROC_coin_new_var,i,v / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 2 | 脚本效果 |
| `ROC_Collection_sp_shop_refresh` | Effect | `ROC_scripted_effects.txt:6673-6681` | country / 数组:KMT_sp_shop_goods_array | 2 | 行商 |
| `ROC_Collection_sp_shop_refresh_effect` | Effect | `ROC_scripted_effects.txt:6682-7402` | country / 入参:ROC_coin_new_var,ROC_collection_using_num,i / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 2 | 脚本效果 |
| `ROC_coin_flipped_refresh` | Effect | `ROC_scripted_effects.txt:7403-7939` | country / 入参:ROC_coin_flipped_1_var,ROC_coin_flipped_2_var,ROC_coin_flipped_3_var / 数组:ROC_coin_flipped_id_array,ROC_collection_coin_box | 2 | 变换：只有「上一轮实际投出」的 31 奇土生金 / 32 金寒水衍 / 41 大荒盛景， |
| `ROC_Collection_sort_effect` | Effect | `ROC_scripted_effects.txt:7941-7967` | country / 入参:v / 数组:KMT_collection_unusing_array,KMT_collection_unusing_array_temp | 1 | 脚本效果 |
| `ROC_five_year_plan_completed_effect` | Effect | `ROC_scripted_effects.txt:7971-7985` | country / 入参:ROC_five_year_plan_completed_num | 25 | 五年计划 |
| `ROC_army_modifier_tt` | Effect | `ROC_scripted_effects.txt:7987-7996` | country | 46 | 脚本效果 |
| `ROC_lunar_build_table` | Effect | `ROC_scripted_effects.txt:8003-8408` | country / 数组:ROC_lunar_tbl | 1 | 脚本效果 |
| `ROC_lunar_read_slot` | Effect | `ROC_scripted_effects.txt:8411-8419` | country / 入参:ROC_lunar_mkey | 1 | 读当前槽：解出当月天数与月码（每月只跑一次） |
| `ROC_lunar_daily_effect` | Effect | `ROC_scripted_effects.txt:8422-8465` | country / 入参:ROC_chixiao_era,ROC_lunar_day,ROC_lunar_mkey | 1 | 每天：日加一，跨月才进位到下一槽 |
| `ROC_social_reform_init_effect` | Effect | `ROC_scripted_effects.txt:8470-8493` | country | 3 | 蒋巾帼右线：新生活社会改造总览 |
| `ROC_social_reform_recalc_effect` | Effect | `ROC_scripted_effects.txt:8495-8607` | country / 入参:ROC_sr_business_disease,ROC_sr_business_reform,ROC_sr_military_disease | 16 | 计算各领域改造上限（未破局时受制于旧势力，完成对应破局国策后解锁至100） |
| `ROC_sr_rural_soft_effect` | Effect | `ROC_scripted_effects.txt:8610-8617` | country | 1 | 1. 乡村基层：柔和妥协 / 铁腕清洗 |
| `ROC_sr_rural_hard_effect` | Effect | `ROC_scripted_effects.txt:8618-8624` | country | 1 | 脚本效果 |
| `ROC_sr_youth_soft_effect` | Effect | `ROC_scripted_effects.txt:8627-8634` | country | 1 | 2. 青年与文教：柔和妥协 / 铁腕清洗 |
| `ROC_sr_youth_hard_effect` | Effect | `ROC_scripted_effects.txt:8635-8641` | country | 1 | 脚本效果 |
| `ROC_sr_business_soft_effect` | Effect | `ROC_scripted_effects.txt:8644-8651` | country | 1 | 3. 工商与财阀：柔和妥协 / 铁腕清洗 |
| `ROC_sr_business_hard_effect` | Effect | `ROC_scripted_effects.txt:8652-8658` | country | 1 | 脚本效果 |
| `ROC_sr_military_soft_effect` | Effect | `ROC_scripted_effects.txt:8661-8668` | country | 1 | 4. 军政与山头：柔和妥协 / 铁腕清洗 |
| `ROC_sr_military_hard_effect` | Effect | `ROC_scripted_effects.txt:8669-8675` | country | 1 | 脚本效果 |
| `ROC_whampoa_cd_sync_effect` | Effect | `ROC_scripted_effects.txt:8680-8729` | country / 入参:ROC_wt_btn_1_cd_days,ROC_wt_btn_2_cd_days,ROC_wt_btn_3_cd_days | 2 | 黄埔线：训政中枢办公桌（一底三面 · 副手机制联动） |
| `ROC_whampoa_tutelage_init_effect` | Effect | `ROC_scripted_effects.txt:8731-8749` | country | 3 | 脚本效果 |
| `ROC_whampoa_tutelage_recalc_effect` | Effect | `ROC_scripted_effects.txt:8751-9201` | country / 入参:ROC_wt_hos_m1,ROC_wt_hos_m2,ROC_wt_hu_m1 | 51 | 1. 上半区双轨上限判定：初始 50 -> 《民主必要之训政》后 75 -> 中轴解锁至 100 |
| `ROC_whampoa_daily_effect` | Effect | `ROC_scripted_effects.txt:9204-9230` | country / 入参:ROC_wt_btn_1_cd_days,ROC_wt_btn_2_cd_days,ROC_wt_btn_3_cd_days | 1 | 每日按钮冷却计时同步（由 on_daily_ROC 调用） |
| `ROC_whampoa_monthly_effect` | Effect | `ROC_scripted_effects.txt:9233-9268` | country | 1 | 月度副手巡航脉冲（由 ROC_monthly_check_effect 调用） |
| `ROC_wt_btn_hu_1_effect` | Effect | `ROC_scripted_effects.txt:9271-9280` | country | 1 | 桌面交互按钮：模式 A · 胡宗南 |
| `ROC_wt_btn_hu_2_effect` | Effect | `ROC_scripted_effects.txt:9281-9288` | country | 1 | 脚本效果 |
| `ROC_wt_btn_hu_3_effect` | Effect | `ROC_scripted_effects.txt:9289-9297` | country | 1 | 脚本效果 |
| `ROC_wt_btn_tang_1_effect` | Effect | `ROC_scripted_effects.txt:9300-9307` | country | 1 | 桌面交互按钮：模式 B · 汤汤 |
| `ROC_wt_btn_tang_2_effect` | Effect | `ROC_scripted_effects.txt:9308-9315` | country | 1 | 脚本效果 |
| `ROC_wt_btn_tang_3_effect` | Effect | `ROC_scripted_effects.txt:9316-9319` | country | 1 | 脚本效果 |
| `ROC_wt_btn_hos_1_effect` | Effect | `ROC_scripted_effects.txt:9322-9329` | country | 1 | 桌面交互按钮：模式 C · 识之律者 |
| `ROC_wt_btn_hos_2_effect` | Effect | `ROC_scripted_effects.txt:9330-9341` | country | 1 | 脚本效果 |
| `ROC_wt_btn_hos_3_effect` | Effect | `ROC_scripted_effects.txt:9342-9347` | country | 1 | 脚本效果 |
| `ROC_sisuitai_grant_collection_3` | Effect | `ROC_scripted_effects.txt:9350-9367` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 1 | 司岁台：岁片加入后安全入库专属藏品（#3 古旧铸物 / #5 酿山河 / #8 《拳经三问》） |
| `ROC_sisuitai_grant_collection_5` | Effect | `ROC_scripted_effects.txt:9368-9385` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 1 | 脚本效果 |
| `ROC_sisuitai_grant_collection_8` | Effect | `ROC_scripted_effects.txt:9386-9403` | country / 数组:KMT_collection_unusing_array,KMT_collection_using_array | 1 | 脚本效果 |
| `ROC_sisuitai_force_open_ui` | Effect | `ROC_scripted_effects.txt:9405-9412` | country | 4 | 脚本效果 |
| `ROC_sync_FROM_subideology_to_ROOT_effect` | Effect | `ROC_scripted_effects.txt:9415-9556` | country | 1 | 将附庸国 FROM 的子意识形态转化为与宗主国 ROOT 相同 |

## ROP（艾尔孚利登王国）

- **统计**：Triggers 0 条 / Effects 0 条 / 合计 0 条；**来源文件**：无专属条目
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`Friendship_mutual_aid_faction` (`ROP_scripted_effects.txt:1`)

## RUS（俄罗斯帝国）

- **统计**：Triggers 0 条 / Effects 5 条 / 合计 5 条；**来源文件**：`UKR_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `UKR_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `RUS_fight_bolsheviks_effect` | Effect | `UKR_scripted_effects.txt:339-368` | country | 5 | [跨文件宿主: UKR_scripted_effects.txt] 脚本效果 |
| `RUS_constitutional_monarchy_win_effect` | Effect | `UKR_scripted_effects.txt:370-376` | country | 2 | [跨文件宿主: UKR_scripted_effects.txt] 脚本效果 |
| `RUS_royalist_win_effect` | Effect | `UKR_scripted_effects.txt:378-422` | country | 2 | [跨文件宿主: UKR_scripted_effects.txt] 脚本效果 |
| `RUS_republican_win_effect` | Effect | `UKR_scripted_effects.txt:424-469` | country | 1 | [跨文件宿主: UKR_scripted_effects.txt] 脚本效果 |
| `RUS_fxs_win_effect` | Effect | `UKR_scripted_effects.txt:471-490` | country | 2 | [跨文件宿主: UKR_scripted_effects.txt] 脚本效果 |

## SAU（沙特阿拉伯王国）

- **统计**：Triggers 0 条 / Effects 6 条 / 合计 6 条；**来源文件**：`adorable_heart_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `adorable_heart_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `SAU_sanyong_chuanbo_up` | Effect | `adorable_heart_scripted_effects.txt:95-144` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 三勇教增加 |
| `SAU_sanyong_chuanbo_donw` | Effect | `adorable_heart_scripted_effects.txt:147-191` | country | 1 | [跨文件宿主: adorable_heart_scripted_effects.txt] 三勇教下降 |
| `SAU_shiyou_lirun_UP` | Effect | `adorable_heart_scripted_effects.txt:194-301` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 石油利润上升 |
| `SAU_shiyou_lirun_down` | Effect | `adorable_heart_scripted_effects.txt:304-411` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 石油利润下降 |
| `kaicai_feiyong_up` | Effect | `adorable_heart_scripted_effects.txt:414-454` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 租赁费用增加 |
| `kaicai_feiyong_donw` | Effect | `adorable_heart_scripted_effects.txt:457-492` | country | 0 | [跨文件宿主: adorable_heart_scripted_effects.txt] 租赁费用减少 |

## SOV（苏联（苏维埃社会主义共和国联盟））

- **统计**：Triggers 9 条 / Effects 79 条 / 合计 88 条；**来源文件**：`SOV_Politburo_scripted_effects.txt`, `SOV_scripted_effects.txt`, `SOV_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`is_stronger_than_ROOT_and_not_vulnerable` (`SOV_scripted_triggers.txt:55`), `is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength` (`SOV_scripted_triggers.txt:61`), `faction_leader_is_stronger_than_ROOT_and_not_vulnerable` (`SOV_scripted_triggers.txt:86`), `faction_leader_is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength` (`SOV_scripted_triggers.txt:112`), `overlord_is_stronger_than_ROOT_and_not_vulnerable` (`SOV_scripted_triggers.txt:169`), `overlord_is_stronger_than_ROOT_and_not_vulnerable_consider_naval_strength` (`SOV_scripted_triggers.txt:179`), `default_attack_AI_trigger_FROM` (`SOV_scripted_triggers.txt:206`), `default_attack_AI_trigger_FROM_consider_naval_strength` (`SOV_scripted_triggers.txt:214`), `gain_comintern_arms_aid` (`SOV_scripted_effects.txt:1137`), `comecon_effect` (`SOV_scripted_effects.txt:1685`), `comecon_leader_modifier_effect` (`SOV_scripted_effects.txt:1699`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `SOV_propaganda_poster_slot_available` | Trigger | `SOV_scripted_triggers.txt:1-10` | country / 入参:SOV_poster_center_icon_frame,SOV_poster_left_icon_frame,SOV_poster_right_icon_frame | 23 | 宣传海报槽位管理 |
| `SOV_inadequately_prepared_collectivization` | Trigger | `SOV_scripted_triggers.txt:12-23` | country | 26 | 条件判定 |
| `is_SOV_always_path_plan` | Trigger | `SOV_scripted_triggers.txt:25-52` | country | 1 | 条件判定 |
| `is_Central_Asian_states` | Trigger | `SOV_scripted_triggers.txt:222-235` | state | 0 | 条件判定 |
| `is_surplus_Central_Asian_state` | Trigger | `SOV_scripted_triggers.txt:237-244` | state | 0 | 条件判定 |
| `is_russia_tag` | Trigger | `SOV_scripted_triggers.txt:246-257` | country | 25 | 条件判定 |
| `is_russia_uniter_tag` | Trigger | `SOV_scripted_triggers.txt:259-269` | country | 63 | 条件判定 |
| `has_SOV_comecon_buff` | Trigger | `SOV_scripted_triggers.txt:271-276` | country | 34 | 条件判定 |
| `SOV_we_want_to_send_ultimatums` | Trigger | `SOV_scripted_triggers.txt:279-296` | country | 15 | 一些不加会报错的原版内容 |
| `SOV_Calculate_impact` | Effect | `SOV_Politburo_scripted_effects.txt:1-229` | country / 入参:SOV_Leningrad_live,SOV_Moscow_live,SOV_magic_live | 12 | 脚本效果 |
| `SOV_orthodox_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:232-237` | country | 0 | 正统派 |
| `SOV_orthodox_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:239-244` | country | 0 | 脚本效果 |
| `SOV_orthodox_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:246-251` | country | 0 | 脚本效果 |
| `SOV_orthodox_dead` | Effect | `SOV_Politburo_scripted_effects.txt:253-256` | country | 1 | 脚本效果 |
| `SOV_orthodox_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:258-261` | country | 1 | 脚本效果 |
| `SOV_Moscow_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:265-270` | country | 0 | 莫斯科派 |
| `SOV_Moscow_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:272-277` | country | 1 | 脚本效果 |
| `SOV_Moscow_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:279-284` | country | 0 | 脚本效果 |
| `SOV_Moscow_dead` | Effect | `SOV_Politburo_scripted_effects.txt:286-289` | country | 1 | 脚本效果 |
| `SOV_Moscow_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:291-294` | country | 2 | 脚本效果 |
| `SOV_magic_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:297-302` | country | 3 | 魔法派 |
| `SOV_magic_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:304-309` | country | 1 | 脚本效果 |
| `SOV_magic_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:311-316` | country | 0 | 脚本效果 |
| `SOV_magic_dead` | Effect | `SOV_Politburo_scripted_effects.txt:318-321` | country | 1 | 脚本效果 |
| `SOV_magic_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:323-326` | country | 1 | 脚本效果 |
| `SOV_reunion_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:329-334` | country | 4 | 整合运动派 |
| `SOV_reunion_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:336-341` | country | 0 | 脚本效果 |
| `SOV_reunion_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:343-348` | country | 0 | 脚本效果 |
| `SOV_reunion_dead` | Effect | `SOV_Politburo_scripted_effects.txt:350-353` | country | 1 | 脚本效果 |
| `SOV_reunion_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:355-358` | country | 0 | 脚本效果 |
| `SOV_youth_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:362-367` | country | 0 | 青年派 |
| `SOV_youth_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:369-374` | country | 0 | 脚本效果 |
| `SOV_youth_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:376-381` | country | 0 | 脚本效果 |
| `SOV_youth_dead` | Effect | `SOV_Politburo_scripted_effects.txt:383-386` | country | 0 | 脚本效果 |
| `SOV_youth_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:388-391` | country | 0 | 脚本效果 |
| `SOV_military_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:394-399` | country | 4 | 总参派 |
| `SOV_military_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:401-406` | country | 0 | 脚本效果 |
| `SOV_military_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:408-413` | country | 0 | 脚本效果 |
| `SOV_military_dead` | Effect | `SOV_Politburo_scripted_effects.txt:415-418` | country | 0 | 脚本效果 |
| `SOV_military_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:420-423` | country | 0 | 脚本效果 |
| `SOV_Leningrad_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:426-431` | country | 0 | 列宁格勒派 |
| `SOV_Leningrad_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:433-438` | country | 0 | 脚本效果 |
| `SOV_Leningrad_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:440-445` | country | 0 | 脚本效果 |
| `SOV_Leningrad_dead` | Effect | `SOV_Politburo_scripted_effects.txt:447-450` | country | 1 | 脚本效果 |
| `SOV_Leningrad_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:452-455` | country | 0 | 脚本效果 |
| `SOV_truth_start_to_favor_Sakura_path` | Effect | `SOV_Politburo_scripted_effects.txt:458-463` | country | 2 | 真理派 |
| `SOV_truth_start_to_favor_centrist` | Effect | `SOV_Politburo_scripted_effects.txt:465-470` | country | 1 | 脚本效果 |
| `SOV_truth_start_to_favor_opposition` | Effect | `SOV_Politburo_scripted_effects.txt:472-477` | country | 0 | 脚本效果 |
| `SOV_truth_dead` | Effect | `SOV_Politburo_scripted_effects.txt:479-482` | country | 0 | 脚本效果 |
| `SOV_truth_conformity` | Effect | `SOV_Politburo_scripted_effects.txt:484-487` | country | 1 | 脚本效果 |
| `SOV_change_faction_loyalty` | Effect | `SOV_Politburo_scripted_effects.txt:490-626` | country / 入参:SOV_Leningrad_live,SOV_Leningrad_party_loyalty_var,SOV_Moscow_live | 3 | 操作 |
| `SOV_change_faction_influence` | Effect | `SOV_Politburo_scripted_effects.txt:628-765` | country / 入参:SOV_Leningrad_live,SOV_Leningrad_party_influence_var,SOV_Moscow_live | 5 | 脚本效果 |
| `add_all_party_10_loyalty` | Effect | `SOV_Politburo_scripted_effects.txt:785-834` | country / 入参:SOV_Leningrad_party_loyalty_var,SOV_Moscow_party_loyalty_var,SOV_magic_party_loyalty_var | 1 | 脚本效果 |
| `SOV_remove_all_head_of_government` | Effect | `SOV_Politburo_scripted_effects.txt:836-846` | country | 9 | 脚本效果 |
| `SOV_remove_all_power_leader` | Effect | `SOV_Politburo_scripted_effects.txt:848-855` | country | 6 | 脚本效果 |
| `SOV_Sakura_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:857-889` | country | 0 | 脚本效果 |
| `SOV_Sonia_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:891-923` | country | 3 | 脚本效果 |
| `SOV_Talulah_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:925-956` | country | 1 | 脚本效果 |
| `SOV_Katyusha_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:958-989` | country | 0 | 脚本效果 |
| `SOV_Avrora_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:991-1022` | country | 1 | 脚本效果 |
| `SOV_Anna_come_to_power` | Effect | `SOV_Politburo_scripted_effects.txt:1024-1055` | country | 1 | 脚本效果 |
| `SOV_balance_calculation` | Effect | `SOV_Politburo_scripted_effects.txt:1057-1062` | country | 48 | 脚本效果 |
| `SOV_wind_shift_form_reunion` | Effect | `SOV_Politburo_scripted_effects.txt:1064-1079` | country / 入参:SOV_sakura_path_progress_var | 2 | 脚本效果 |
| `SOV_promote_regional_development` | Effect | `SOV_scripted_effects.txt:2-99` | state | 159 | 提升地区类型 |
| `SOV_deal_with_plague_reduce` | Effect | `SOV_scripted_effects.txt:102-131` | country | 4 | 瘟疫削减 |
| `SOV_deal_with_plague_deteriorate` | Effect | `SOV_scripted_effects.txt:134-167` | country | 3 | 瘟疫恶化 |
| `SOV_worsen_investment_shortage` | Effect | `SOV_scripted_effects.txt:170-203` | country | 0 | 经济危机加重 |
| `SOV_pay_5_hundred` | Effect | `SOV_scripted_effects.txt:205-222` | country / 入参:ubs_save | 2 | 脚本效果 |
| `SOV_pay_a_debt` | Effect | `SOV_scripted_effects.txt:224-238` | country / 入参:ubs_save | 1 | 脚本效果 |
| `SOV_ease_investment_shortage` | Effect | `SOV_scripted_effects.txt:240-258` | country | 1 | 脚本效果 |
| `SOV_exploitation_of_peasants` | Effect | `SOV_scripted_effects.txt:261-307` | country | 7 | 征粮！ |
| `SOV_allowance_of_peasants` | Effect | `SOV_scripted_effects.txt:309-328` | country | 3 | 脚本效果 |
| `SOV_incipient_land_reform_effect` | Effect | `SOV_scripted_effects.txt:330-363` | country | 5 | 脚本效果 |
| `SOV_achievement_propaganda_counter_effect` | Effect | `SOV_scripted_effects.txt:366-378` | country / 入参:propaganda_counter | 23 | 宣传鼓动部 |
| `SOV_pick_propaganda_campaign_slot_effect` | Effect | `SOV_scripted_effects.txt:379-447` | country / 入参:SOV_poster_center_icon_frame,SOV_poster_left_icon_frame,SOV_poster_right_icon_frame | 23 | Ageing posters |
| `SOV_reset_propaganda_campaign_slot_effect` | Effect | `SOV_scripted_effects.txt:448-479` | country / 入参:SOV_poster_center_icon_frame,SOV_poster_left_icon_frame,SOV_poster_right_icon_frame | 23 | Clear aged posters |
| `SOV_unlock_propaganda_campaign_slot_effect` | Effect | `SOV_scripted_effects.txt:480-498` | country / 入参:SOV_poster_center_icon_frame,SOV_poster_left_icon_frame | 3 | 宣传海报槽位管理 |
| `SOV_disintegration_of_the_Soviet_Union` | Effect | `SOV_scripted_effects.txt:500-684` | country | 6 | 西伯利亚 |
| `SOV_exile_characters_to_SIB` | Effect | `SOV_scripted_effects.txt:686-760` | character | 1 | has_character_flag = SOV_magical_society_club_character |
| `SOV_exile_characters_to_EAM` | Effect | `SOV_scripted_effects.txt:762-1087` | character | 1 | 脚本效果 |
| `SOV_get_magical_society_club_characters` | Effect | `SOV_scripted_effects.txt:1089-1101` | country | 4 | 脚本效果 |
| `SOV_new_members_join_comecon` | Effect | `SOV_scripted_effects.txt:1103-1126` | country / 数组:global.comecon_member | 0 | array = global.comecon_member |
| `SOV_members_remove_comecon` | Effect | `SOV_scripted_effects.txt:1128-1135` | country / 数组:global.comecon_member | 0 | 脚本效果 |
| `SOV_flexible_economic_policy` | Effect | `SOV_scripted_effects.txt:1160-1226` | country / 入参:ubs_save | 1 | 经济指标/危机修正更新 |
| `SOV_great_patriotic_war_effect` | Effect | `SOV_scripted_effects.txt:1228-1321` | country | 0 | 脚本效果 |
| `willow_AI_add_design_base_plate` | Effect | `SOV_scripted_effects.txt:1323-1516` | country | 1 | ai设计底板 |
| `SOV_CMEA_investment_button_click_effect` | Effect | `SOV_scripted_effects.txt:1518-1533` | country / 数组:global.SOV_CMEA_Investment_pools_history,global.SOV_CMEA_Investment_pools_history_financial_aid | 1 | 脚本效果 |
| `SOV_CMEA_apply_button_click_effect` | Effect | `SOV_scripted_effects.txt:1535-1564` | country / 数组:global.SOV_CMEA_Investment_pools_history,global.SOV_CMEA_Investment_pools_history_financial_aid | 1 | 脚本效果 |

## SWE（瑞典王国）

- **统计**：Triggers 0 条 / Effects 8 条 / 合计 8 条；**来源文件**：`SWE_scripted_effects.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`NORDIC_other_country` (`SWE_scripted_triggers.txt:1`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `SWE_Valhalla_SET_VAR_initialize` | Effect | `SWE_scripted_effects.txt:1-20` | country | 6 | 脚本效果 |
| `SWE_Calculate_the_level_of_infrastructure` | Effect | `SWE_scripted_effects.txt:22-30` | country | 1 | 计算基建水平 |
| `SWE_Launched_the_First_Five_Year_Plan` | Effect | `SWE_scripted_effects.txt:32-89` | country / 入参:SWE_Five_year_plan_task_01,SWE_Five_year_plan_task_02,SWE_Five_year_plan_task_03 | 1 | 一五计划，启动！ |
| `SWE_Alleviate_the_Great_Depression` | Effect | `SWE_scripted_effects.txt:91-139` | country | 7 | 缓解大萧条 |
| `SWE_Form_a_cabinet_effect` | Effect | `SWE_scripted_effects.txt:141-214` | country / 入参:SWE_Political_struggle_LEFT_var,SWE_Political_struggle_MIDDLE_var | 1 | 组建内阁 |
| `SWE_Form_a_new_government` | Effect | `SWE_scripted_effects.txt:216-268` | country | 4 | 组建新政府(战胜) |
| `SWE_Sgathaich_stepped_down` | Effect | `SWE_scripted_effects.txt:270-316` | country | 1 | 斯卡哈下台 |
| `SWE_Form_a_new_government_Fail` | Effect | `SWE_scripted_effects.txt:318-440` | country | 4 | 组建新政府(战败) |

## SWI（瑞士）

- **统计**：Triggers 2 条 / Effects 0 条 / 合计 2 条；**来源文件**：`SWI_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `SWI_bba` | Trigger | `SWI_scripted_triggers.txt:1-3` | country | 0 | 条件判定 |
| `SWI_bba_lar` | Trigger | `SWI_scripted_triggers.txt:5-7` | country | 4 | 条件判定 |

## TAM（特雷森独立州）

- **统计**：Triggers 24 条 / Effects 22 条 / 合计 46 条；**来源文件**：`TAM_scripted_effects.txt`, `TAM_scripted_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `is_tresen_tag` | Trigger | `TAM_scripted_triggers.txt:1-18` | country | 1 | 条件判定 |
| `AH_control_all_tresen_state` | Trigger | `TAM_scripted_triggers.txt:20-57` | country | 1 | 条件判定 |
| `TAM_champion_slot_available` | Trigger | `TAM_scripted_triggers.txt:59-71` | country / 入参:TAM_champion_slot_A,TAM_champion_slot_B,TAM_champion_slot_C | 13 | 条件判定 |
| `TAM_TAM_south_zone` | Trigger | `TAM_scripted_triggers.txt:74-85` | state | 2 | 特雷森南部地区 |
| `TAM_TAM_east_zone` | Trigger | `TAM_scripted_triggers.txt:87-98` | state | 2 | 特雷森东部地区 |
| `TAM_TAM_west_zone` | Trigger | `TAM_scripted_triggers.txt:100-111` | state | 2 | 特雷森西部地区 |
| `TAM_TAM_north_zone` | Trigger | `TAM_scripted_triggers.txt:113-124` | state | 2 | 特雷森北部地区 |
| `TAM_TAM_407_zone` | Trigger | `TAM_scripted_triggers.txt:127-136` | state | 9 | 特雷森塔什干地区 |
| `TAM_TAM_405_zone` | Trigger | `TAM_scripted_triggers.txt:138-147` | state | 8 | 特雷森布哈拉地区 |
| `TAM_TAM_584_zone` | Trigger | `TAM_scripted_triggers.txt:149-158` | state | 8 | 特雷森里海地区 |
| `TAM_TAM_589_zone` | Trigger | `TAM_scripted_triggers.txt:160-169` | state | 8 | 特雷森维尔尼地区 |
| `TAM_TAM_zone` | Trigger | `TAM_scripted_triggers.txt:172-205` | state | 42 | 特雷森南特雷森地区 特雷森开局27省 |
| `TAM_AFG_zone` | Trigger | `TAM_scripted_triggers.txt:207-224` | state | 17 | 特雷森美浦地区 美浦开局10省 |
| `TAM_PER_zone` | Trigger | `TAM_scripted_triggers.txt:226-256` | state | 19 | 特雷森栗东地区 栗东开局24省 |
| `TAM_PAK_zone` | Trigger | `TAM_scripted_triggers.txt:258-279` | state | 0 | 特雷森林巴姆地区 |
| `TAM_KAZ_zone` | Trigger | `TAM_scripted_triggers.txt:282-300` | state | 0 | 特雷森北特雷森地区 |
| `TAM_RAJ_zone` | Trigger | `TAM_scripted_triggers.txt:302-328` | state | 0 | 特雷森汗国德里直属地  帖木儿只控制了以下省份，并非全部区域 |
| `TAM_TUR_zone` | Trigger | `TAM_scripted_triggers.txt:331-362` | state | 0 | 特雷森汗国中东直属地  帖木儿只控制了以下省份，并非全部区域 |
| `TAM_bop_end_blue_rise` | Trigger | `TAM_scripted_triggers.txt:364-373` | country | 1 | 政治斗争结束 |
| `TAM_bop_end_white_rise` | Trigger | `TAM_scripted_triggers.txt:375-384` | country | 1 | 条件判定 |
| `TAM_bop_end_SOV_road` | Trigger | `TAM_scripted_triggers.txt:385-393` | country | 1 | 条件判定 |
| `TAM_bop_end_mid_road` | Trigger | `TAM_scripted_triggers.txt:394-410` | country | 1 | 条件判定 |
| `TAM_bop_end_local_road` | Trigger | `TAM_scripted_triggers.txt:411-419` | country | 1 | 条件判定 |
| `TAM_days_as_usual` | Trigger | `TAM_scripted_triggers.txt:422-432` | country | 0 | 特雷森平稳如常 |
| `TAM_win_civwar` | Effect | `TAM_scripted_effects.txt:1-4` | country | 0 | 内战事件/部队/结算脚本 |
| `TAM_win_civwar_2` | Effect | `TAM_scripted_effects.txt:9-12` | country | 0 | 内战事件/部队/结算脚本 |
| `TAM_get_Reunit_Tresen_country_super_event` | Effect | `TAM_scripted_effects.txt:15-56` | country | 2 | 统一超事件 |
| `TAM_bop_left` | Effect | `TAM_scripted_effects.txt:141-153` | country | 40 | 党争平衡移动 |
| `TAM_bop_left_timed` | Effect | `TAM_scripted_effects.txt:154-181` | country | 15 | 脚本效果 |
| `TAM_bop_right_timed` | Effect | `TAM_scripted_effects.txt:182-206` | country | 15 | 脚本效果 |
| `TAM_bop_right` | Effect | `TAM_scripted_effects.txt:207-219` | country | 44 | 脚本效果 |
| `TAM_bop_mid` | Effect | `TAM_scripted_effects.txt:220-246` | country | 15 | 脚本效果 |
| `TAM_bop_mid_focus` | Effect | `TAM_scripted_effects.txt:247-297` | country | 15 | 脚本效果 |
| `TAM_bop_right_drop_one` | Effect | `TAM_scripted_effects.txt:298-611` | country | 2 | 脚本效果 |
| `TAM_bop_left_drop_one` | Effect | `TAM_scripted_effects.txt:612-925` | country | 2 | 脚本效果 |
| `TAM_bop_drop_all` | Effect | `TAM_scripted_effects.txt:926-1697` | country | 4 | 脚本效果 |
| `TAM_bop_end_road` | Effect | `TAM_scripted_effects.txt:1699-1734` | country | 1 | 党争结果 |
| `TAM_For_the_Mortal_ex` | Effect | `TAM_scripted_effects.txt:1736-1751` | country | 0 | 彩蛋触发 |
| `TAM_champion_slot_set` | Effect | `TAM_scripted_effects.txt:1754-1785` | country / 入参:TAM_champion_slot_A,TAM_champion_slot_B,TAM_champion_slot_C | 13 | 特雷森锦标赛 |
| `TAM_champion_slot_clr` | Effect | `TAM_scripted_effects.txt:1786-1817` | country / 入参:TAM_champion_slot_A,TAM_champion_slot_B,TAM_champion_slot_C | 13 | 脚本效果 |
| `TAM_champion_slot_unlock` | Effect | `TAM_scripted_effects.txt:1818-1835` | country / 入参:TAM_champion_slot_B | 4 | 脚本效果 |
| `TAM_ability_add_1` | Effect | `TAM_scripted_effects.txt:1850-1868` | country | 22 | 马娘冠军计划 |
| `TAM_clr_head_of_government` | Effect | `TAM_scripted_effects.txt:1870-1885` | country | 14 | 清除所有可能的副领袖 （只清除TAM可能有的副领袖） |
| `TAM_Famine_up` | Effect | `TAM_scripted_effects.txt:1887-1947` | country | 0 | 饥荒升降级 |
| `TAM_Famine_down` | Effect | `TAM_scripted_effects.txt:1948-2008` | country | 15 | 降级 |
| `TAM_annexation_TAM_CONQ` | Effect | `TAM_scripted_effects.txt:2010-2353` | country | 1 | 特雷森的命运 |

## TRB（海尔维第亚）

- **统计**：Triggers 0 条 / Effects 4 条 / 合计 4 条；**来源文件**：`TRB_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `TRB_clamp_dem_gain_effect` | Effect | `TRB_scripted_effects.txt:1-55` | country / 入参:TRB_lib_support | 5 | 限制变量数值上下界 |
| `TRB_clamp_lib_gain_effect` | Effect | `TRB_scripted_effects.txt:57-111` | country / 入参:TRB_dem_support | 5 | 限制变量数值上下界 |
| `TRB_clamp_rad_change_effect` | Effect | `TRB_scripted_effects.txt:113-198` | country / 入参:TRB_dem_support,TRB_lib_support | 15 | 限制变量数值上下界 |
| `TRB_Remove_all_ideas` | Effect | `TRB_scripted_effects.txt:200-207` | country | 4 | 批量清除相关民族精神 |

## TRY（圣三一综合学园）

- **统计**：Triggers 0 条 / Effects 6 条 / 合计 6 条；**来源文件**：`Kivotos_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Kivotos_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `TRY_Factions_ideas_end` | Effect | `Kivotos_scripted_effects.txt:908-927` | country | 0 | [跨文件宿主: Kivotos_scripted_effects.txt] 脚本效果 |
| `TRY_Factions_intensify` | Effect | `Kivotos_scripted_effects.txt:928-954` | country | 0 | [跨文件宿主: Kivotos_scripted_effects.txt] 脚本效果 |
| `TRY_factions_power_check_scripted_effect` | Effect | `Kivotos_scripted_effects.txt:955-959` | country | 0 | [跨文件宿主: Kivotos_scripted_effects.txt] 脚本效果 |
| `TRY_leader_power_check_subse` | Effect | `Kivotos_scripted_effects.txt:961-1096` | country / 入参:TRY_Teaparty_enable | 1 | [跨文件宿主: Kivotos_scripted_effects.txt] 检测主办者与特殊特质 |
| `TRY_factions_power_check_subse` | Effect | `Kivotos_scripted_effects.txt:1098-1246` | country / 入参:TRY_A_enable,TRY_leader_num,TRY_other_faction_1_num | 1 | [跨文件宿主: Kivotos_scripted_effects.txt] 检测力量占比 |
| `TRY_decision_opinion_check_subse` | Effect | `Kivotos_scripted_effects.txt:1248-1411` | country / 入参:TRY_A_enable,TRY_A_opinion,TRY_F_opinion | 1 | [跨文件宿主: Kivotos_scripted_effects.txt] 检测事务支持率 |

## TUR（土耳其联邦）

- **统计**：Triggers 7 条 / Effects 62 条 / 合计 69 条；**来源文件**：`Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt`, `TUR_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `Middle_East_scripted_effects.txt`, `Middle_East_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`AH_init_ankara_agreement` (`Middle_East_scripted_effects.txt:2617`), `AH_join_ankara_agreement` (`Middle_East_scripted_effects.txt:2623`), `ankara_agreement_effect` (`Middle_East_scripted_effects.txt:2631`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `TUR_prime_minister_is_free` | Trigger | `Middle_East_scripted_triggers.txt:45-56` | country | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] has_idea = TUR_celal_bayar |
| `TUR_vatican_struggle` | Trigger | `Middle_East_scripted_triggers.txt:58-71` | country | 27 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `TUR_if_Lisa_back_home` | Trigger | `Middle_East_scripted_triggers.txt:73-82` | country | 5 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `TUR_has_removed_all_disorganisation` | Trigger | `Middle_East_scripted_triggers.txt:84-119` | country | 1 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `TUR_kemalist_army_officers_active` | Trigger | `Middle_East_scripted_triggers.txt:121-143` | country | 12 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `TUR_cannot_form_kurdish_collaboration_government` | Trigger | `Middle_East_scripted_triggers.txt:145-153` | country | 0 | [跨文件宿主: Middle_East_scripted_triggers.txt] 条件判定 |
| `TUR_not_in_economy_crisis` | Trigger | `Middle_East_scripted_triggers.txt:155-165` | country | 1 | [跨文件宿主: Middle_East_scripted_triggers.txt] 经济指标/危机修正更新 |
| `TUR_modifier_influence_modifier` | Effect | `Middle_East_scripted_effects.txt:330-370` | country | 32 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_modifier_attitude_modifier` | Effect | `Middle_East_scripted_effects.txt:372-493` | country / 入参:TUR_ACE_attitude,TUR_BH_attitude,TUR_MV_attitude | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_check_influence` | Effect | `Middle_East_scripted_effects.txt:495-587` | country / 入参:ACE_progress_frame,BH_progress_frame,MV_progress_frame | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_small_up` | Effect | `Middle_East_scripted_effects.txt:589-592` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_small_up` | Effect | `Middle_East_scripted_effects.txt:594-597` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_small_up` | Effect | `Middle_East_scripted_effects.txt:599-602` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_small_up` | Effect | `Middle_East_scripted_effects.txt:604-607` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_medium_up` | Effect | `Middle_East_scripted_effects.txt:609-612` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_medium_up` | Effect | `Middle_East_scripted_effects.txt:614-617` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_medium_up` | Effect | `Middle_East_scripted_effects.txt:619-622` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_medium_up` | Effect | `Middle_East_scripted_effects.txt:624-627` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_large_up` | Effect | `Middle_East_scripted_effects.txt:629-632` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_large_up` | Effect | `Middle_East_scripted_effects.txt:634-637` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_large_up` | Effect | `Middle_East_scripted_effects.txt:639-642` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_large_up` | Effect | `Middle_East_scripted_effects.txt:644-647` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_super_up` | Effect | `Middle_East_scripted_effects.txt:649-652` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_super_up` | Effect | `Middle_East_scripted_effects.txt:654-657` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_super_up` | Effect | `Middle_East_scripted_effects.txt:659-662` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_super_up` | Effect | `Middle_East_scripted_effects.txt:664-667` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_small_down` | Effect | `Middle_East_scripted_effects.txt:669-672` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_small_down` | Effect | `Middle_East_scripted_effects.txt:674-677` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_small_down` | Effect | `Middle_East_scripted_effects.txt:679-682` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_small_down` | Effect | `Middle_East_scripted_effects.txt:684-687` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_medium_down` | Effect | `Middle_East_scripted_effects.txt:689-692` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_medium_down` | Effect | `Middle_East_scripted_effects.txt:694-697` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_medium_down` | Effect | `Middle_East_scripted_effects.txt:699-702` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_medium_down` | Effect | `Middle_East_scripted_effects.txt:704-707` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_large_down` | Effect | `Middle_East_scripted_effects.txt:709-712` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_large_down` | Effect | `Middle_East_scripted_effects.txt:714-717` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_large_down` | Effect | `Middle_East_scripted_effects.txt:719-722` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_large_down` | Effect | `Middle_East_scripted_effects.txt:724-727` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_MV_influence_super_down` | Effect | `Middle_East_scripted_effects.txt:729-732` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_ACE_influence_super_down` | Effect | `Middle_East_scripted_effects.txt:734-737` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_TCI_influence_super_down` | Effect | `Middle_East_scripted_effects.txt:739-742` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_BH_influence_super_down` | Effect | `Middle_East_scripted_effects.txt:744-747` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_set_economy_initial_balance` | Effect | `Middle_East_scripted_effects.txt:749-754` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 经济指标/危机修正更新 |
| `TUR_EI_increase_RICo_influence_low` | Effect | `Middle_East_scripted_effects.txt:756-762` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_RICo_influence_med` | Effect | `Middle_East_scripted_effects.txt:764-770` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_RICo_influence_high` | Effect | `Middle_East_scripted_effects.txt:772-778` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_EMCo_influence_low` | Effect | `Middle_East_scripted_effects.txt:781-787` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_EMCo_influence_med` | Effect | `Middle_East_scripted_effects.txt:789-795` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_EMCo_influence_high` | Effect | `Middle_East_scripted_effects.txt:797-803` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_IsBank_influence_low` | Effect | `Middle_East_scripted_effects.txt:806-812` | country | 1 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_IsBank_influence_med` | Effect | `Middle_East_scripted_effects.txt:814-820` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_EI_increase_IsBank_influence_high` | Effect | `Middle_East_scripted_effects.txt:822-828` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_Tangle_calcXY` | Effect | `Middle_East_scripted_effects.txt:836-880` | country | 10 | [跨文件宿主: Middle_East_scripted_effects.txt] Below is from WRRF in The New Order. |
| `TUR_remove_all_SL` | Effect | `Middle_East_scripted_effects.txt:883-899` | country | 2 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_renovate_PS_gui` | Effect | `Middle_East_scripted_effects.txt:901-905` | country | 6 | [跨文件宿主: Middle_East_scripted_effects.txt] 刷新自定义 GUI 界面状态/图标帧 |
| `TUR_renovate_MR_gui` | Effect | `Middle_East_scripted_effects.txt:907-935` | country / 入参:TUR_mech_attack_factor,TUR_mech_combat_factor,TUR_mech_defence_factor | 4 | [跨文件宿主: Middle_East_scripted_effects.txt] 刷新自定义 GUI 界面状态/图标帧 |
| `TUR_load_mech_troop` | Effect | `Middle_East_scripted_effects.txt:937-1016` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_delall_mech_troop` | Effect | `Middle_East_scripted_effects.txt:1018-1027` | country | 0 | [跨文件宿主: Middle_East_scripted_effects.txt] 脚本效果 |
| `TUR_create_MECC` | Effect | `TUR_scripted_effects.txt:1-4` | country | 0 | add_to_faction = TUR |
| `TUR_init_HC_gui` | Effect | `TUR_scripted_effects.txt:6-26` | country / 入参:TUR_house_of_cards_head_array / 数组:TUR_house_of_cards_head_array,TUR_house_of_cards_others_array | 1 | 刷新自定义 GUI 界面状态/图标帧 |
| `TUR_economic_crisis_down` | Effect | `TUR_scripted_effects.txt:28-82` | country | 11 | 经济指标/危机修正更新 |
| `TUR_kemalist_loyalty_and_power_update_effect` | Effect | `TUR_scripted_effects.txt:85-294` | country / 入参:TUR_kemalist_officers_loyalty,TUR_kemalist_power_variable,current_officer_spirit | 4 | Turkish Kemalist Loyalty and Power Check |
| `TUR_kemalist_refresh_effect` | Effect | `TUR_scripted_effects.txt:297-390` | country | 2 | Turkish Kemalist Officer Spirit Refresh |
| `remove_TUR_all_SL_ideas` | Effect | `TUR_scripted_effects.txt:392-453` | country | 1 | 脚本效果 |
| `TUR_remove_kemalist_army_officers` | Effect | `TUR_scripted_effects.txt:455-516` | country | 0 | 脚本效果 |
| `TUR_add_kemalist_army_officers_influence` | Effect | `TUR_scripted_effects.txt:518-541` | country / 入参:TUR_kemalist_power_variable | 1 | 脚本效果 |
| `TUR_subtract_kemalist_army_officers_influence` | Effect | `TUR_scripted_effects.txt:543-566` | country / 入参:TUR_kemalist_power_variable | 0 | 脚本效果 |
| `TUR_add_kemalist_army_officers_loyalty` | Effect | `TUR_scripted_effects.txt:568-585` | country / 入参:TUR_kemalist_officers_loyalty | 0 | 脚本效果 |
| `TUR_subtract_kemalist_army_officers_loyalty` | Effect | `TUR_scripted_effects.txt:587-604` | country / 入参:TUR_kemalist_officers_loyalty | 1 | 脚本效果 |

## UKR（乌克兰）

- **统计**：Triggers 0 条 / Effects 4 条 / 合计 4 条；**来源文件**：`UKR_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `UKR_cultivated_land` | Effect | `UKR_scripted_effects.txt:2-27` | country | 3 | 乌克兰农业 |
| `UKR_machine_bureau_up` | Effect | `UKR_scripted_effects.txt:29-62` | country | 4 | 乌克兰工业 |
| `UKR_become_great` | Effect | `UKR_scripted_effects.txt:64-142` | country | 4 | 变身 |
| `UKR_become_great_end` | Effect | `UKR_scripted_effects.txt:144-337` | country | 4 | 变身成功 |

## USA（精灵圣教国）

- **统计**：Triggers 0 条 / Effects 17 条 / 合计 17 条；**来源文件**：`USA_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `USA_unit_NA_effect` | Effect | `USA_scripted_effects.txt:1-17` | country | 1 | 脚本效果 |
| `USA_Prosperity_since_the_war_level_up` | Effect | `USA_scripted_effects.txt:19-47` | country | 10 | 脚本效果 |
| `USA_spirit_red_army_level_up` | Effect | `USA_scripted_effects.txt:49-95` | country | 0 | 脚本效果 |
| `USA_Breaking_point_level_down` | Effect | `USA_scripted_effects.txt:97-231` | country | 42 | 脚本效果 |
| `USA_Breaking_point_clear` | Effect | `USA_scripted_effects.txt:233-324` | country | 3 | 脚本效果 |
| `USA_Protect_workers_interests_level_up` | Effect | `USA_scripted_effects.txt:326-345` | country | 2 | 脚本效果 |
| `USA_Rebuild_home_level_down` | Effect | `USA_scripted_effects.txt:347-435` | country | 35 | 脚本效果 |
| `USA_Rebuild_home_clear` | Effect | `USA_scripted_effects.txt:437-498` | country | 0 | 脚本效果 |
| `USA_Lexington_cuming` | Effect | `USA_scripted_effects.txt:500-611` | country | 4 | 脚本效果 |
| `USA_Ship_orders_BB` | Effect | `USA_scripted_effects.txt:613-665` | country | 1 | 脚本效果 |
| `USA_Ship_orders_CV` | Effect | `USA_scripted_effects.txt:667-719` | country | 1 | 脚本效果 |
| `USA_Ship_orders_CACL` | Effect | `USA_scripted_effects.txt:721-773` | country | 2 | 脚本效果 |
| `USA_Ship_orders_DD` | Effect | `USA_scripted_effects.txt:775-827` | country | 1 | 脚本效果 |
| `USA_Ship_orders_DD_2` | Effect | `USA_scripted_effects.txt:829-881` | country | 1 | 脚本效果 |
| `USA_USF_oob` | Effect | `USA_scripted_effects.txt:883-1114` | country | 0 | 脚本效果 |
| `USA_resistance_of_establishment_level_down` | Effect | `USA_scripted_effects.txt:1116-1151` | country | 4 | 脚本效果 |
| `USA_resistance_of_Church_level_down` | Effect | `USA_scripted_effects.txt:1153-1188` | country | 4 | 脚本效果 |

## WUH（湖广（武汉镇守府））

- **统计**：Triggers 0 条 / Effects 33 条 / 合计 33 条；**来源文件**：`WUH_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `WUH_remove_all_ideas` | Effect | `WUH_scripted_effects.txt:1-12` | country | 18 | 批量清除相关民族精神 |
| `WUH_purge_old_warlord_characters` | Effect | `WUH_scripted_effects.txt:16-41` | country | 1 | 清算天地盟（旧军阀派系）全部17名人物 |
| `WUH_purge_legacy_beiyang_warlords` | Effect | `WUH_scripted_effects.txt:44-54` | country | 1 | 可选辅助：清算旧督军府保留人物（孙传芳、何健） |
| `WUH_purge_shenbing_characters` | Effect | `WUH_scripted_effects.txt:57-81` | country | 2 | 清算神兵小将派系（12名核心人物 + 4只神兵兽） |
| `WUH_unlock_shenbing_cabinet` | Effect | `WUH_scripted_effects.txt:84-87` | country | 17 | 解锁神兵小将派系内阁 |
| `WUH_unlock_mansui_cabinet` | Effect | `WUH_scripted_effects.txt:90-93` | country | 10 | 解锁满穗派系内阁 |
| `WUH_declare_independence_from_overlord` | Effect | `WUH_scripted_effects.txt:96-112` | country | 25 | 湖广易帜独立：若仍处于附庸状态则立即解除宗主关系并退出旧阵营 |
| `WUH_clamp_dongting_vars` | Effect | `WUH_scripted_effects.txt:115-141` | country | 9 | 【洞庭暗流】将五项危机指标钳位在 [0, 100] |
| `WUH_close_dongting_undercurrent` | Effect | `WUH_scripted_effects.txt:144-149` | country | 21 | 关闭【洞庭暗流】危机面板并标记【洞庭之变】已触发 |
| `WUH_check_dongting_eruption` | Effect | `WUH_scripted_effects.txt:152-166` | country / 入参:WUH_famine_rage | 48 | 检查【洞庭暗流】流民怨气是否达到 85 阈值并提前引爆【洞庭之变】 |
| `WUH_transfer_warlords_and_tiandimeng_to_ROOT` | Effect | `WUH_scripted_effects.txt:170-201` | country | 2 | 湖广战败撤往神州帝国：转移旧督军府保留人物（孙传芳、何健）及天地盟全部17名人物 |
| `WUH_expel_warlords_and_tiandimeng` | Effect | `WUH_scripted_effects.txt:205-227` | country | 9 | 驱逐旧督军府保留人物（孙传芳、何健）及天地盟全部17名人物（东方铁心严格豁免） |
| `WUH_init_four_clans_council` | Effect | `WUH_scripted_effects.txt:230-244` | country | 3 | 四姓议事立约：已接触四家的开局额外获得五点初始支持，只初始化一次。 |
| `WUH_clamp_clan_supports` | Effect | `WUH_scripted_effects.txt:247-252` | country | 11 | 四家支持度统一限制在零至一百之间。 |
| `WUH_check_clan_bonuses` | Effect | `WUH_scripted_effects.txt:255-293` | country / 入参:WUH_clan_beiming_support,WUH_clan_dongfang_support,WUH_clan_murong_support | 10 | 检查四家支持度，排队时即记录旗标，避免重复触发。 |
| `WUH_init_refining_heart` | Effect | `WUH_scripted_effects.txt:296-320` | country | 11 | 神兵炼心：按继任路线初始化信念和腐败，只执行一次。 |
| `WUH_clamp_heart_vars` | Effect | `WUH_scripted_effects.txt:323-326` | country | 1 | 神兵炼心：限制双轴范围，避免溢出。 |
| `WUH_refresh_refining_heart` | Effect | `WUH_scripted_effects.txt:329-446` | country / 入参:WUH_heart_score,WUH_leader_conviction,WUH_regime_corruption | 20 | 神兵炼心：同步总分、界面帧和动态修正数值。 |
| `WUH_unlock_shenbing_vanguard_corps` | Effect | `WUH_scripted_effects.txt:449-485` | country | 5 | 神兵炼心：补齐前置科技并授予一次性首编奖励。 |
| `WUH_activate_china_warlord_decisions` | Effect | `WUH_scripted_effects.txt:488-543` | country | 6 | 激活对中国各路军阀、满洲国与争雄势力的进攻/劝降决议 |
| `WUH_init_tdm_dominion` | Effect | `WUH_scripted_effects.txt:546-555` | country | 5 | 初始化铁幕霸权，保留已启用路线的变量进度。 |
| `WUH_clamp_tdm_vars` | Effect | `WUH_scripted_effects.txt:558-561` | country | 1 | 将铁幕霸权两项变量限制在各自的有效区间内。 |
| `WUH_refresh_tdm_dominion` | Effect | `WUH_scripted_effects.txt:564-605` | country / 入参:WUH_tdm_dread,WUH_tdm_faction_balance | 44 | 重算铁幕霸权全部六项修正并立即刷新面板。 |
| `WUH_init_wang_chessboard` | Effect | `WUH_scripted_effects.txt:608-617` | country | 5 | 初始化百八十一子棋盘，保留已启用路线的变量进度。 |
| `WUH_clamp_wang_vars` | Effect | `WUH_scripted_effects.txt:620-623` | country | 1 | 将百八十一子棋盘两项变量限制在各自的有效区间内。 |
| `WUH_refresh_wang_chessboard` | Effect | `WUH_scripted_effects.txt:626-675` | country / 入参:WUH_wang_stones,WUH_wang_thickness | 55 | 重算百八十一子棋盘全部七项修正并立即刷新面板。 |
| `WUH_init_sui_suihuo` | Effect | `WUH_scripted_effects.txt:678-718` | country | 5 | 初始化穗火燎原，保留已启用路线的变量进度。 |
| `WUH_clamp_sui_vars` | Effect | `WUH_scripted_effects.txt:721-724` | country | 1 | 将穗火燎原两项变量限制在各自的有效区间内。 |
| `WUH_refresh_sui_suihuo` | Effect | `WUH_scripted_effects.txt:727-803` | country / 入参:WUH_sui_grain_relief,WUH_sui_vengeance | 60 | 重算穗火燎原全部六项修正并立即刷新面板。 |
| `WUH_begin_china_anarchy` | Effect | `WUH_scripted_effects.txt:806-830` | country | 3 | 国策结算与事件共用入口，防止重复拆解和安排重生。 |
| `WUH_restore_prc_state` | Effect | `WUH_scripted_effects.txt:833-837` | state | 13 | 在转交州的同时撤销其无政府非军事区。 |
| `PRC_check_anarchy_reunification` | Effect | `WUH_scripted_effects.txt:840-850` | country | 10 | 并行重整行动共享同一结算，只有最后一州收复时才开启终章。 |
| `WUH_rebuild_prc_from_anarchy` | Effect | `WUH_scripted_effects.txt:853-923` | country | 1 | 无论玩家是否切换国家，都用同一套重生配置。 |

## YSE（圣杯东非干涉军）

- **统计**：Triggers 0 条 / Effects 1 条 / 合计 1 条；**来源文件**：`YSS_scripted_effects.txt`
- **跨文件宿主提醒**：含跨文件存放脚本，来自 `YSS_scripted_effects.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `YSE_clear_arrogant_army_ideas` | Effect | `YSS_scripted_effects.txt:1498-1514` | country | 2 | [跨文件宿主: YSS_scripted_effects.txt] 清除圣杯东非干涉军「骄傲的军队」各阶精神 |

## YSS（阿克苏姆-索维耶特联盟）

- **统计**：Triggers 9 条 / Effects 83 条 / 合计 92 条；**来源文件**：`YSS_scripted_effects.txt`, `YSS_scripted_triggers.txt`
> **本 TAG 文件寄生的全局/跨国通用接口（已归入《通用全量清单.md》，此处不重复计入）**：`African_Front_leader_modifier_effect` (`YSS_scripted_effects.txt:2927`), `African_Front_effect` (`YSS_scripted_effects.txt:2937`), `join_African_Front_economy_faction` (`YSS_scripted_effects.txt:2950`), `found_African_Front_economy_faction` (`YSS_scripted_effects.txt:3005`), `upgrade_African_Front_economy_faction` (`YSS_scripted_effects.txt:3015`), `sync_African_Front_faction_members` (`YSS_scripted_effects.txt:3038`)

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `YSS_state_admin_upgradable` | Trigger | `YSS_scripted_triggers.txt:1-8` | country | 15 | 条件判定 |
| `YSS_state_dev_upgradable` | Trigger | `YSS_scripted_triggers.txt:10-17` | country | 15 | 条件判定 |
| `YSS_propaganda_poster_slot_available` | Trigger | `YSS_scripted_triggers.txt:19-31` | country / 入参:YSS_pub_slot_A,YSS_pub_slot_B,YSS_pub_slot_C | 10 | 宣传海报槽位管理 |
| `YSS_africa_target_valid` | Trigger | `YSS_scripted_triggers.txt:33-81` | country / 入参:picture_value | 4 | 条件判定 |
| `YSS_is_africa_red_ally` | Trigger | `YSS_scripted_triggers.txt:84-95` | country | 25 | 判定非洲目标国是否已属于红色友邦/已赤化阶段（用于非洲解放与互助组织 GUI 切换至阵营互助与整合指令） |
| `YSS_is_european_enemy` | Trigger | `YSS_scripted_triggers.txt:98-137` | country | 2 | 判定当前敌国是否属于“欧洲交战方”（含欧洲列强的同阵营参战国及欧洲宗主附庸，排除非洲本土与东非危机对手） |
| `YSS_sov_defeat_peace_eligible` | Trigger | `YSS_scripted_triggers.txt:140-160` | country | 1 | 判定 YSS 是否满足“苏联解体或未解体即投降后可停战白和/死战抉择”条件 |
| `YSS_inner_circle_is_ascension_cd_over` | Trigger | `YSS_scripted_triggers.txt:163-170` | country | 6 | 门柯思图政治局核心班子：检查 70 天任命冷却是否结束（对齐原版德国核心圈 CD） |
| `YSS_eng_will_intervene_africa_propaganda` | Trigger | `YSS_scripted_triggers.txt:173-189` | country | 2 | 圣杯王国（ENG）是否会针对 YSS 对埃及（EGY）/南非（EAS）的政治渗透出面发出最后通牒及宣战 |
| `YSS_upgrade_state_admin` | Effect | `YSS_scripted_effects.txt:1-54` | country | 6 | 脚本效果 |
| `YSS_promote_state_category_one_tier` | Effect | `YSS_scripted_effects.txt:56-97` | state | 2 | 脚本效果 |
| `YSS_upgrade_state_dev` | Effect | `YSS_scripted_effects.txt:99-154` | country | 7 | 脚本效果 |
| `YSS_upgrade_east_african_gold_mines_idea` | Effect | `YSS_scripted_effects.txt:156-192` | country | 4 | 脚本效果 |
| `YSS_return_the_right_country` | Effect | `YSS_scripted_effects.txt:194-392` | country / 入参:YSS_chosen_array,picture_value / 数组:YSS_all_buttons_array,YSS_chosen_array | 28 | 脚本效果 |
| `YSS_return_button_effect_0` | Effect | `YSS_scripted_effects.txt:407-639` | country / 入参:YSS_chosen_array | 0 | 如果不是社会主义，且不是YSS傀儡的话 |
| `YSS_return_button_effect_1` | Effect | `YSS_scripted_effects.txt:641-666` | country / 入参:YSS_chosen_array | 0 | 给装备 |
| `YSS_return_button_effect_2` | Effect | `YSS_scripted_effects.txt:668-749` | country / 入参:YSS_chosen_array | 0 | 设置外派的将领 |
| `YSS_return_button_effect_3` | Effect | `YSS_scripted_effects.txt:751-805` | country / 入参:YSS_chosen_array | 0 | 志愿军 |
| `YSS_return_button_effect_4` | Effect | `YSS_scripted_effects.txt:807-914` | country / 入参:YSS.YSS_chosen_array,YSS_chosen_array | 0 | 给工厂 |
| `YSS_return_button_effect_right_4` | Effect | `YSS_scripted_effects.txt:916-940` | country / 入参:YSS.YSS_chosen_array,YSS.YSS_total_of_factory_,YSS_chosen_array | 0 | 撤销给工厂(只有掀起内战前有效) |
| `YSS_return_button_effect_5` | Effect | `YSS_scripted_effects.txt:942-978` | country / 入参:YSS_chosen_array | 0 | 脚本效果 |
| `YSS_return_button_effect_6` | Effect | `YSS_scripted_effects.txt:980-1019` | country / 入参:YSS_chosen_array | 0 | 科研交流 |
| `YSS_return_button_effect_7` | Effect | `YSS_scripted_effects.txt:1021-1059` | country / 入参:YSS_chosen_array | 0 | 军演 |
| `YSS_return_button_effect_8` | Effect | `YSS_scripted_effects.txt:1061-1100` | country / 入参:YSS_chosen_array | 0 | 建设 |
| `YSS_return_button_effect_9` | Effect | `YSS_scripted_effects.txt:1102-1107` | country / 入参:YSS_chosen_array | 0 | 军工厂升级 |
| `YSS_return_button_effect_10` | Effect | `YSS_scripted_effects.txt:1109-1155` | country / 入参:YSS_chosen_array | 0 | 建设 |
| `YSS_return_button_effect_11` | Effect | `YSS_scripted_effects.txt:1157-1211` | country / 入参:YSS_chosen_array | 0 | 合体！ |
| `YSS_set_pubilcity_slot` | Effect | `YSS_scripted_effects.txt:1213-1244` | country / 入参:YSS_pub_slot_A,YSS_pub_slot_B,YSS_pub_slot_C | 10 | 宣传海报槽位管理 |
| `YSS_clr_pubilcity_slot` | Effect | `YSS_scripted_effects.txt:1246-1277` | country / 入参:YSS_pub_slot_A,YSS_pub_slot_B,YSS_pub_slot_C | 10 | 宣传海报槽位管理 |
| `YSS_retire_wash_character` | Effect | `YSS_scripted_effects.txt:1280-1284` | character | 3 | 在角色作用域调用；写法同原版 SOV_purge_character_effect |
| `YSS_kafeiqianxian_init` | Effect | `YSS_scripted_effects.txt:1287-1306` | country | 2 | YSS_kafeiqianxian init: variable driven dynamic modifier, applied on SOV |
| `YSS_launch_civil_war_effect` | Effect | `YSS_scripted_effects.txt:1309-1352` | country | 2 | 统一发动 YSS 解放内战（由第 5 国策或 YSS.9998 共同调用）：宣战、展开战时国策分支、排程近卫军请战与敌军溃逃事件链 |
| `YSS_check_civil_war_victory` | Effect | `YSS_scripted_effects.txt:1355-1369` | country | 4 | 检查 YSS 解放内战胜利条件并触发 YSS.90（由投降/停战/吞并/和谈事件钩子调用） |
| `YSS_tripartite_isolate_intervener` | Effect | `YSS_scripted_effects.txt:1372-1388` | country | 3 | 第一幕开战前轻量隔离：全程保留圣杯同萌阵营与殖民附庸关系，仅禁止拉入圣杯本体及盟友参战 |
| `YSS_tripartite_detach_intervener` | Effect | `YSS_scripted_effects.txt:1392-1476` | country | 2 | 第一幕终战同帧闪退前置（仅在 YSS_end_tripartite_cleanup 停火瞬间调用）： |
| `YSS_clear_tripartite_momentum_ideas` | Effect | `YSS_scripted_effects.txt:1479-1495` | country | 2 | 清除第一幕三国联合干涉攻防锐气精神（先置清理标记避免 on_remove 续阶） |
| `YSS_tripartite_force_peace_with_YSS` | Effect | `YSS_scripted_effects.txt:1517-1543` | country | 4 | 第一幕终战安全白和（在 EGY/ZIM/YEM 作用域调用）：确保先脱离附庸和阵营再签白和 |
| `YSS_tripartite_restore_intervener` | Effect | `YSS_scripted_effects.txt:1546-1685` | country / 入参:YSS_tripartite_orig_faction_leader,YSS_tripartite_orig_overlord | 6 | 第一幕停战后同帧/兜底还原：解除隔离、移除溃败精神，无损恢复原宗主自治、原阵营（圣杯同萌）、原执政党与 EGY_ENG 外观 |
| `YSS_end_tripartite_cleanup` | Effect | `YSS_scripted_effects.txt:1688-1782` | country | 3 | 结束第一幕：方案2同帧三段式停战结算（全体脱钩 -> 全体白和 -> 当帧立刻恢复圣杯附庸与同萌阵营，并清除战时惩罚与溃败减益） |
| `YSS_tripartite_check_separate_peace` | Effect | `YSS_scripted_effects.txt:1785-1950` | country | 3 | 第一幕战中单线击溃检查（方案2：战中保留三国原阵营不单独白和，改挂“前线防线溃败”瘫痪其军力并计入战果，三线全击溃立即提前终战结算） |
| `YSS_end_djibouti_crisis_cleanup` | Effect | `YSS_scripted_effects.txt:1953-2036` | country / 入参:YSS_yse_orig_owner | 8 | 结束第二幕：吉布提危机统一清理（解散临时 TAG YSE 圣杯东非干涉军 + 退还临时基地 + 恢复国境线不变） |
| `YSS_release_sudan_soviet` | Effect | `YSS_scripted_effects.txt:2039-2106` | country / 入参:THIS.economy_faction_var | 1 | 第一幕北线单线击溃：在苏丹地区即时释放「苏丹索维耶特」(YAJ 挂 YAJ_SUDAN 阶段外观) 为加盟共和国 |
| `YSS_release_east_africa_soviet` | Effect | `YSS_scripted_effects.txt:2109-2177` | country / 入参:THIS.economy_faction_var | 1 | 第一幕南线单线击溃：在东非地区即时释放「东非索维耶特」(YJB 挂 YJB_EAST_AFRICA 阶段外观) 为加盟共和国 |
| `YSS_check_early_africa_soviet_upgrade` | Effect | `YSS_scripted_effects.txt:2181-2290` | country | 3 | 1937 提前立国的苏丹索维耶特(YAJ_SUDAN) / 东非索维耶特(YJB_EAST_AFRICA) 阶段升格检查： |
| `YSS_try_start_yse_retaliation_countdown` | Effect | `YSS_scripted_effects.txt:2294-2322` | country / 入参:YSS_tripartite_claim_count | 8 | 判定是否在三国干涉战争全面结束且战果抉择全部完成后，开启圣杯东非干涉军(YSE)60天跨海反扑倒计时 |
| `YSS_end_eng_djibouti_invasion_cleanup` | Effect | `YSS_scripted_effects.txt:2325-2419` | country / 入参:YSS_yse_orig_owner | 9 | 三国战后圣杯东非干涉军(YSE)三港反扑战统一清理（仅针对 YSE 停战并无损退还临时据点，绝不牵连 ENG 本土） |
| `YSS_inner_circle_set_ascension_cd` | Effect | `YSS_scripted_effects.txt:2425-2431` | country | 6 | 脚本效果 |
| `YSS_ic_recount_slots` | Effect | `YSS_scripted_effects.txt:2433-2438` | country / 入参:YSS_ic_slot_1,YSS_ic_slot_2,YSS_ic_slot_3 | 2 | 脚本效果 |
| `YSS_ic_assign_slot_temp` | Effect | `YSS_scripted_effects.txt:2440-2463` | country / 入参:YSS_ic_slot_1,YSS_ic_slot_2,YSS_ic_slot_3 | 6 | 脚本效果 |
| `YSS_ic_clear_slot_temp` | Effect | `YSS_scripted_effects.txt:2465-2470` | country / 入参:YSS_ic_slot_1,YSS_ic_slot_2,YSS_ic_slot_3 | 6 | 脚本效果 |
| `YSS_ic_remove_dihua_ideas` | Effect | `YSS_scripted_effects.txt:2473-2475` | country | 2 | --- 1. 荻花：在任精神刷新、任命、撤换、下一步推进 --- |
| `YSS_ic_apply_dihua_idea` | Effect | `YSS_scripted_effects.txt:2476-2483` | country | 5 | 脚本效果 |
| `YSS_ic_start_dihua_next` | Effect | `YSS_scripted_effects.txt:2484-2512` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_dihua_effect` | Effect | `YSS_scripted_effects.txt:2513-2519` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_dihua_effect` | Effect | `YSS_scripted_effects.txt:2520-2535` | country | 2 | 脚本效果 |
| `YSS_ic_remove_zhanzhengji_ideas` | Effect | `YSS_scripted_effects.txt:2538-2540` | country | 2 | --- 2. 战争姬 --- |
| `YSS_ic_apply_zhanzhengji_idea` | Effect | `YSS_scripted_effects.txt:2541-2548` | country | 5 | 脚本效果 |
| `YSS_ic_start_zhanzhengji_next` | Effect | `YSS_scripted_effects.txt:2549-2577` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_zhanzhengji_effect` | Effect | `YSS_scripted_effects.txt:2578-2584` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_zhanzhengji_effect` | Effect | `YSS_scripted_effects.txt:2585-2600` | country | 1 | 脚本效果 |
| `YSS_ic_remove_chika_ideas` | Effect | `YSS_scripted_effects.txt:2603-2605` | country | 2 | --- 3. 高海千歌 --- |
| `YSS_ic_apply_chika_idea` | Effect | `YSS_scripted_effects.txt:2606-2613` | country | 5 | 脚本效果 |
| `YSS_ic_start_chika_next` | Effect | `YSS_scripted_effects.txt:2614-2642` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_chika_effect` | Effect | `YSS_scripted_effects.txt:2643-2649` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_chika_effect` | Effect | `YSS_scripted_effects.txt:2650-2665` | country | 1 | 脚本效果 |
| `YSS_ic_remove_hanamaru_ideas` | Effect | `YSS_scripted_effects.txt:2668-2670` | country | 2 | --- 4. 国木田花丸 --- |
| `YSS_ic_apply_hanamaru_idea` | Effect | `YSS_scripted_effects.txt:2671-2678` | country | 5 | 脚本效果 |
| `YSS_ic_start_hanamaru_next` | Effect | `YSS_scripted_effects.txt:2679-2707` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_hanamaru_effect` | Effect | `YSS_scripted_effects.txt:2708-2714` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_hanamaru_effect` | Effect | `YSS_scripted_effects.txt:2715-2730` | country | 1 | 脚本效果 |
| `YSS_ic_remove_armin_ideas` | Effect | `YSS_scripted_effects.txt:2733-2735` | country | 2 | --- 5. 阿明·阿诺德 --- |
| `YSS_ic_apply_armin_idea` | Effect | `YSS_scripted_effects.txt:2736-2743` | country | 5 | 脚本效果 |
| `YSS_ic_start_armin_next` | Effect | `YSS_scripted_effects.txt:2744-2772` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_armin_effect` | Effect | `YSS_scripted_effects.txt:2773-2779` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_armin_effect` | Effect | `YSS_scripted_effects.txt:2780-2795` | country | 1 | 脚本效果 |
| `YSS_ic_remove_leah_ideas` | Effect | `YSS_scripted_effects.txt:2798-2800` | country | 2 | --- 6. 鹿角理亚 --- |
| `YSS_ic_apply_leah_idea` | Effect | `YSS_scripted_effects.txt:2801-2808` | country | 5 | 脚本效果 |
| `YSS_ic_start_leah_next` | Effect | `YSS_scripted_effects.txt:2809-2837` | country | 4 | 脚本效果 |
| `YSS_ic_appoint_leah_effect` | Effect | `YSS_scripted_effects.txt:2838-2844` | country | 2 | 脚本效果 |
| `YSS_ic_dismiss_leah_effect` | Effect | `YSS_scripted_effects.txt:2845-2860` | country | 1 | 脚本效果 |
| `YSS_white_peace_with_european_enemies` | Effect | `YSS_scripted_effects.txt:2863-2890` | country | 2 | 退出第三国际（若仍在苏联/前第三国际阵营）并与所有欧洲交战方停战白和，不干扰非洲本土战事 |
| `YSS_check_sov_defeat_peace` | Effect | `YSS_scripted_effects.txt:2893-2922` | country | 3 | 苏联解体或直接投降后的停战检测（AI 立即脱战防和会卡死，玩家弹窗选白和或继续死战） |
| `YSS_restore_one_lent_arms_factory` | Effect | `YSS_scripted_effects.txt:3062-3089` | country | 10 | 脚本效果 |
| `YSS_spawn_rebel_templates_and_base_army` | Effect | `YSS_scripted_effects.txt:3091-3157` | country | 7 | 脚本效果 |
| `YSS_launch_static_uprising` | Effect | `YSS_scripted_effects.txt:3159-3911` | country / 入参:YSS.YSS_total_of_artillery_EAS,YSS.YSS_total_of_artillery_EGY,YSS.YSS_total_of_artillery_LBA | 1 | 脚本效果 |
| `YSS_complete_africa_uprising_victory` | Effect | `YSS_scripted_effects.txt:3913-4125` | country / 入参:THIS.economy_faction_var,YSS.YSS_the_num_of_send_factories,YSS.YSS_total_of_factory_YAJ | 13 | 脚本效果 |
| `YSS_handle_africa_uprising_defeat` | Effect | `YSS_scripted_effects.txt:4127-4431` | country / 入参:YSS.YSS_the_num_of_send_factories,YSS.YSS_total_of_factory_YAJ,YSS.YSS_total_of_factory_YJB | 4 | 脚本效果 |
| `YSS_update_report_building_counts` | Effect | `YSS_scripted_effects.txt:4434-4443` | country | 2 | 刷新经济报告书的石油精炼厂与炼金工房统计数 |
| `YSS_init_djibouti_state_modifiers` | Effect | `YSS_scripted_effects.txt:4446-4483` | state | 7 | 吉布提（268）归属联盟后自动编入阿法尔—吉布提大区（4号区）并补挂初始地方行政与开发程度标记（行政2级、开发3级） |
| `YSS_start_chika_purge_aftermath` | Effect | `YSS_scripted_effects.txt:4486-4515` | country | 6 | 启动高海千歌主持的紧急叫停及大清洗善后 6 步推进链 |
| `YSS_ai_manage_army_templates` | Effect | `YSS_scripted_effects.txt:4522-5041` | country | 2 | AI 专属陆军编制统一管理： |
| `YSS_ai_rebuild_guards_template` | Effect | `YSS_scripted_effects.txt:5044-5218` | country | 2 | 近卫军无损重装辅助：按当前步炮阶段（7+2 或 9+4）与团级防空/反坦标记重建原名模板，并完整补回全部已装配支援连 |

## YUN（云贵总督府辖区）

- **统计**：Triggers 14 条 / Effects 16 条 / 合计 30 条；**来源文件**：`YUN_character_effects.txt`, `YUN_character_triggers.txt`

| 名称 | 类型 | 文件:行号 | 作用域/关键变量 | 调用 | 说明 |
| --- | --- | --- | --- | ---: | --- |
| `YUN_kowloon` | Trigger | `YUN_character_triggers.txt:1-3` | country | 18 | 条件判定 |
| `YUN_southern` | Trigger | `YUN_character_triggers.txt:5-7` | country | 11 | 条件判定 |
| `YUN_shared_home` | Trigger | `YUN_character_triggers.txt:9-11` | country | 14 | 条件判定 |
| `YUN_fangyuan_leader` | Trigger | `YUN_character_triggers.txt:13-15` | country | 5 | 条件判定 |
| `YUN_old_yunnan` | Trigger | `YUN_character_triggers.txt:17-20` | country | 3 | 条件判定 |
| `YUN_changyu_available` | Trigger | `YUN_character_triggers.txt:22-31` | country | 2 | 条件判定 |
| `YUN_sun_du_available` | Trigger | `YUN_character_triggers.txt:33-42` | country | 2 | 条件判定 |
| `YUN_miao_yuntai_available` | Trigger | `YUN_character_triggers.txt:44-53` | country | 2 | 条件判定 |
| `YUN_huaxu_advisor_available` | Trigger | `YUN_character_triggers.txt:55-58` | country | 2 | 条件判定 |
| `YUN_aviation_available` | Trigger | `YUN_character_triggers.txt:60-71` | country | 5 | 条件判定 |
| `YUN_lu_cang_available` | Trigger | `YUN_character_triggers.txt:73-78` | country | 2 | 条件判定 |
| `YUN_fangyuan_available` | Trigger | `YUN_character_triggers.txt:80-82` | country | 2 | 条件判定 |
| `YUN_bai_ningbing_available` | Trigger | `YUN_character_triggers.txt:84-86` | country | 3 | 条件判定 |
| `YUN_has_kowloon_warlord_characters` | Trigger | `YUN_character_triggers.txt:88-96` | country | 3 | 条件判定 |
| `YUN_enforce_absolute_order` | Effect | `YUN_character_effects.txt:2-4` | country | 0 | Intended for the corresponding branch, event or decision reward. |
| `YUN_adopt_rites_and_conciliation` | Effect | `YUN_character_effects.txt:6-8` | country | 0 | 脚本效果 |
| `YUN_adopt_open_shared_network` | Effect | `YUN_character_effects.txt:10-12` | country | 0 | 脚本效果 |
| `YUN_adopt_sacred_mountain` | Effect | `YUN_character_effects.txt:14-17` | country | 0 | 脚本效果 |
| `YUN_adopt_gu_serves_the_people` | Effect | `YUN_character_effects.txt:19-35` | country | 0 | 脚本效果 |
| `YUN_reintegrate_sun_du` | Effect | `YUN_character_effects.txt:37-39` | country | 0 | 脚本效果 |
| `YUN_recruit_changyu` | Effect | `YUN_character_effects.txt:41-43` | country | 0 | 脚本效果 |
| `YUN_hire_lu_cang` | Effect | `YUN_character_effects.txt:45-47` | country | 0 | 脚本效果 |
| `YUN_make_fangyuan_deal` | Effect | `YUN_character_effects.txt:49-51` | country | 0 | 脚本效果 |
| `YUN_recruit_bai_ningbing` | Effect | `YUN_character_effects.txt:53-56` | country | 0 | 脚本效果 |
| `YUN_retire_kowloon_faction` | Effect | `YUN_character_effects.txt:59-68` | country | 1 | Retire only named faction members, and only after the route event installs its leader. |
| `YUN_transfer_kowloon_faction_to_ROOT` | Effect | `YUN_character_effects.txt:72-81` | country | 2 | 云南战败或政变后撤往神州帝国：转移九龙军阀派系核心5人（曲、含英、蒲牢、华胥、卢汉） |
| `YUN_expel_kowloon_faction` | Effect | `YUN_character_effects.txt:84-105` | country | 5 | 神州帝国尚存、未与云南交战且北逃事件尚未触发时，经由 China.824 投奔神州帝国；否则就地清退 |
| `YUN_retire_southern_faction` | Effect | `YUN_character_effects.txt:107-115` | country | 5 | 脚本效果 |
| `YUN_retire_shared_home_faction` | Effect | `YUN_character_effects.txt:117-125` | country | 4 | 脚本效果 |
| `YUN_end_fangyuan_temporary_leadership` | Effect | `YUN_character_effects.txt:127-141` | country | 4 | 脚本效果 |

## 附录：0 字节原版屏蔽占位文件（共 16 个，勿误删）

| 类型 | 文件 | 关联 TAG | 说明 |
| --- | --- | --- | --- |
| Trigger | `common/scripted_triggers/00_scripted_triggers_FR_loc.txt` | - | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/AFG_scripted_triggers.txt` | `AFG` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/AST_scripted_triggers.txt` | `AST` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/AUS_scripted_triggers.txt` | `AUS` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/BEL_scripted_triggers.txt` | `BEL` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/CONGO_scripted_triggers.txt` | - | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/DEN_scripted_triggers.txt` | `DEN` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/FIN_scripted_triggers.txt` | `FIN` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/ICE_scripted_triggers.txt` | `ICE` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/INS_scripted_triggers.txt` | `INS` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/laws_war_support.txt` | - | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/PHI_scripted_triggers.txt` | - | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/POL_scripted_triggers.txt` | `POL` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/SIA_scripted_triggers.txt` | `SIA` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Trigger | `common/scripted_triggers/TUR_scripted_triggers.txt` | `TUR` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
| Effect | `common/scripted_effects/AUS_scripted_effects.txt` | `AUS` | 0字节原版屏蔽占位文件（用于覆盖屏蔽原版同名脚本，严禁误删） |
