-- Puts back what gilneas_city_as_rows.sql replaced, as d6_world had it when the migration
-- was written (scripts/tier2/gilneas_city.py). The rows the migration added are removed.
-- Genn's base rule 899705 is not put back: its action script 899705 is on no world, so it could run nothing.

UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 0 WHERE `entry` = 61263;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 0 WHERE `entry` = 61264;
UPDATE `creature_template` SET `ai_name` = '', `spell_list_id` = 180150 WHERE `entry` = 61365;
UPDATE `creature_template` SET `ai_name` = '', `spell_list_id` = 180154 WHERE `entry` = 61390;
UPDATE `creature_template` SET `ai_name` = '', `spell_list_id` = 180166 WHERE `entry` = 61418;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 180167 WHERE `entry` = 61419;
UPDATE `creature_template` SET `ai_name` = '', `spell_list_id` = 180169 WHERE `entry` = 61421;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 180170 WHERE `entry` = 61422;
UPDATE `creature_template` SET `ai_name` = '', `spell_list_id` = 180171 WHERE `entry` = 61423;
DELETE FROM `broadcast_text` WHERE `entry` IN (815001, 815002, 815003, 815004, 815005, 815006, 815007, 815008, 815009, 815010, 815011, 815012);
DELETE FROM `creature_ai_events` WHERE `id` IN (6126301, 6126302, 6126303, 6126304, 6126305, 6126306, 6126307, 6126308, 6126309, 6126310, 6126401, 6126402, 6126403, 6126404, 6126405, 6126406, 6126407, 6126408, 6126409, 6136501, 6136502, 6139001, 6139002, 6141800, 6141801, 6141802, 6141803, 6141804, 6141805, 6141806, 6141807, 6141901, 6141902, 6142101, 6142102, 6142201, 6142202, 6142301, 6142302);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (6126301, 6126302, 6126303, 6126304, 6126305, 6126306, 6126307, 6126308, 6126309, 6126310, 6126401, 6126402, 6126403, 6126404, 6126405, 6126406, 6126407, 6126408, 6126409, 6136501, 6136502, 6139001, 6139002, 6141800, 6141801, 6141802, 6141803, 6141804, 6141805, 6141806, 6141807, 6141901, 6141902, 6142101, 6142102, 6142201, 6142202, 6142301, 6142302);
DELETE FROM `generic_scripts` WHERE `id` IN (815001);
DELETE FROM `map_player_script` WHERE `map_id` = 815 AND `event` = 0 AND `script_id` = 815001;
DELETE FROM `creature_ai_events` WHERE `id` = 899712 AND `creature_id` = 61390;
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(899712, 61390, 0, 2, 0, 25, 0, 90, 1, 0, 0, 899706, 0, 0, 'Gilneas NPC (Greymane) - Say at 90% HP');

DELETE FROM `creature_ai_events` WHERE `id` = 899708 AND `creature_id` = 61365;
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(899708, 61365, 0, 2, 0, 25, 0, 90, 1, 0, 0, 899706, 0, 0, 'Gilneas NPC (Greymane) - Say at 90% HP');

