-- Puts back what orgrimmar_as_rows.sql changed: ai_name of 3401 and StartScript of 2460 back to nothing, and every row of its ids.
-- The shared condition 230121 stays (other migrations write it too, and it only names a test). Safe to run twice.
-- Restart the world server after it.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 3401 AND `ai_name` = 'EventAI';
UPDATE `quest_template` SET `StartScript` = 0 WHERE `entry` = 2460 AND `StartScript` = 2460;
DELETE FROM `conditions` WHERE `condition_entry` = 3401010;
DELETE FROM `quest_start_scripts` WHERE `id` = 2460;
DELETE FROM `creature_ai_events` WHERE `id` IN (3401001, 3401002, 3401003, 3401004, 3401005);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (3401001, 3401002, 3401003, 3401004, 3401005);
