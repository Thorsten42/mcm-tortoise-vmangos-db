-- Puts back what bloody_coins_as_rows.sql changed: undo/bc_rows_undo.sql (the undo of the package).
-- 2026-11-17 Bloody Coins, undo of the rows of mod-event-bloody-coins: the three templates' menus back to 0 (only
-- where each still holds the menu the rows set), the options, the gossip scripts, the menus and the text deleted by
-- their full values, then each condition by its id and values, only once nothing names it. Every world that took the
-- update; restart the world server after it. Safe to run twice.
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 50015 AND `name` = 'Trixy Gollavix' AND `gossip_menu_id` = 5501601 AND `npc_flags` = 1 AND `ai_name` = '' AND `script_name` = 'npc_arena_vendor';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 80926 AND `name` = 'Goroth' AND `gossip_menu_id` = 5501602 AND `npc_flags` = 1 AND `ai_name` = '' AND `script_name` = 'npc_arena_ambassador';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 80927 AND `name` = 'Fergus' AND `gossip_menu_id` = 5501602 AND `npc_flags` = 1 AND `ai_name` = '' AND `script_name` = 'npc_arena_ambassador';
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 0 AND `option_icon` = 3 AND `option_text` = 'Speed (15 seconds): 1 Bloody Coin' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501611 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 1 AND `option_icon` = 3 AND `option_text` = 'Stamina (30 minutes): 3 Bloody Coins' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501612 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 2 AND `option_icon` = 3 AND `option_text` = 'Intellect (30 minutes): 3 Bloody Coins' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501613 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 3 AND `option_icon` = 3 AND `option_text` = 'Agility (30 minutes): 3 Bloody Coins' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501614 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 4 AND `option_icon` = 3 AND `option_text` = 'Strength (30 minutes): 3 Bloody Coins' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501615 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501601 AND `id` = 5 AND `option_icon` = 3 AND `option_text` = 'Spirit (30 minutes): 3 Bloody Coins' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501616 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5501602 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Take me to the arena!' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5501621 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501605) AND `comments` = 'Trixy Gollavix - Speed: no coin, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501605) AND `comments` = 'Trixy Gollavix - Speed: no coin, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501603) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Speed: no coin, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Speed: 1 Bloody Coin taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Speed: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 2379 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Speed: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501611 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Speed: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Stamina: fewer than 3 coins, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Stamina: fewer than 3 coins, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501604) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Stamina: fewer than 3 coins, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Stamina: 3 Bloody Coins taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Stamina: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 12178 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Stamina: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501612 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Stamina: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Intellect: fewer than 3 coins, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Intellect: fewer than 3 coins, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501604) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Intellect: fewer than 3 coins, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Intellect: 3 Bloody Coins taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Intellect: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 12176 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Intellect: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501613 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Intellect: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Agility: fewer than 3 coins, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Agility: fewer than 3 coins, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501604) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Agility: fewer than 3 coins, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Agility: 3 Bloody Coins taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Agility: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 12174 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Agility: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501614 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Agility: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Strength: fewer than 3 coins, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Strength: fewer than 3 coins, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501604) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Strength: fewer than 3 coins, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Strength: 3 Bloody Coins taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Strength: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 12179 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Strength: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501615 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Strength: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5501631 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Spirit: fewer than 3 coins, the notification to the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5501606) AND `comments` = 'Trixy Gollavix - Spirit: fewer than 3 coins, the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 2 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5501604) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Spirit: fewer than 3 coins, nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 3 AND `command` = 40 AND `datalong` = 50015 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Spirit: 3 Bloody Coins taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 14867 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Spirit: Trixy casts her visual on herself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 12177 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 5 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Spirit: the player casts the buff on himself';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501616 AND `delay` = 0 AND `priority` = 6 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Trixy Gollavix - Spirit: the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501621 AND `delay` = 0 AND `priority` = 0 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Fight Promoter - the window closes';
DELETE FROM `gossip_scripts`
WHERE `id` = 5501621 AND `delay` = 0 AND `priority` = 1 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -13233.05957) < 0.01 AND ABS(`y` - 218.713669) < 0.01 AND ABS(`z` - 31.868229) < 0.01 AND ABS(`o` - 1.079525) < 0.01 AND `condition_id` = 0 AND `comments` = 'Fight Promoter - the player goes to the Gurubashi Arena';
DELETE FROM `gossip_menu`
WHERE `entry` = 5501601 AND `text_id` = 90316 AND `script_id` = 0 AND `condition_id` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `gossip_menu_id` = 5501601)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5501601);
DELETE FROM `gossip_menu`
WHERE `entry` = 5501602 AND `text_id` = 90004 AND `script_id` = 0 AND `condition_id` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `gossip_menu_id` = 5501602)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5501602);
DELETE FROM `broadcast_text`
WHERE `entry` = 5501631 AND `male_text` = 'Not enough Bloody Coins.' AND `female_text` = 'Not enough Bloody Coins.' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND `dataint` = 5501631);
DELETE FROM `conditions`
WHERE `condition_entry` = 5501603 AND `type` = 2 AND `value1` = 50015 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5501603)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5501603) OR (`command` IN (61, 63, 69) AND 5501603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501603) OR (`command` IN (68, 151) AND `dataint` = 5501603))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5501603 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5501603) OR (c.`type` = 80 AND c.`value1` = 5501603));
DELETE FROM `conditions`
WHERE `condition_entry` = 5501604 AND `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5501604)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5501604) OR (`command` IN (61, 63, 69) AND 5501604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501604) OR (`command` IN (68, 151) AND `dataint` = 5501604))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5501604 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5501604) OR (c.`type` = 80 AND c.`value1` = 5501604));
DELETE FROM `conditions`
WHERE `condition_entry` = 5501605 AND `type` = 2 AND `value1` = 50015 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5501605)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5501605) OR (`command` IN (61, 63, 69) AND 5501605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501605) OR (`command` IN (68, 151) AND `dataint` = 5501605))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5501605 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5501605) OR (c.`type` = 80 AND c.`value1` = 5501605));
DELETE FROM `conditions`
WHERE `condition_entry` = 5501606 AND `type` = 2 AND `value1` = 50015 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5501606)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5501606) OR (`command` IN (61, 63, 69) AND 5501606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5501606) OR (`command` IN (68, 151) AND `dataint` = 5501606))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5501606 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5501606) OR (c.`type` = 80 AND c.`value1` = 5501606));
