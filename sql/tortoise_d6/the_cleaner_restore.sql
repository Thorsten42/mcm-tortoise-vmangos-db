-- Puts back what the_cleaner_as_rows.sql changed: ai_name of 14503 back to '' (where it is EventAI and the script name
-- stands) and every row of its ids gone. Safe to run twice. Restart the world server after it.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 14503 AND `ai_name` = 'EventAI' AND `script_name` = 'npc_the_cleaner';
DELETE FROM `creature_ai_events` WHERE `id` IN (1450301, 1450302, 1450303, 1450304);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (1450301, 1450302, 1450303, 1450304);
DELETE FROM `locales_broadcast_text` WHERE `entry` IN (1450301);
DELETE FROM `broadcast_text` WHERE `entry` IN (1450301);
