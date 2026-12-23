-- Puts back what redridge_mountains_as_rows.sql changed: ai_name of 349 and StartScript of 219 back to nothing, and every row of its ids.
-- The shared conditions 230121, 230126 and 230130 stay (other migrations write them too). Safe to run twice.
-- Restart the world server after it.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 349 AND `ai_name` = 'EventAI';
UPDATE `quest_template` SET `StartScript` = 0 WHERE `entry` = 219 AND `StartScript` = 219;
DELETE FROM `conditions` WHERE `condition_entry` IN (3490030, 3490031, 3490032);
DELETE FROM `quest_start_scripts` WHERE `id` = 219;
DELETE FROM `creature_ai_events` WHERE `id` IN (3490001, 3490002, 3490003, 3490004, 3490005);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (3490001, 3490002, 3490003, 3490004, 3490005);
DELETE FROM `generic_scripts` WHERE `id` IN (3490011, 3490012, 3490013, 3490014);
DELETE FROM `creature_movement_template` WHERE `entry` = 349 AND `point` BETWEEN 1 AND 54;
