-- Puts back what hillsbrad_foothills_as_rows.sql changed: CompleteScript of 524 and 553 back to 0 (each only where it still
-- holds the value the rows set), and every quest_end_scripts row of 524 and 553 (the line has none of its own). Condition 121 is
-- the base data's and stays. Safe to run twice. Restart the world server after it.

UPDATE `quest_template` SET `CompleteScript` = 0 WHERE `entry` = 524 AND `CompleteScript` = 524;
UPDATE `quest_template` SET `CompleteScript` = 0 WHERE `entry` = 553 AND `CompleteScript` = 553;
DELETE FROM `quest_end_scripts` WHERE `id` IN (524, 553);
DELETE FROM `generic_scripts` WHERE `id` IN (1728001, 1728002, 1728003);
