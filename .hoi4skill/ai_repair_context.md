# Validation Repair Context

- schema: `hoi4skill.validation_repair_context.v1`
- status: `needs_repair`
- mod_root: `C:\Users\andy\Projects\Adorable_heart_git`
- game_root: `C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV`
- changed_files:
  - `common/ai_strategy/YSS.txt`
  - `common/decisions/YSS_decisions.txt`
  - `common/on_actions/YSS_on_actions.txt`
  - `common/scripted_effects/YSS_scripted_effects.txt`
  - `events/event_YSS.txt`
  - `localisation/YSS_l_simp_chinese.yml`
- effective_errors: `11`
- effective_warnings: `11`
- code_example_retrieval: `ok` (libraries: `1`)

## AI Rules

- Treat every repair item as blocking until strict validation passes.
- Use only indexed candidates, explicitly authorized dependency/user-mod examples, explicit user-provided symbols, or CLI-generated patch plans.
- If candidates are empty or ambiguous, ask the user or run `check-code-symbol` / `code-catalog` before writing code.
- Do not delete player-visible user text to hide text-alignment failures.
- Do not replace dynamic modifiers with national spirits unless the user explicitly changes the design.

## Repair Items

### 1. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_join_comintern`
- message: `event picture GFX_news_event_YSS_african_union requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_red_banner_horn_of_africa', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_join_comintern': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_join_comintern`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_mengistu_passes_away`
- `event picture GFX_news_event_YSS_african_union requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'G
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_join_comintern`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_join_comintern --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 2. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_mengistu_passes_away`
- message: `event picture GFX_news_event_YSS_djibouti_liberated requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_join_comintern', sprites/resource_id 'GFX_news_event_YSS_mengistu_passes_away': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_mengistu_passes_away`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_join_comintern`
- `event picture GFX_news_event_YSS_djibouti_liberated requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/reso
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_mengistu_passes_away`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_mengistu_passes_away --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 3. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_USA_news_event_NA_WAR_2`
- message: `event picture GFX_news_event_YSS_horn_of_africa_war requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_red_banner_horn_of_africa', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_USA_news_event_NA_WAR', sprites/resource_id 'GFX_USA_news_event_NA_WAR_2': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_USA_news_event_NA_WAR_2`
- `sprites` / `resource_id`: `GFX_USA_news_event_usa_war`
- `sprites` / `resource_id`: `GFX_news_event_usa_japan_at_war`
- `sprites` / `resource_id`: `GFX_news_event_COG_force_publique_marching_to_war`
- `sprites` / `resource_id`: `GFX_news_event_DVL_END_WAR`
- `sprites` / `resource_id`: `GFX_news_event_FIN_continuation_war_murmansk`
- `sprites` / `resource_id`: `GFX_news_event_GER_axis_joins_war`
- `sprites` / `resource_id`: `GFX_news_event_ITA_civil_war`

Repair queries:
- `GFX_USA_news_event_NA_WAR_2`
- `GFX_USA_news_event_usa_war`
- `GFX_news_event_usa_japan_at_war`
- `GFX_news_event_COG_force_publique_marching_to_war`
- `GFX_news_event_DVL_END_WAR`
- `event picture GFX_news_event_YSS_horn_of_africa_war requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/reso
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_USA_news_event_NA_WAR_2`
- `hoi4skill query-clausewitz-library --query GFX_USA_news_event_NA_WAR_2 --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 4. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_mengistu_passes_away`
- message: `event picture GFX_news_event_YSS_join_comintern requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_join_comintern', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_mengistu_passes_away': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_mengistu_passes_away`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_join_comintern`
- `event picture GFX_news_event_YSS_join_comintern requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_join_comintern', sprites/resource_id 
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_mengistu_passes_away`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_mengistu_passes_away --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 5. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_join_comintern`
- message: `event picture GFX_news_event_YSS_mengistu_passes_away requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_mengistu_passes_away', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_join_comintern': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_join_comintern`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_mengistu_passes_away`
- `event picture GFX_news_event_YSS_mengistu_passes_away requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_mengistu_passes_away', sprites/
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_join_comintern`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_join_comintern --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 6. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_join_comintern`
- message: `event picture GFX_news_event_YSS_red_banner_horn_of_africa requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_red_banner_horn_of_africa', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_join_comintern': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_join_comintern`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_mengistu_passes_away`
- `event picture GFX_news_event_YSS_red_banner_horn_of_africa requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_red_banner_horn_of_africa'
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_join_comintern`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_join_comintern --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 7. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_horn_of_africa_war`
- message: `event picture GFX_news_event_YSS_second_revolution requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_second_revolution', sprites/resource_id 'GFX_news_event_BOL_bolivian_socialist_revolution', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_USA_news_event_NA_WAR`
- `sprites` / `resource_id`: `GFX_USA_news_event_NA_WAR_2`
- `sprites` / `resource_id`: `GFX_USA_news_event_usa_war`
- `sprites` / `resource_id`: `GFX_news_event_COG_force_publique_marching_to_war`
- `sprites` / `resource_id`: `GFX_news_event_DVL_END_WAR`

Repair queries:
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_red_banner_horn_of_africa`
- `GFX_news_event_YSS_african_union`
- `GFX_USA_news_event_NA_WAR`
- `GFX_USA_news_event_NA_WAR_2`
- `event picture GFX_news_event_YSS_second_revolution requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_second_revolution', sprites/resour
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_horn_of_africa_war`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_horn_of_africa_war --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 8. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_horn_of_africa_war`
- message: `event picture GFX_news_event_YSS_three_year_plan requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_three_year_plan', sprites/resource_id 'GFX_news_event_FIN_three_country_cairn_flag_raising', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_USA_news_event_NA_WAR`
- `sprites` / `resource_id`: `GFX_USA_news_event_NA_WAR_2`
- `sprites` / `resource_id`: `GFX_USA_news_event_usa_war`
- `sprites` / `resource_id`: `GFX_news_event_COG_force_publique_marching_to_war`
- `sprites` / `resource_id`: `GFX_news_event_DVL_END_WAR`

Repair queries:
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_red_banner_horn_of_africa`
- `GFX_news_event_YSS_african_union`
- `GFX_USA_news_event_NA_WAR`
- `GFX_USA_news_event_NA_WAR_2`
- `event picture GFX_news_event_YSS_three_year_plan requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_three_year_plan', sprites/resource_i
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_horn_of_africa_war`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_horn_of_africa_war --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 9. unindexed_code_symbol

- blocking: `true`
- kind: `event_picture`
- symbol: `GFX_news_event_YSS_join_comintern`
- message: `event picture GFX_news_event_YSS_zhanzhengji_takeover requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_zhanzhengji_takeover', sprites/resource_id 'GFX_news_event_YSS_african_union', sprites/resource_id 'GFX_news_event_YSS_djibouti_liberated', sprites/resource_id 'GFX_news_event_YSS_horn_of_africa_war', sprites/resource_id 'GFX_news_event_YSS_join_comintern': C:\Users\andy\Projects\Adorable_heart_git\events\event_YSS.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_news_event_YSS_join_comintern`
- `sprites` / `resource_id`: `GFX_news_event_YSS_african_union`
- `sprites` / `resource_id`: `GFX_news_event_YSS_djibouti_liberated`
- `sprites` / `resource_id`: `GFX_news_event_YSS_horn_of_africa_war`
- `sprites` / `resource_id`: `GFX_news_event_YSS_mengistu_passes_away`
- `sprites` / `resource_id`: `GFX_news_event_YSS_red_banner_horn_of_africa`
- `sprites` / `resource_id`: `GFX_news_event_YSS_second_revolution`
- `sprites` / `resource_id`: `GFX_news_event_YSS_three_year_plan`

Repair queries:
- `GFX_news_event_YSS_join_comintern`
- `GFX_news_event_YSS_african_union`
- `GFX_news_event_YSS_djibouti_liberated`
- `GFX_news_event_YSS_horn_of_africa_war`
- `GFX_news_event_YSS_mengistu_passes_away`
- `event picture GFX_news_event_YSS_zhanzhengji_takeover requires a registered event picture sprite in this mod or indexed roots; related indexed code: sprites/resource_id 'GFX_news_event_YSS_zhanzhengji_takeover', sprites/
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index
- do not substitute a random GFX sprite; use an indexed picture or ask for the intended asset

Suggested commands:
- `hoi4skill check-code-symbol --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --kind event_picture --symbol GFX_news_event_YSS_join_comintern`
- `hoi4skill query-clausewitz-library --query GFX_news_event_YSS_join_comintern --system event_picture`
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 10. validation_error

- blocking: `true`
- message: `idea African_Front_leader is referenced but not present in game index; related indexed code: ideas/idea 'YSS_African_Front_eco_idea', ideas/idea 'YSS_African_Front_eco_idea_1', ideas/idea 'faction_leader_Imperial_Front', ideas/idea 'CHI_three_princpals_n_d_idea', ideas/idea 'CHI_three_princpals_w_n_d_idea': C:\Users\andy\Projects\Adorable_heart_git\common\scripted_effects\YSS_scripted_effects.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `ideas` / `idea`: `CHI_three_princpals_p_a_c_idea`
- `ideas` / `idea`: `CHI_three_princpals_a_c_idea`
- `ideas` / `idea`: `CHI_three_princpals_n_idea`
- `ideas` / `idea`: `CHI_three_princpals_p_a_idea`
- `ideas` / `idea`: `CHI_three_princpals_w_n_idea`
- `sprites` / `resource_id`: `GFX_idea_YSS_African_Front_eco_idea`
- `sprites` / `resource_id`: `GFX_idea_YSS_African_Front_eco_idea_1`
- `ideas` / `idea`: `CHI_three_princpals_p_c_idea`

Repair queries:
- `CHI_three_princpals_p_a_c_idea`
- `CHI_three_princpals_a_c_idea`
- `CHI_three_princpals_n_idea`
- `CHI_three_princpals_p_a_idea`
- `CHI_three_princpals_w_n_idea`
- `idea African_Front_leader is referenced but not present in game index; related indexed code: ideas/idea 'YSS_African_Front_eco_idea', ideas/idea 'YSS_African_Front_eco_idea_1', ideas/idea 'faction_leader_Imperial_Front',
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index

Suggested commands:
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`

### 11. validation_error

- blocking: `true`
- message: `idea African_Front_member is referenced but not present in game index; related indexed code: ideas/idea 'YSS_African_Front_eco_idea', ideas/idea 'YSS_African_Front_eco_idea_1', ideas/idea 'organization_of_african_unity_member_idea', ideas/idea 'PAJ_R', ideas/idea 'BUL_fatherland_front_negative': C:\Users\andy\Projects\Adorable_heart_git\common\scripted_effects\YSS_scripted_effects.txt`
- required_action: `Fix the reported file without inventing syntax, then rerun strict validation and this repair-context command.`

Related indexed code:
- `sprites` / `resource_id`: `GFX_idea_YSS_African_Front_eco_idea`
- `sprites` / `resource_id`: `GFX_idea_YSS_African_Front_eco_idea_1`
- `sprites` / `resource_id`: `GFX_idea_PAJ_R`
- `ideas` / `idea`: `CHI_three_princpals_n_d_idea`
- `ideas` / `idea`: `CHI_three_princpals_w_n_d_idea`
- `sprites` / `resource_id`: `GFX_idea_NZL_r_a_cochrane`
- `sprites` / `resource_id`: `GFX_idea_PAJ_N`
- `sprites` / `resource_id`: `GFX_idea_CAN_r_b_bennett`

Repair queries:
- `GFX_idea_YSS_African_Front_eco_idea`
- `GFX_idea_YSS_African_Front_eco_idea_1`
- `GFX_idea_PAJ_R`
- `CHI_three_princpals_n_d_idea`
- `CHI_three_princpals_w_n_d_idea`
- `idea African_Front_member is referenced but not present in game index; related indexed code: ideas/idea 'YSS_African_Front_eco_idea', ideas/idea 'YSS_African_Front_eco_idea_1', ideas/idea 'organization_of_african_unity_m
... <truncated> ...`

Do not fix by:
- do not invent a Clausewitz key that is absent from the code index
- do not silence the error by deleting user-requested player-visible content
- do not skip final validation or downgrade strict-code-index

Suggested commands:
- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index`


## Required Next Commands

- `hoi4skill validate "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --strict-code-index --changed-only --changed "common/ai_strategy/YSS.txt" --changed "common/decisions/YSS_decisions.txt" --changed "common/on_actions/YSS_on_actions.txt" --changed "common/scripted_effects/YSS_scripted_effects.txt" --changed "events/event_YSS.txt" --changed "localisation/YSS_l_simp_chinese.yml" --output .hoi4skill/validation.json`
- `hoi4skill validate-repair-context "C:\Users\andy\Projects\Adorable_heart_git" --game-root "C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV" --changed-only --changed "common/ai_strategy/YSS.txt" --changed "common/decisions/YSS_decisions.txt" --changed "common/on_actions/YSS_on_actions.txt" --changed "common/scripted_effects/YSS_scripted_effects.txt" --changed "events/event_YSS.txt" --changed "localisation/YSS_l_simp_chinese.yml" --output .hoi4skill/ai_repair_context.json --markdown-output .hoi4skill/ai_repair_context.md`

## Anti Hallucination Rule

If a symbol, syntax, scope, picture, idea, or modifier is absent from this context and strict code index, fail or ask instead of inventing Clausewitz code.
