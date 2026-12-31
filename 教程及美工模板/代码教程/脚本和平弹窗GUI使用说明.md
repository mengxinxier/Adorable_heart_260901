# 萌心通用脚本和平弹窗（白和 GUI）使用说明

本弹窗为《Adorable Heart》统一的蓝白金 TNO 布局脚本和平界面（`584×300`），已整合进 `interface/Adorable_heart_alerts.gui`，基于 `gridboxtype` 与玩家独立数组驱动：

- **自动显示胜败双方国旗与国名**（左上战胜方、右上战败方，精准适配 `73×44` 金框）。
- **支持多弹窗同时存在**，同时结算多场战争不会互相顶掉文本或国旗，可自由拖动、点选置前、各自单独关闭。
- **联机独立关闭**：每名真人玩家拥有独立队列数组，互不干扰。
- **动态键插值**：以后新增脚本和平只需补 **3 行本地化** + **几行调用代码**，无需改动 `.gui`、`.gfx` 或 `scripted_localisation`。

> 说明：原 `interface/Adorable_heart_alerts_old.gui` 已并入 `interface/Adorable_heart_alerts.gui` 并删除，旧版提示框保持原名兼容，无需修改旧调用。

---

## 一、快速上手（只需 2 步）

### 第 1 步：在本地化文件末尾新增 3 行文案

打开 `localisation/adorable_heart_alerts_l_simp_chinese.yml`，查看到当前最大编号后（**目前 `0`–`70` 已占用，新增请从 `71` 起顺延**），按如下格式添加：

```yaml
 #脚本和平弹窗 · 71号：XX战争
 AH_peace_popup_title_71: "§YXX统一战争§!"
 AH_peace_popup_headline_71: "在XX统一战争中，§Y[?AH_peace_popup_winner_arr^ah_peace_popup_i.GetName]§!击败了§R[?AH_peace_popup_loser_arr^ah_peace_popup_i.GetName]§!。"
 AH_peace_popup_desc_71: "§R这里是战败悼词或结语，支持 1~3 行（用 \n 换行）。§!"
```

也可以直接写死势力名称与专属配色，例如：

```yaml
 AH_peace_popup_headline_71: "在XX战争中，§0魔导国§!击败了§R基尔公社§!。"
```

> 编码要求：`.yml` 必须保持 **UTF-8 with BOM（单 BOM）+ CRLF**。

### 第 2 步：在吞并逻辑中调用 `AH_fire_scripted_peace_popup = yes`

在 `annex_country` **之前**记录胜败方与编号，吞并**之后**触发弹窗即可：

```pdx
FROM = { set_temp_variable = { _ah_pp_winner = THIS } }
ROOT = { set_temp_variable = { _ah_pp_loser = THIS } }
set_temp_variable = { _ah_pp_type = 71 }
FROM = {
	annex_country = {
		target = ROOT
		transfer_troops = no
	}
}
AH_fire_scripted_peace_popup = yes
```

若只需通用兜底文案（“战争结束 / X 击败了 Y，战事宣告结束 / 硝烟散尽，胜负已分。”），可以省略 `_ah_pp_type`（默认 `0`）。

---

## 二、标准吞并型脚本和平模板（推荐放 `on_capitulation_immediate`）

```pdx
on_actions = {
	on_capitulation_immediate = {
		effect = {
			if = {
				limit = {
					FROM = { tag = AAA }
					ROOT = {
						exists = yes
						tag = BBB
						is_subject = no
					}
				}
				AAA = { set_temp_variable = { _ah_pp_winner = THIS } }
				BBB = { set_temp_variable = { _ah_pp_loser = THIS } }
				set_temp_variable = { _ah_pp_type = 71 }
				# 如需保留海军或战线控制区，在这里处理（on_capitulation_immediate 在投降自动翻地前执行，战线更准确）
				# BBB = { transfer_navy = { target = AAA } }
				if = {
					limit = { BBB = { is_in_faction = yes } }
					BBB = { leave_faction = yes }
				}
				AAA = {
					annex_country = {
						target = BBB
						transfer_troops = no
					}
				}
				AH_fire_scripted_peace_popup = yes
			}
		}
	}
}
```

---

## 三、避坑必读

1. **吞并型脚本和平严禁在 `annex_country` 前调用 `white_peace`！**
   - HOI4 引擎层的 `white_peace` 没有静默参数，**每调用一次必然弹出原版 `peace_summary_popup_window`（「XX条约 — A 和 B 达成了无条件和平」）**。
   - 在 `on_capitulation_immediate` 中直接 `annex_country`（如果对方在阵营内先 `leave_faction = yes`），即可**零原版弹窗、零和会**，只弹出咱们的蓝白金弹窗。
2. **胜败方临时变量必须在 `annex_country` 之前保存。**
   - 先写 `_ah_pp_winner` / `_ah_pp_loser` / `_ah_pp_type`，再吞并，最后 `AH_fire_scripted_peace_popup = yes`。
3. **双方存活型白和暂勿混用本系统。**
   - 如果战争结束后双方都要保留（必须调用 `white_peace`），目前仍会触发原版白和条约框，会导致双弹窗；这类情况暂时保持原有写法。
4. **多方同时宣战不想让击败方“赢家通吃”时：**
   - 可参考 `FRA` 分支的 `common/on_actions/Gensokyo_warlord_on_actions.txt`：在 `on_capitulation_immediate` 里先用 `every_owned_state` 把被其他交战方（或其附庸）实际控制的州转交对应控制方，最后再让 `FROM` 吞并剩余地块。
5. **排版与本地化规范：**
   - 标题（`AH_peace_popup_title_N`）：单行，框宽 `312×36`，建议 2~10 个汉字。
   - 战报主句（`AH_peace_popup_headline_N`）：单行，框宽 `512×26`，不要超过一行。
   - 悼词/结语（`AH_peace_popup_desc_N`）：框尺寸 `512×66`，支持 1~3 行（`\n` 换行）。
   - **不要加 `@TAG` 小国旗**（左上角/右上角已经有大号国旗框了）。
   - **引号内不要出现连续空格（`'  '`）**，会触发 lint 报错 `AH-YML-002` 并导致自动换行异常。

---

## 四、进阶用法：同一编号区分多种子结局（`_ah_pp_sub`）

如果同一个战争编号需要根据不同战败国或不同结局分支显示不同悼词，可参照 `1` 号幻想乡内战的写法：

1. 调用前额外设置 `set_temp_variable = { _ah_pp_sub = <子编号> }`（或在 `AH_fire_scripted_peace_popup` 内按 `tag` 自动映射）。
2. 在 `localisation/adorable_heart_alerts_l_simp_chinese.yml` 里把主句改为：
   ```yaml
   AH_peace_popup_desc_71: "[Get_AH_peace_popup_desc_71]"
   ```
3. 在 `common/scripted_localisation/adorable_heart_prompt_alert_scripted_localisation.txt` 里新增 `defined_text = { name = Get_AH_peace_popup_desc_71 ... }`，按 `check_variable = { AH_peace_popup_sub_arr^ah_peace_popup_i = X }` 分发对应文案键。

---

## 五、当前编号段与核心文件一览

### 已分配编号段
| 编号 | 归属 |
| :--- | :--- |
| `0` | 通用兜底文案 |
| `1` | 幻想乡内战（预留给 `FRA` 分支合入，含 12 家子结局） |
| `2`–`4` | 德意志混战（`DVL`） |
| `5`–`6` | 德国内战（`GER` / `GEU`） |
| `7`–`9` | 意大利统一战争（`ITA` / `ALS` / `RMC`） |
| `10`–`31` | 野火 / 莉兰迪亚与南美革命战争（`LHS`） |
| `32`–`33` | 中东（`OTT` / `TUR` / `KUR`） |
| `34`–`37` | 南美战争（`MGU` 雪乃线） |
| `38` | 长眠者战役（`PAM`） |
| `39` | 镇魂之战（`PAO`） |
| `40`–`49` | 东南亚（`PAW` / `SIA`） |
| `50`–`51` | 樱花赤军 / 云南（`SKW` / `PRC`） |
| `52`–`55` | 樱花岛统一 / 越南内战 / 多瑙河冲突 |
| `56`–`57` | 阿克苏姆命运之战（`YSS`） |
| `58` | 南美统一战争（`PAU` 接管 `PGM`） |
| `59`–`62` | 幻想乡领导权战争（`KMK` / `FRA`） |
| `63`–`70` | 妖精叛乱与雾之湖线（`KNM` / `KMK` / `FRA`） |
| **`71+`** | **后续新增脚本和平请从这里顺延** |

### 核心文件（一般无需修改）
- `interface/Adorable_heart_alerts.gui`（统一弹窗 GUI，含 `adorable_heart_peace_popups_grid` 与旧版兼容性窗口）
- `interface/Adorable_heart_alerts.gfx`（注册底图、按钮与 `73×44` 国旗遮罩）
- `gfx/interface/gui/generic/AH_peace_popup_bg.png`（`584×300` 底图）
- `gfx/interface/gui/generic/AH_peace_popup_btn.png`（`240×38` 按钮）
- `gfx/interface/gui/generic/AH_peace_popup_flag_overlay.tga`、`AH_peace_popup_flag_mask.tga`（`73×44` 国旗遮罩）
- `common/scripted_guis/adorable_heart_alerts.txt`（数组驱动与逐条关闭）
- `common/scripted_effects/adorable_heart_prompt_alert_scripted_effect.txt`（统一调用入口 `AH_fire_scripted_peace_popup`）
- `common/scripted_localisation/adorable_heart_prompt_alert_scripted_localisation.txt`（动态键插值）
- `localisation/adorable_heart_alerts_l_simp_chinese.yml`（全部标题/战报/悼词文案）
