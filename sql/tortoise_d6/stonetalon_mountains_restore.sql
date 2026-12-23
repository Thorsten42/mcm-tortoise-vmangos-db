-- Puts back what stonetalon_mountains_as_rows.sql changed: ai_name of 4276 and StartScript of 1090 back to nothing, and every row of its ids.
-- The shared condition 230121 stays (other migrations write it too). Each own condition goes only once nothing names it. Safe to run twice.
-- Restart the world server after it.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 4276 AND `ai_name` = 'EventAI';
UPDATE `quest_template` SET `StartScript` = 0 WHERE `entry` = 1090 AND `StartScript` = 1090;
DELETE FROM `quest_start_scripts` WHERE `id` = 1090;
DELETE FROM `creature_ai_events` WHERE `id` IN (4276011, 4276012, 4276013, 4276014, 4276015, 4276016);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (4276011, 4276012, 4276013, 4276014, 4276015, 4276016);
DELETE FROM `generic_scripts` WHERE `id` = 4276050;
-- the conditions last, each only once nothing names it
