-- The rows of mod-event-mirage-raceway for a world without the module: the same statements as
-- update/20261118870000_world.sql with what update/20261118890000_world.sql changes (the countdown texts THREE, TWO, ONE
-- and THE RACE HAS BEGUN at chat type 0; the script names of 50529, 50531 and 50537 cleared, at the end) and what
-- update/20261118990000_world.sql changes (the pool spawner 5503301 summons the checkpoint triggers and the pool markers
-- from its spawn scripts 5503302 and 5503303; a speed bonus trigger is summoned by its marker), one file.
-- The module as fixed by c67ef217b (on fork 1181dev 95737e76c). Restore: mirage_raceway_restore.sql.
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502901, 'Get ready! Shimmering Flats race event is about to start! Make haste if you wish to attend!', NULL, 4, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502901)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502902, 'You are registered for a test race.', NULL, 4, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502902)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502903, 'The race has ended!', NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502903)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502904, '$n cancelled the race!', NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502904)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502905, '$n has won the race!', NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502905)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502906, 'THREE', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502906)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502907, 'TWO', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502907)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502908, 'ONE', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502908)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5502909, 'THE RACE HAS BEGUN', NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `broadcast_text` WHERE `entry` = 5502909)
AND 3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`);

SET @mirage_units = (3 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 4507 AND `script_name` = 'npc_daisy') OR (`entry` = 50533 AND `script_name` = 'npc_dolores') OR (`entry` = 50513 AND `script_name` = 'npc_race_sheep')) `g`));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502901, 71, 2, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502901)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_p0 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502902, 71, 2, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502902)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_q1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502903, 71, 2, 2, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502903)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_q2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502904, 71, 2, 1000, 1, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502904)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1000 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_ge1000 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1000 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502905, 71, 2, 2000, 1, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502905)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2000 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_ge2000 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2000 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502906, 71, 2, 2000, 1, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502906)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2000 AND `flags` = 1 AND `value3` = 1 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_lt2000 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2000 AND `flags` = 1 AND `value3` = 1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502907, -1, @mirage_ge1000, @mirage_lt2000, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502907)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_lt2000 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_ge1000 IS NOT NULL
AND @mirage_lt2000 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_racer1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_lt2000 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502908, 71, 2, 1018, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502908)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1018 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_win1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1018 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502909, 71, 2, 2008, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502909)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2008 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_win2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2008 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502910, 71, 2, 1999, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502910)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1999 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_winner1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1999 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502911, 71, 2, 2999, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502911)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2999 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_winner2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 2999 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502912, 71, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502912)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0eq0 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502913, 71, 0, 1, 1, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502913)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0ge1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502914, 71, 0, -3, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502914)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0_cancel = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502915, 71, 0, -4, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502915)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0_win = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502916, 71, 0, -2, 2, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502916)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -2 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0_ending = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = -2 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502917, 71, 0, 0, 2, 0, 2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502917)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 2 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0le0_sw = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 2 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502918, 71, 0, 0, 0, 0, 3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502918)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d0ne0_sw = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502919, 71, 1, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502919)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d1eq0 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502920, 71, 1, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502920)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d1eq1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502921, 71, 1, 2, 1, 0, 2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502921)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 1 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d1ge2_sw = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502922, 71, 2, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502922)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_d2eq1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502923, -1, @mirage_d0ge1, @mirage_d2eq1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502923)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_d2eq1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0ge1 IS NOT NULL
AND @mirage_d2eq1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_end_left = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_d2eq1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502924, 8, 50310, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502924)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 8 AND `value1` = 50310 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_rew50310 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 50310 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502925, 8, 50312, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502925)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 8 AND `value1` = 50312 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_rew50312 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 50312 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502926, 8, 50310, 0, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502926)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 8 AND `value1` = 50310 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_nrew50310 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 50310 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502927, 8, 50312, 0, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502927)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 8 AND `value1` = 50312 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_nrew50312 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 50312 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502928, 9, 50310, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502928)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50310 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_tk50310 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50310 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502929, 9, 50311, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502929)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50311 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_tk50311 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50311 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502930, 9, 50312, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502930)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50312 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_tk50312 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50312 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502931, 9, 50313, 1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502931)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50313 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_tk50313 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50313 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502932, 9, 50310, 1, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502932)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50310 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_ntk50310 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50310 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502933, 9, 50311, 1, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502933)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 9 AND `value1` = 50311 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_ntk50311 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 50311 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502934, -2, @mirage_rew50310, @mirage_rew50312, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502934)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_rew50310 AND `value2` = @mirage_rew50312 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_rew50310 IS NOT NULL
AND @mirage_rew50312 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_rew_any = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_rew50310 AND `value2` = @mirage_rew50312 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502935, -1, @mirage_rew50310, @mirage_tk50311, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502935)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50310 AND `value2` = @mirage_tk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_rew50310 IS NOT NULL
AND @mirage_tk50311 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_gob_ready = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50310 AND `value2` = @mirage_tk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502936, -1, @mirage_rew50312, @mirage_tk50313, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502936)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50312 AND `value2` = @mirage_tk50313 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_rew50312 IS NOT NULL
AND @mirage_tk50313 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_gno_ready = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50312 AND `value2` = @mirage_tk50313 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502937, -1, @mirage_rew50312, @mirage_tk50313, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502937)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50312 AND `value2` = @mirage_tk50313 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_rew50312 IS NOT NULL
AND @mirage_tk50313 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_gno_not = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_rew50312 AND `value2` = @mirage_tk50313 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502938, 80, @mirage_q1, 0, 1, 2, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502938)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 2)
AND @mirage_q1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_qfull1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 2) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502939, 80, @mirage_q2, 0, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502939)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1)
AND @mirage_q2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_qfull2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502940, 80, @mirage_q1, 0, 1, 2, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502940)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 2)
AND @mirage_q1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_qopen1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_q1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 2) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502941, -1, @mirage_d0le0_sw, @mirage_p0, @mirage_qfull1, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502941)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_p0 AND `flags` = 0 AND `value3` = @mirage_qfull1 AND `value4` = 0)
AND @mirage_d0le0_sw IS NOT NULL
AND @mirage_p0 IS NOT NULL
AND @mirage_qfull1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_page_full = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_p0 AND `flags` = 0 AND `value3` = @mirage_qfull1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502942, -1, @mirage_d0le0_sw, @mirage_p0, @mirage_qopen1, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502942)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_p0 AND `flags` = 0 AND `value3` = @mirage_qopen1 AND `value4` = 0)
AND @mirage_d0le0_sw IS NOT NULL
AND @mirage_p0 IS NOT NULL
AND @mirage_qopen1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_open1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_p0 AND `flags` = 0 AND `value3` = @mirage_qopen1 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502943, -1, @mirage_open1, @mirage_gob_ready, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502943)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gob_ready AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_open1 IS NOT NULL
AND @mirage_gob_ready IS NOT NULL
AND @mirage_units = 1;
SET @mirage_join_goblin = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gob_ready AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502944, -1, @mirage_open1, @mirage_gno_ready, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502944)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gno_ready AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_open1 IS NOT NULL
AND @mirage_gno_ready IS NOT NULL
AND @mirage_units = 1;
SET @mirage_join_gnome = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gno_ready AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502945, -1, @mirage_open1, @mirage_gob_ready, @mirage_gno_not, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502945)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gob_ready AND `flags` = 0 AND `value3` = @mirage_gno_not AND `value4` = 0)
AND @mirage_open1 IS NOT NULL
AND @mirage_gob_ready IS NOT NULL
AND @mirage_gno_not IS NOT NULL
AND @mirage_units = 1;
SET @mirage_page_goblin = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_open1 AND `value2` = @mirage_gob_ready AND `flags` = 0 AND `value3` = @mirage_gno_not AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502946, -1, @mirage_d0le0_sw, @mirage_q1, @mirage_rew_any, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502946)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_q1 AND `flags` = 0 AND `value3` = @mirage_rew_any AND `value4` = 0)
AND @mirage_d0le0_sw IS NOT NULL
AND @mirage_q1 IS NOT NULL
AND @mirage_rew_any IS NOT NULL
AND @mirage_units = 1;
SET @mirage_leave = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0le0_sw AND `value2` = @mirage_q1 AND `flags` = 0 AND `value3` = @mirage_rew_any AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502947, -1, @mirage_p0, @mirage_d0ne0_sw, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502947)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0ne0_sw AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_p0 IS NOT NULL
AND @mirage_d0ne0_sw IS NOT NULL
AND @mirage_units = 1;
SET @mirage_page_running = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0ne0_sw AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502948, -1, @mirage_p0, @mirage_d0le0_sw, @mirage_nrew50310, @mirage_tk50310, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502948)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0le0_sw AND `flags` = 0 AND `value3` = @mirage_nrew50310 AND `value4` = @mirage_tk50310)
AND @mirage_p0 IS NOT NULL
AND @mirage_d0le0_sw IS NOT NULL
AND @mirage_nrew50310 IS NOT NULL
AND @mirage_tk50310 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_test_goblin = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0le0_sw AND `flags` = 0 AND `value3` = @mirage_nrew50310 AND `value4` = @mirage_tk50310) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502949, -1, @mirage_p0, @mirage_d0le0_sw, @mirage_nrew50312, @mirage_tk50312, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502949)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0le0_sw AND `flags` = 0 AND `value3` = @mirage_nrew50312 AND `value4` = @mirage_tk50312)
AND @mirage_p0 IS NOT NULL
AND @mirage_d0le0_sw IS NOT NULL
AND @mirage_nrew50312 IS NOT NULL
AND @mirage_tk50312 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_test_gnome = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_p0 AND `value2` = @mirage_d0le0_sw AND `flags` = 0 AND `value3` = @mirage_nrew50312 AND `value4` = @mirage_tk50312) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502950, 46, 0, 0, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502950)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_dead = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502951, 46, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502951)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_alive = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502952, 1, 50061, -1, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502952)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 1 AND `value1` = 50061 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_no_gnome_car = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 50061 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502953, 1, 50062, -1, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502953)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 1 AND `value1` = 50062 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_no_goblin_car = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 50062 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502954, -1, @mirage_no_gnome_car, @mirage_no_goblin_car, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502954)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_no_gnome_car AND `value2` = @mirage_no_goblin_car AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_no_gnome_car IS NOT NULL
AND @mirage_no_goblin_car IS NOT NULL
AND @mirage_units = 1;
SET @mirage_no_car = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_no_gnome_car AND `value2` = @mirage_no_goblin_car AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502955, -2, @mirage_dead, @mirage_no_car, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502955)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_dead AND `value2` = @mirage_no_car AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_dead IS NOT NULL
AND @mirage_no_car IS NOT NULL
AND @mirage_units = 1;
SET @mirage_bad = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_dead AND `value2` = @mirage_no_car AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502956, -1, @mirage_racer1, @mirage_bad, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502956)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_bad AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_racer1 IS NOT NULL
AND @mirage_bad IS NOT NULL
AND @mirage_units = 1;
SET @mirage_problem1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_bad AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502957, -1, @mirage_ge2000, @mirage_bad, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502957)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_bad AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_ge2000 IS NOT NULL
AND @mirage_bad IS NOT NULL
AND @mirage_units = 1;
SET @mirage_problem2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_bad AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502958, 80, @mirage_problem1, 0, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502958)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_problem1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1)
AND @mirage_problem1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_any_problem1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_problem1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502959, 80, @mirage_problem2, 0, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502959)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_problem2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1)
AND @mirage_problem2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_any_problem2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_problem2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502960, -1, @mirage_d0ge1, @mirage_any_problem1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502960)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_problem1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0ge1 IS NOT NULL
AND @mirage_any_problem1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_end_problem1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_problem1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502961, -1, @mirage_d0ge1, @mirage_any_problem2, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502961)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_problem2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0ge1 IS NOT NULL
AND @mirage_any_problem2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_end_problem2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_problem2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502962, 80, @mirage_win1, 0, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502962)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_win1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1)
AND @mirage_win1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_any_win1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_win1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502963, 80, @mirage_win2, 0, 1, 1, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502963)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_win2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1)
AND @mirage_win2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_any_win2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_win2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502964, -1, @mirage_d0ge1, @mirage_any_win1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502964)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_win1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0ge1 IS NOT NULL
AND @mirage_any_win1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_end_win1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_win1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502965, -1, @mirage_d0ge1, @mirage_any_win2, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502965)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_win2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0ge1 IS NOT NULL
AND @mirage_any_win2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_end_win2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0ge1 AND `value2` = @mirage_any_win2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502966, -1, @mirage_winner1, @mirage_tk50311, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502966)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner1 AND `value2` = @mirage_tk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_winner1 IS NOT NULL
AND @mirage_tk50311 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_credit_goblin1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner1 AND `value2` = @mirage_tk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502967, -1, @mirage_winner1, @mirage_ntk50311, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502967)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner1 AND `value2` = @mirage_ntk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_winner1 IS NOT NULL
AND @mirage_ntk50311 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_credit_gnome1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner1 AND `value2` = @mirage_ntk50311 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502968, -1, @mirage_winner2, @mirage_tk50310, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502968)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner2 AND `value2` = @mirage_tk50310 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_winner2 IS NOT NULL
AND @mirage_tk50310 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_credit_goblin2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner2 AND `value2` = @mirage_tk50310 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502969, -1, @mirage_winner2, @mirage_ntk50310, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502969)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner2 AND `value2` = @mirage_ntk50310 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_winner2 IS NOT NULL
AND @mirage_ntk50310 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_credit_gnome2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_winner2 AND `value2` = @mirage_ntk50310 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502970, 109, 7, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502970)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 109 AND `value1` = 7 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_flying = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 109 AND `value1` = 7 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502971, 38, 100, 2, 12, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502971)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 38 AND `value1` = 100 AND `value2` = 2 AND `flags` = 1 AND `value3` = 12 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_far = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 100 AND `value2` = 2 AND `flags` = 1 AND `value3` = 12 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502972, -2, @mirage_dead, @mirage_flying, @mirage_far, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502972)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_dead AND `value2` = @mirage_flying AND `flags` = 0 AND `value3` = @mirage_far AND `value4` = 0)
AND @mirage_dead IS NOT NULL
AND @mirage_flying IS NOT NULL
AND @mirage_far IS NOT NULL
AND @mirage_units = 1;
SET @mirage_bad_start = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_dead AND `value2` = @mirage_flying AND `flags` = 0 AND `value3` = @mirage_far AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502973, -1, @mirage_q1, @mirage_bad_start, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502973)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_q1 AND `value2` = @mirage_bad_start AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_q1 IS NOT NULL
AND @mirage_bad_start IS NOT NULL
AND @mirage_units = 1;
SET @mirage_drop1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_q1 AND `value2` = @mirage_bad_start AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502974, -1, @mirage_d0eq0, @mirage_qfull1, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502974)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0eq0 AND `value2` = @mirage_qfull1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0eq0 IS NOT NULL
AND @mirage_qfull1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_start1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0eq0 AND `value2` = @mirage_qfull1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502975, -1, @mirage_q2, @mirage_bad_start, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502975)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_q2 AND `value2` = @mirage_bad_start AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_q2 IS NOT NULL
AND @mirage_bad_start IS NOT NULL
AND @mirage_units = 1;
SET @mirage_drop2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_q2 AND `value2` = @mirage_bad_start AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502976, -1, @mirage_d0eq0, @mirage_qfull2, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502976)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0eq0 AND `value2` = @mirage_qfull2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_d0eq0 IS NOT NULL
AND @mirage_qfull2 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_start2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_d0eq0 AND `value2` = @mirage_qfull2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502977, 38, 15, 2, 12, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502977)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 38 AND `value1` = 15 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_within15 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 15 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502978, -1, @mirage_racer1, @mirage_within15, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502978)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_within15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_racer1 IS NOT NULL
AND @mirage_within15 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_markable1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_within15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502979, -1, @mirage_racer1, @mirage_within15, 0, 0, 2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502979)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_within15 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0)
AND @mirage_racer1 IS NOT NULL
AND @mirage_within15 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_markable1_sw = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_racer1 AND `value2` = @mirage_within15 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502980, 80, @mirage_racer1, 0, 1, 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502980)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_racer1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1)
AND @mirage_racer1 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_no_racer1 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_racer1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502981, -1, @mirage_ge2000, @mirage_within15, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502981)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_within15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_ge2000 IS NOT NULL
AND @mirage_within15 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_markable2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_within15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502982, -1, @mirage_ge2000, @mirage_within15, 0, 0, 2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502982)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_within15 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0)
AND @mirage_ge2000 IS NOT NULL
AND @mirage_within15 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_markable2_sw = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge2000 AND `value2` = @mirage_within15 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502983, 80, @mirage_ge2000, 0, 1, 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502983)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_ge2000 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1)
AND @mirage_ge2000 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_no_racer2 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_ge2000 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502984, 80, @mirage_ge1000, 0, 1, 1, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502984)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_ge1000 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1)
AND @mirage_ge1000 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_no_racing = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @mirage_ge1000 AND `value2` = 0 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502985, 38, 5, 2, 12, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502985)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_within5 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502986, -1, @mirage_ge1000, @mirage_within5, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502986)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_within5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND @mirage_ge1000 IS NOT NULL
AND @mirage_within5 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_speed_hit = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_within5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502987, 38, 3, 2, 12, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502987)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 38 AND `value1` = 3 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_within3 = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 3 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502988, 1, 4079, -1, 0, 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502988)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 1 AND `value1` = 4079 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND @mirage_units = 1;
SET @mirage_no_cloak = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 4079 AND `value2` = -1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502989, -1, @mirage_ge1000, @mirage_within3, @mirage_no_cloak, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502989)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_within3 AND `flags` = 0 AND `value3` = @mirage_no_cloak AND `value4` = 0)
AND @mirage_ge1000 IS NOT NULL
AND @mirage_within3 IS NOT NULL
AND @mirage_no_cloak IS NOT NULL
AND @mirage_units = 1;
SET @mirage_sheep_hit = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @mirage_ge1000 AND `value2` = @mirage_within3 AND `flags` = 0 AND `value3` = @mirage_no_cloak AND `value4` = 0) `c`);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502990, -2, @mirage_q1, @mirage_q2, @mirage_ge1000, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502990)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_q1 AND `value2` = @mirage_q2 AND `flags` = 0 AND `value3` = @mirage_ge1000 AND `value4` = 0)
AND @mirage_q1 IS NOT NULL
AND @mirage_q2 IS NOT NULL
AND @mirage_ge1000 IS NOT NULL
AND @mirage_units = 1;
SET @mirage_ours = (SELECT MIN(`c`.`condition_entry`) FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @mirage_q1 AND `value2` = @mirage_q2 AND `flags` = 0 AND `value3` = @mirage_ge1000 AND `value4` = 0) `c`);
SET @mirage_ready = (@mirage_p0 IS NOT NULL AND @mirage_q1 IS NOT NULL AND @mirage_q2 IS NOT NULL AND @mirage_ge1000 IS NOT NULL AND @mirage_ge2000 IS NOT NULL AND @mirage_lt2000 IS NOT NULL AND @mirage_racer1 IS NOT NULL AND @mirage_win1 IS NOT NULL AND @mirage_win2 IS NOT NULL AND @mirage_winner1 IS NOT NULL AND @mirage_winner2 IS NOT NULL AND @mirage_d0eq0 IS NOT NULL AND @mirage_d0ge1 IS NOT NULL AND @mirage_d0_cancel IS NOT NULL AND @mirage_d0_win IS NOT NULL AND @mirage_d0_ending IS NOT NULL AND @mirage_d0le0_sw IS NOT NULL AND @mirage_d0ne0_sw IS NOT NULL AND @mirage_d1eq0 IS NOT NULL AND @mirage_d1eq1 IS NOT NULL AND @mirage_d1ge2_sw IS NOT NULL AND @mirage_d2eq1 IS NOT NULL AND @mirage_end_left IS NOT NULL AND @mirage_rew50310 IS NOT NULL AND @mirage_rew50312 IS NOT NULL AND @mirage_nrew50310 IS NOT NULL AND @mirage_nrew50312 IS NOT NULL AND @mirage_tk50310 IS NOT NULL AND @mirage_tk50311 IS NOT NULL AND @mirage_tk50312 IS NOT NULL AND @mirage_tk50313 IS NOT NULL AND @mirage_ntk50310 IS NOT NULL AND @mirage_ntk50311 IS NOT NULL AND @mirage_rew_any IS NOT NULL AND @mirage_gob_ready IS NOT NULL AND @mirage_gno_ready IS NOT NULL AND @mirage_gno_not IS NOT NULL AND @mirage_qfull1 IS NOT NULL AND @mirage_qfull2 IS NOT NULL AND @mirage_qopen1 IS NOT NULL AND @mirage_page_full IS NOT NULL AND @mirage_open1 IS NOT NULL AND @mirage_join_goblin IS NOT NULL AND @mirage_join_gnome IS NOT NULL AND @mirage_page_goblin IS NOT NULL AND @mirage_leave IS NOT NULL AND @mirage_page_running IS NOT NULL AND @mirage_test_goblin IS NOT NULL AND @mirage_test_gnome IS NOT NULL AND @mirage_dead IS NOT NULL AND @mirage_alive IS NOT NULL AND @mirage_no_gnome_car IS NOT NULL AND @mirage_no_goblin_car IS NOT NULL AND @mirage_no_car IS NOT NULL AND @mirage_bad IS NOT NULL AND @mirage_problem1 IS NOT NULL AND @mirage_problem2 IS NOT NULL AND @mirage_any_problem1 IS NOT NULL AND @mirage_any_problem2 IS NOT NULL AND @mirage_end_problem1 IS NOT NULL AND @mirage_end_problem2 IS NOT NULL AND @mirage_any_win1 IS NOT NULL AND @mirage_any_win2 IS NOT NULL AND @mirage_end_win1 IS NOT NULL AND @mirage_end_win2 IS NOT NULL AND @mirage_credit_goblin1 IS NOT NULL AND @mirage_credit_gnome1 IS NOT NULL AND @mirage_credit_goblin2 IS NOT NULL AND @mirage_credit_gnome2 IS NOT NULL AND @mirage_flying IS NOT NULL AND @mirage_far IS NOT NULL AND @mirage_bad_start IS NOT NULL AND @mirage_drop1 IS NOT NULL AND @mirage_start1 IS NOT NULL AND @mirage_drop2 IS NOT NULL AND @mirage_start2 IS NOT NULL AND @mirage_within15 IS NOT NULL AND @mirage_markable1 IS NOT NULL AND @mirage_markable1_sw IS NOT NULL AND @mirage_no_racer1 IS NOT NULL AND @mirage_markable2 IS NOT NULL AND @mirage_markable2_sw IS NOT NULL AND @mirage_no_racer2 IS NOT NULL AND @mirage_no_racing IS NOT NULL AND @mirage_within5 IS NOT NULL AND @mirage_speed_hit IS NOT NULL AND @mirage_within3 IS NOT NULL AND @mirage_no_cloak IS NOT NULL AND @mirage_sheep_hit IS NOT NULL AND @mirage_ours IS NOT NULL AND @mirage_units = 1);

INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502901, 4507, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502901, 0, 0, 'Mirage Raceway - every update (daisy)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502901)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502902, 50533, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502902, 0, 0, 'Mirage Raceway - every update (dolores)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502902)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502903, 5502903, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502903, 0, 0, 'Mirage Raceway - every update (crystal1)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502903)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502904, 5502904, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502904, 0, 0, 'Mirage Raceway - every update (crystal2)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502904)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502905, 5502905, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502905, 0, 0, 'Mirage Raceway - every update (speed)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502905)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5502906, 50513, 0, 1, 0, 100, 129, 1, 1, 1, 1, 5502906, 0, 0, 'Mirage Raceway - every update (sheep)' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502906)
AND @mirage_ready = 1;

INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502901 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 0 AS `datalong`, 4294967294 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_end_left AS `condition_id`, 'Mirage Raceway - a racer left the map: the race ends silently' AS `comments` UNION ALL
SELECT 5502901, 0, 1, 114, 0, 4294967293, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_end_problem1, 'Mirage Raceway - a racer dead or out of his car: the race ends' UNION ALL
SELECT 5502901, 0, 2, 68, 5502901, 65541, 0, 0, 0, 0, 0, 4, @mirage_problem1, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_cancel, 'Mirage Raceway - the first such racer: the cancel yell if he lives' UNION ALL
SELECT 5502901, 0, 3, 114, 0, 4294967292, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_end_win1, 'Mirage Raceway - a racer with every checkpoint: the race is won' UNION ALL
SELECT 5502901, 0, 4, 68, 5502902, 5, 0, 0, 0, 0, 0, 4, @mirage_win1, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_win, 'Mirage Raceway - every such racer wins' UNION ALL
SELECT 5502901, 0, 5, 39, 5502904, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_ending, 'Mirage Raceway - the end, after the yells' UNION ALL
SELECT 5502901, 0, 6, 68, 5502908, 5, 0, 0, 0, 0, 0, 4, @mirage_drop1, 0, 0, 0, 0, 0, 0, 0, @mirage_start1, 'Mirage Raceway - the queue is full: the dead, the flying and the far leave it' UNION ALL
SELECT 5502901, 0, 7, 39, 5502909, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, @mirage_start1, 'Mirage Raceway - then the start, if the queue is still full'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502901)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502903 AS `id`, 0 AS `delay`, 0 AS `priority`, 18 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_no_racer1 AS `condition_id`, 'Mirage Raceway - no racer of its race on the map: the checkpoint goes' AS `comments` UNION ALL
SELECT 5502903, 0, 1, 68, 5502924, 7, 0, 0, 1000039, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the listed racers within 15 yd lose a mark' UNION ALL
SELECT 5502903, 0, 2, 68, 5502926, 3, 0, 20, 1000039, 1, 11, 18, @mirage_markable1, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every racer within 15 yd of the crystal gains one and is listed'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502903)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502902 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 0 AS `datalong`, 4294967294 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_end_left AS `condition_id`, 'Mirage Raceway - a racer left the map: the race ends silently' AS `comments` UNION ALL
SELECT 5502902, 0, 1, 114, 0, 4294967293, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_end_problem2, 'Mirage Raceway - a racer dead or out of his car: the race ends' UNION ALL
SELECT 5502902, 0, 2, 68, 5502901, 65541, 0, 0, 0, 0, 0, 4, @mirage_problem2, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_cancel, 'Mirage Raceway - the first such racer: the cancel yell if he lives' UNION ALL
SELECT 5502902, 0, 3, 114, 0, 4294967292, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_end_win2, 'Mirage Raceway - a racer with every checkpoint: the race is won' UNION ALL
SELECT 5502902, 0, 4, 68, 5502903, 5, 0, 0, 0, 0, 0, 4, @mirage_win2, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_win, 'Mirage Raceway - every such racer wins' UNION ALL
SELECT 5502902, 0, 5, 39, 5502905, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, @mirage_d0_ending, 'Mirage Raceway - the end, after the yells' UNION ALL
SELECT 5502902, 0, 6, 68, 5502908, 5, 0, 0, 0, 0, 0, 4, @mirage_drop2, 0, 0, 0, 0, 0, 0, 0, @mirage_start2, 'Mirage Raceway - the queue is full: the dead, the flying and the far leave it' UNION ALL
SELECT 5502902, 0, 7, 39, 5502910, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, @mirage_start2, 'Mirage Raceway - then the start, if the queue is still full'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502902)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502904 AS `id`, 0 AS `delay`, 0 AS `priority`, 18 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_no_racer2 AS `condition_id`, 'Mirage Raceway - no racer of its race on the map: the checkpoint goes' AS `comments` UNION ALL
SELECT 5502904, 0, 1, 68, 5502925, 7, 0, 0, 1000039, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the listed racers within 15 yd lose a mark' UNION ALL
SELECT 5502904, 0, 2, 68, 5502926, 3, 0, 20, 1000039, 1, 11, 18, @mirage_markable2, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every racer within 15 yd of the crystal gains one and is listed'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502904)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502905 AS `id`, 0 AS `delay`, 0 AS `priority`, 18 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_no_racing AS `condition_id`, 'Mirage Raceway - no racer on the map: the speed bonus goes' AS `comments` UNION ALL
SELECT 5502905, 0, 1, 68, 5502927, 3, 0, 10, 1000051, 1, 11, 18, @mirage_speed_hit, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every racer within 5 yd of the bonus is sped up'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502905)
AND @mirage_ready = 1;
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502906 AS `id`, 0 AS `delay`, 0 AS `priority`, 18 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_no_racing AS `condition_id`, 'Mirage Raceway - no racer on the map: the sheep goes' AS `comments` UNION ALL
SELECT 5502906, 0, 1, 68, 5502928, 65541, 0, 0, 0, 0, 0, 4, @mirage_sheep_hit, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the first racer within 3 yd and not cloaked: the sheep explodes on him'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5502906)
AND @mirage_ready = 1;

INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5502901, 11686, 0, 0, 0, 0, 'Mirage Raceway Pool Marker (real)', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, '', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5502901)
AND @mirage_ready = 1;
INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5502902, 11686, 0, 0, 0, 0, 'Mirage Raceway Pool Marker (test)', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, '', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5502902)
AND @mirage_ready = 1;
INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5502903, 11686, 0, 0, 0, 0, 'Mirage Raceway Checkpoint (real)', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 'EventAI', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5502903)
AND @mirage_ready = 1;
INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5502904, 11686, 0, 0, 0, 0, 'Mirage Raceway Checkpoint (test)', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 'EventAI', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5502904)
AND @mirage_ready = 1;
INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5502905, 11686, 0, 0, 0, 0, 'Mirage Raceway Speed Bonus', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 'EventAI', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5502905)
AND @mirage_ready = 1;
INSERT INTO `creature_template` (`entry`, `display_id1`, `display_id2`, `display_id3`, `display_id4`, `mount_display_id`, `name`, `subname`, `gossip_menu_id`, `level_min`, `level_max`, `health_min`, `health_max`, `mana_min`, `mana_max`, `armor`, `faction`, `npc_flags`, `speed_walk`, `speed_run`, `scale`, `detection_range`, `call_for_help_range`, `leash_range`, `rank`, `xp_multiplier`, `dmg_min`, `dmg_max`, `dmg_school`, `attack_power`, `dmg_multiplier`, `base_attack_time`, `ranged_attack_time`, `unit_class`, `unit_flags`, `dynamic_flags`, `beast_family`, `trainer_type`, `trainer_spell`, `trainer_class`, `trainer_race`, `ranged_dmg_min`, `ranged_dmg_max`, `ranged_attack_power`, `type`, `type_flags`, `loot_id`, `pickpocket_loot_id`, `skinning_loot_id`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `spell_id1`, `spell_id2`, `spell_id3`, `spell_id4`, `spell_list_id`, `pet_spell_list_id`, `spawn_spell_id`, `auras`, `gold_min`, `gold_max`, `ai_name`, `movement_type`, `inhabit_type`, `civilian`, `racial_leader`, `regeneration`, `equipment_id`, `trainer_id`, `vendor_id`, `mechanic_immune_mask`, `school_immune_mask`, `immunity_flags`, `flags_extra`, `phase_quest_id`, `script_name`)
SELECT 5503301, 11686, 0, 0, 0, 0, 'Mirage Raceway Pool Spawner', '', 0, 60, 60, 4532, 4532, 0, 0, 3791, 114, 0, 1, 1.14286, 0, 20, 5, 0, 1, 1, 1615.9, 1654.4, 0, 272, 1, 2000, 2000, 1, 33555200, 0, 0, 0, 0, 0, 0, 0, 1.1, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, '', 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 194, 0, '' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5503301)
AND @mirage_ready = 1;
UPDATE `creature_template` SET `gossip_menu_id` = 5502901, `ai_name` = 'EventAI'
WHERE `entry` = 4507 AND `display_id1` = 2591 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Daisy' AND `subname` = 'Race Starter Girl' AND `gossip_menu_id` = 0 AND `level_min` = 15 AND `level_max` = 15 AND `health_min` = 361 AND `health_max` = 361 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 35 AND `npc_flags` = 3 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 18.7) < 0.01 AND ABS(`dmg_max` - 24.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 74 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 768 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 27.0072) < 0.01 AND ABS(`ranged_dmg_max` - 37.1349) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 4507 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'npc_daisy'
AND 6 = (SELECT COUNT(*) FROM `creature_ai_events` WHERE `id` BETWEEN 5502901 AND 5502999)
AND 5 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE `entry` BETWEEN 5502901 AND 5502999) `n`)
AND @mirage_ready = 1;
UPDATE `creature_template` SET `gossip_menu_id` = 5502902, `ai_name` = 'EventAI'
WHERE `entry` = 50533 AND `display_id1` = 15173 AND `display_id2` = 15173 AND `display_id3` = 15173 AND `display_id4` = 15173 AND `mount_display_id` = 0 AND `name` = 'Dolores' AND `subname` = 'Race Starter Girl' AND `gossip_menu_id` = 0 AND `level_min` = 15 AND `level_max` = 15 AND `health_min` = 708 AND `health_max` = 708 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 35 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 18.7) < 0.01 AND ABS(`dmg_max` - 24.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 74 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 768 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 27.0072) < 0.01 AND ABS(`ranged_dmg_max` - 37.1349) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 4507 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'npc_dolores'
AND 6 = (SELECT COUNT(*) FROM `creature_ai_events` WHERE `id` BETWEEN 5502901 AND 5502999)
AND 5 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE `entry` BETWEEN 5502901 AND 5502999) `n`)
AND @mirage_ready = 1;
UPDATE `creature_template` SET `ai_name` = 'EventAI'
WHERE `entry` = 50513 AND `display_id1` = 3886 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Sheep' AND `subname` = 'Definitely Non-Explosive' AND `gossip_menu_id` = 0 AND `level_min` = 30 AND `level_max` = 30 AND `health_min` = 1766 AND `health_max` = 1766 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 1200 AND `faction` = 35 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.08) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 1) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 46.2) < 0.01 AND ABS(`dmg_max` - 58.3) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 122 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 2 AND `dynamic_flags` = 0 AND `beast_family` = 9 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 49.6584) < 0.01 AND ABS(`ranged_dmg_max` - 68.2803) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 9 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 10 AND `phase_quest_id` = 0 AND `script_name` = 'npc_race_sheep'
AND 6 = (SELECT COUNT(*) FROM `creature_ai_events` WHERE `id` BETWEEN 5502901 AND 5502999)
AND 5 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE `entry` BETWEEN 5502901 AND 5502999) `n`)
AND @mirage_ready = 1;

INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502902 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 1 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 5502905 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the manager yells the winner' AS `comments` UNION ALL
SELECT 5502902, 0, 1, 7, 50316, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the winner gets Race Against Time' UNION ALL
SELECT 5502902, 0, 2, 114, 2, 1999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the winner mark, credited at the end'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502902)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502904 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 1 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 5502903 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the race has ended' AS `comments` UNION ALL
SELECT 5502904, 0, 1, 68, 5502906, 5, 0, 0, 0, 0, 0, 0, @mirage_racer1, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every racer of the race is cleaned up' UNION ALL
SELECT 5502904, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no race runs' UNION ALL
SELECT 5502904, 0, 3, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the manager is no longer an active object' UNION ALL
SELECT 5502904, 0, 4, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no racer left'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502904)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502906 AS `id`, 0 AS `delay`, 0 AS `priority`, 7 AS `command`, 50313 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_credit_gnome1 AS `condition_id`, 'Mirage Raceway - the winner in the gnome car gets the gnome quest' AS `comments` UNION ALL
SELECT 5502906, 0, 1, 7, 50311, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_credit_goblin1, 'Mirage Raceway - the winner in the goblin car gets the goblin quest' UNION ALL
SELECT 5502906, 0, 2, 14, 50061, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502906, 0, 3, 14, 50062, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502906, 0, 4, 14, 20548, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502906, 0, 5, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the racer is no longer booked'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502906)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502909 AS `id`, 0 AS `delay`, 0 AS `priority`, 39 AS `command`, 5502911 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 100 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_start1 AS `condition_id`, 'Mirage Raceway - the queue still full after the drops: the race starts' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502909)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502911 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 0 AS `datalong`, 1 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the race runs' AS `comments` UNION ALL
SELECT 5502911, 0, 1, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the manager is an active object' UNION ALL
SELECT 5502911, 0, 2, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the start parity' UNION ALL
SELECT 5502911, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no racer left' UNION ALL
SELECT 5502911, 0, 4, 68, 5502913, 5, 0, 0, 0, 0, 0, 0, @mirage_q1, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every booked player of the map is started' UNION ALL
SELECT 5502911, 0, 5, 10, 5503301, 1000, 0, 0, 0, 0, 0, 0, 262160, 5503302, -1, 3, 0, 0, 0, 0, 0, 'Mirage Raceway - the pool spawner summons the checkpoint triggers and the pool markers' UNION ALL
SELECT 5502911, 0, 101, 39, 5502915, 0, 0, 0, 5502901, 66536, 42, 16, 85, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 1 by its chance' UNION ALL
SELECT 5502911, 0, 102, 39, 5502915, 0, 0, 0, 5502901, 132072, 42, 16, 34, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 2 by its chance' UNION ALL
SELECT 5502911, 0, 103, 39, 5502915, 0, 0, 0, 5502901, 197608, 42, 16, 86, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 3 by its chance' UNION ALL
SELECT 5502911, 0, 104, 39, 5502915, 0, 0, 0, 5502901, 263144, 42, 16, 50, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 4 by its chance' UNION ALL
SELECT 5502911, 0, 105, 39, 5502915, 0, 0, 0, 5502901, 328680, 42, 16, 71, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 5 by its chance' UNION ALL
SELECT 5502911, 0, 106, 39, 5502915, 0, 0, 0, 5502901, 394216, 42, 16, 13, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 6 by its chance' UNION ALL
SELECT 5502911, 0, 107, 39, 5502915, 0, 0, 0, 5502901, 459752, 42, 16, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 7 by its chance' UNION ALL
SELECT 5502911, 0, 108, 39, 5502915, 0, 0, 0, 5502901, 525288, 42, 16, 65, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 8 by its chance' UNION ALL
SELECT 5502911, 0, 109, 39, 5502915, 0, 0, 0, 5502901, 590824, 42, 16, 67, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 9 by its chance' UNION ALL
SELECT 5502911, 0, 110, 39, 5502915, 0, 0, 0, 5502901, 656360, 42, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 10 by its chance' UNION ALL
SELECT 5502911, 0, 111, 39, 5502915, 0, 0, 0, 5502901, 721896, 42, 16, 77, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 11 by its chance' UNION ALL
SELECT 5502911, 0, 112, 39, 5502915, 0, 0, 0, 5502901, 787432, 42, 16, 76, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 12 by its chance' UNION ALL
SELECT 5502911, 0, 113, 39, 5502915, 0, 0, 0, 5502901, 852968, 42, 16, 50, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 13 by its chance' UNION ALL
SELECT 5502911, 0, 114, 39, 5502915, 0, 0, 0, 5502901, 918504, 42, 16, 10, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 14 by its chance' UNION ALL
SELECT 5502911, 0, 115, 39, 5502915, 0, 0, 0, 5502901, 984040, 42, 16, 72, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 15 by its chance' UNION ALL
SELECT 5502911, 0, 116, 39, 5502915, 0, 0, 0, 5502901, 1049576, 42, 16, 49, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 16 by its chance' UNION ALL
SELECT 5502911, 0, 117, 39, 5502915, 0, 0, 0, 5502901, 1115112, 42, 16, 18, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 17 by its chance' UNION ALL
SELECT 5502911, 0, 118, 39, 5502915, 0, 0, 0, 5502901, 1180648, 42, 16, 26, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 18 by its chance' UNION ALL
SELECT 5502911, 0, 119, 39, 5502915, 0, 0, 0, 5502901, 1246184, 42, 16, 64, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 19 by its chance' UNION ALL
SELECT 5502911, 0, 120, 39, 5502915, 0, 0, 0, 5502901, 1311720, 42, 16, 54, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 20 by its chance' UNION ALL
SELECT 5502911, 0, 121, 39, 5502915, 0, 0, 0, 5502901, 1377256, 42, 16, 66, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 21 by its chance' UNION ALL
SELECT 5502911, 0, 122, 39, 5502915, 0, 0, 0, 5502901, 1442792, 42, 16, 69, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 22 by its chance' UNION ALL
SELECT 5502911, 0, 123, 39, 5502915, 0, 0, 0, 5502901, 1508328, 42, 16, 46, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 23 by its chance' UNION ALL
SELECT 5502911, 0, 124, 39, 5502915, 0, 0, 0, 5502901, 1573864, 42, 16, 14, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 24 by its chance' UNION ALL
SELECT 5502911, 0, 125, 39, 5502915, 0, 0, 0, 5502901, 1639400, 42, 16, 12, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 25 by its chance' UNION ALL
SELECT 5502911, 0, 126, 39, 5502915, 0, 0, 0, 5502901, 1704936, 42, 16, 96, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 26 by its chance' UNION ALL
SELECT 5502911, 0, 127, 39, 5502915, 0, 0, 0, 5502901, 1770472, 42, 16, 74, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 27 by its chance' UNION ALL
SELECT 5502911, 0, 128, 39, 5502915, 0, 0, 0, 5502901, 1836008, 42, 16, 72, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 28 by its chance' UNION ALL
SELECT 5502911, 0, 129, 39, 5502915, 0, 0, 0, 5502901, 1901544, 42, 16, 37, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 29 by its chance' UNION ALL
SELECT 5502911, 0, 130, 39, 5502915, 0, 0, 0, 5502901, 1967080, 42, 16, 49, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 30 by its chance' UNION ALL
SELECT 5502911, 0, 131, 39, 5502915, 0, 0, 0, 5502901, 2032616, 42, 16, 34, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 31 by its chance' UNION ALL
SELECT 5502911, 0, 132, 39, 5502915, 0, 0, 0, 5502901, 2098152, 42, 16, 15, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 32 by its chance' UNION ALL
SELECT 5502911, 0, 133, 39, 5502915, 0, 0, 0, 5502901, 2163688, 42, 16, 51, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 33 by its chance' UNION ALL
SELECT 5502911, 0, 134, 39, 5502915, 0, 0, 0, 5502901, 2229224, 42, 16, 19, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 34 by its chance' UNION ALL
SELECT 5502911, 0, 135, 39, 5502915, 0, 0, 0, 5502901, 2294760, 42, 16, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 35 by its chance' UNION ALL
SELECT 5502911, 0, 136, 39, 5502915, 0, 0, 0, 5502901, 2360296, 42, 16, 48, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 36 by its chance' UNION ALL
SELECT 5502911, 0, 137, 39, 5502915, 0, 0, 0, 5502901, 2425832, 42, 16, 69, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 37 by its chance' UNION ALL
SELECT 5502911, 0, 138, 39, 5502915, 0, 0, 0, 5502901, 2491368, 42, 16, 13, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 38 by its chance' UNION ALL
SELECT 5502911, 0, 139, 39, 5502915, 0, 0, 0, 5502901, 2556904, 42, 16, 28, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 39 by its chance' UNION ALL
SELECT 5502911, 0, 140, 39, 5502915, 0, 0, 0, 5502901, 2622440, 42, 16, 89, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 40 by its chance' UNION ALL
SELECT 5502911, 0, 141, 39, 5502915, 0, 0, 0, 5502901, 2687976, 42, 16, 81, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 41 by its chance' UNION ALL
SELECT 5502911, 0, 142, 39, 5502915, 0, 0, 0, 5502901, 2753512, 42, 16, 39, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 42 by its chance' UNION ALL
SELECT 5502911, 0, 143, 39, 5502915, 0, 0, 0, 5502901, 2819048, 42, 16, 33, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 43 by its chance' UNION ALL
SELECT 5502911, 0, 144, 39, 5502915, 0, 0, 0, 5502901, 2884584, 42, 16, 39, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 44 by its chance' UNION ALL
SELECT 5502911, 0, 145, 39, 5502915, 0, 0, 0, 5502901, 2950120, 42, 16, 84, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 45 by its chance' UNION ALL
SELECT 5502911, 0, 146, 39, 5502915, 0, 0, 0, 5502901, 3015656, 42, 16, 21, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 46 by its chance' UNION ALL
SELECT 5502911, 0, 147, 39, 5502915, 0, 0, 0, 5502901, 3081192, 42, 16, 27, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 47 by its chance' UNION ALL
SELECT 5502911, 0, 148, 39, 5502915, 0, 0, 0, 5502901, 3146728, 42, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 48 by its chance' UNION ALL
SELECT 5502911, 0, 149, 39, 5502915, 0, 0, 0, 5502901, 3212264, 42, 16, 29, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 49 by its chance' UNION ALL
SELECT 5502911, 0, 150, 39, 5502915, 0, 0, 0, 5502901, 3277800, 42, 16, 46, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 50 by its chance' UNION ALL
SELECT 5502911, 0, 151, 39, 5502915, 0, 0, 0, 5502901, 3343336, 42, 16, 42, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 51 by its chance' UNION ALL
SELECT 5502911, 0, 152, 39, 5502915, 0, 0, 0, 5502901, 3408872, 42, 16, 62, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 52 by its chance' UNION ALL
SELECT 5502911, 0, 153, 39, 5502915, 0, 0, 0, 5502901, 3474408, 42, 16, 84, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 53 by its chance' UNION ALL
SELECT 5502911, 0, 154, 39, 5502915, 0, 0, 0, 5502901, 3539944, 42, 16, 43, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 54 by its chance' UNION ALL
SELECT 5502911, 0, 155, 39, 5502915, 0, 0, 0, 5502901, 3605480, 42, 16, 43, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 55 by its chance' UNION ALL
SELECT 5502911, 0, 156, 39, 5502915, 0, 0, 0, 5502901, 3671016, 42, 16, 76, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 56 by its chance' UNION ALL
SELECT 5502911, 0, 157, 39, 5502915, 0, 0, 0, 5502901, 3736552, 42, 16, 61, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 57 by its chance' UNION ALL
SELECT 5502911, 0, 158, 39, 5502915, 0, 0, 0, 5502901, 3802088, 42, 16, 69, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 58 by its chance' UNION ALL
SELECT 5502911, 0, 159, 39, 5502915, 0, 0, 0, 5502901, 3867624, 42, 16, 60, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 59 by its chance' UNION ALL
SELECT 5502911, 0, 160, 39, 5502915, 0, 0, 0, 5502901, 3933160, 42, 16, 82, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 60 by its chance' UNION ALL
SELECT 5502911, 0, 161, 39, 5502915, 0, 0, 0, 5502901, 3998696, 42, 16, 41, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 61 by its chance' UNION ALL
SELECT 5502911, 0, 162, 39, 5502915, 0, 0, 0, 5502901, 4064232, 42, 16, 37, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 62 by its chance' UNION ALL
SELECT 5502911, 0, 163, 39, 5502915, 0, 0, 0, 5502901, 4129768, 42, 16, 53, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 63 by its chance' UNION ALL
SELECT 5502911, 0, 164, 39, 5502916, 0, 0, 0, 5502901, 4195304, 42, 16, 71, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 64 by its chance' UNION ALL
SELECT 5502911, 0, 165, 39, 5502916, 0, 0, 0, 5502901, 4260840, 42, 16, 39, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 65 by its chance' UNION ALL
SELECT 5502911, 0, 166, 39, 5502916, 0, 0, 0, 5502901, 4326376, 42, 16, 62, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 66 by its chance' UNION ALL
SELECT 5502911, 0, 167, 39, 5502916, 0, 0, 0, 5502901, 4391912, 42, 16, 93, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 67 by its chance' UNION ALL
SELECT 5502911, 0, 168, 39, 5502916, 0, 0, 0, 5502901, 4457448, 42, 16, 90, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 68 by its chance' UNION ALL
SELECT 5502911, 0, 169, 39, 5502916, 0, 0, 0, 5502901, 4522984, 42, 16, 71, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 69 by its chance' UNION ALL
SELECT 5502911, 0, 170, 39, 5502916, 0, 0, 0, 5502901, 4588520, 42, 16, 76, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 70 by its chance' UNION ALL
SELECT 5502911, 0, 171, 39, 5502916, 0, 0, 0, 5502901, 4654056, 42, 16, 67, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 71 by its chance' UNION ALL
SELECT 5502911, 0, 172, 39, 5502916, 0, 0, 0, 5502901, 4719592, 42, 16, 94, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 72 by its chance' UNION ALL
SELECT 5502911, 0, 173, 39, 5502916, 0, 0, 0, 5502901, 4785128, 42, 16, 82, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 73 by its chance' UNION ALL
SELECT 5502911, 0, 174, 39, 5502916, 0, 0, 0, 5502901, 4850664, 42, 16, 27, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 74 by its chance' UNION ALL
SELECT 5502911, 0, 175, 39, 5502916, 0, 0, 0, 5502901, 4916200, 42, 16, 58, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 75 by its chance' UNION ALL
SELECT 5502911, 0, 176, 39, 5502916, 0, 0, 0, 5502901, 4981736, 42, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 76 by its chance' UNION ALL
SELECT 5502911, 0, 177, 39, 5502916, 0, 0, 0, 5502901, 5047272, 42, 16, 98, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 77 by its chance' UNION ALL
SELECT 5502911, 0, 178, 39, 5502916, 0, 0, 0, 5502901, 5112808, 42, 16, 57, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 78 by its chance' UNION ALL
SELECT 5502911, 0, 179, 39, 5502919, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the countdown'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502911)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5503302 AS `id`, 0 AS `delay`, 0 AS `priority`, 10 AS `command`, 5502903 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 5502917 AS `dataint2`, 0 AS `dataint3`, 8 AS `dataint4`, -6349.51 AS `x`, -3901.63 AS `y`, -62.3682 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - checkpoint 1' AS `comments` UNION ALL
SELECT 5503302, 0, 1, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6423.49, -3959.21, -62.8255, 0, 0, 'Mirage Raceway - checkpoint 2' UNION ALL
SELECT 5503302, 0, 2, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6431.67, -4072.98, -63.5004, 0, 0, 'Mirage Raceway - checkpoint 3' UNION ALL
SELECT 5503302, 0, 3, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6399.11, -4167.99, -63.0013, 0, 0, 'Mirage Raceway - checkpoint 4' UNION ALL
SELECT 5503302, 0, 4, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6304.85, -4215.72, -61.3152, 0, 0, 'Mirage Raceway - checkpoint 5' UNION ALL
SELECT 5503302, 0, 5, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6202.22, -4193.91, -61.6354, 0, 0, 'Mirage Raceway - checkpoint 6' UNION ALL
SELECT 5503302, 0, 6, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6065.1, -4190.8, -62.4438, 0, 0, 'Mirage Raceway - checkpoint 7' UNION ALL
SELECT 5503302, 0, 7, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5896.48, -4199.06, -62.8799, 0, 0, 'Mirage Raceway - checkpoint 8' UNION ALL
SELECT 5503302, 0, 8, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5754.72, -4184.97, -61.4735, 0, 0, 'Mirage Raceway - checkpoint 9' UNION ALL
SELECT 5503302, 0, 9, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5656.34, -4105.89, -61.4934, 0, 0, 'Mirage Raceway - checkpoint 10' UNION ALL
SELECT 5503302, 0, 10, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5649.65, -3994.44, -61.156, 0, 0, 'Mirage Raceway - checkpoint 11' UNION ALL
SELECT 5503302, 0, 11, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5663.82, -3871.84, -62.0788, 0, 0, 'Mirage Raceway - checkpoint 12' UNION ALL
SELECT 5503302, 0, 12, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5735.98, -3791.8, -60.9051, 0, 0, 'Mirage Raceway - checkpoint 13' UNION ALL
SELECT 5503302, 0, 13, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5848.82, -3783.54, -60.7899, 0, 0, 'Mirage Raceway - checkpoint 14' UNION ALL
SELECT 5503302, 0, 14, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5956.71, -3834.48, -60.7552, 0, 0, 'Mirage Raceway - checkpoint 15' UNION ALL
SELECT 5503302, 0, 15, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6076.11, -3887.01, -60.1409, 0, 0, 'Mirage Raceway - checkpoint 16' UNION ALL
SELECT 5503302, 0, 16, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6143.04, -3901.29, -59.8818, 0, 0, 'Mirage Raceway - checkpoint 17' UNION ALL
SELECT 5503302, 0, 17, 10, 5502903, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6192.59, -3901.66, -60.1642, 0, 0, 'Mirage Raceway - checkpoint 18' UNION ALL
SELECT 5503302, 0, 18, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6261.06, -4203.29, -61.6622, 0, 0, 'Mirage Raceway - pool marker 1' UNION ALL
SELECT 5503302, 0, 19, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6214.69, -4197.56, -61.5945, 0, 0, 'Mirage Raceway - pool marker 2' UNION ALL
SELECT 5503302, 0, 20, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6287.51, -4219.52, -61.4578, 0, 0, 'Mirage Raceway - pool marker 3' UNION ALL
SELECT 5503302, 0, 21, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6321.51, -4211.65, -62.1696, 0, 0, 'Mirage Raceway - pool marker 4' UNION ALL
SELECT 5503302, 0, 22, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6353.83, -4204.9, -61.7181, 0, 0, 'Mirage Raceway - pool marker 5' UNION ALL
SELECT 5503302, 0, 23, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6377.89, -4195.65, -61.2303, 0, 0, 'Mirage Raceway - pool marker 6' UNION ALL
SELECT 5503302, 0, 24, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6370.63, -4188.11, -61.8002, 0, 0, 'Mirage Raceway - pool marker 7' UNION ALL
SELECT 5503302, 0, 25, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6390.03, -4178.49, -62.5875, 0, 0, 'Mirage Raceway - pool marker 8' UNION ALL
SELECT 5503302, 0, 26, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6416.89, -4134.83, -63.9271, 0, 0, 'Mirage Raceway - pool marker 9' UNION ALL
SELECT 5503302, 0, 27, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6427.3, -4096.03, -63.7856, 0, 0, 'Mirage Raceway - pool marker 10' UNION ALL
SELECT 5503302, 0, 28, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6433.31, -4031.17, -63.1054, 0, 0, 'Mirage Raceway - pool marker 11' UNION ALL
SELECT 5503302, 0, 29, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6431.05, -4003.72, -62.8452, 0, 0, 'Mirage Raceway - pool marker 12' UNION ALL
SELECT 5503302, 0, 30, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6424.3, -3959.57, -62.8266, 0, 0, 'Mirage Raceway - pool marker 13' UNION ALL
SELECT 5503302, 0, 31, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6408.31, -3930.51, -62.311, 0, 0, 'Mirage Raceway - pool marker 14' UNION ALL
SELECT 5503302, 0, 32, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6379.64, -3908.14, -61.8397, 0, 0, 'Mirage Raceway - pool marker 15' UNION ALL
SELECT 5503302, 0, 33, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6349.96, -3903.26, -62.356, 0, 0, 'Mirage Raceway - pool marker 16' UNION ALL
SELECT 5503302, 0, 34, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6311.13, -3899.58, -62.9651, 0, 0, 'Mirage Raceway - pool marker 17' UNION ALL
SELECT 5503302, 0, 35, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6280.21, -3901.05, -62.3262, 0, 0, 'Mirage Raceway - pool marker 18' UNION ALL
SELECT 5503302, 0, 36, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6251.76, -3901.2, -61.2454, 0, 0, 'Mirage Raceway - pool marker 19' UNION ALL
SELECT 5503302, 0, 37, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6232.54, -3902.18, -60.5786, 0, 0, 'Mirage Raceway - pool marker 20' UNION ALL
SELECT 5503302, 0, 38, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6159, -3903.95, -59.856, 0, 0, 'Mirage Raceway - pool marker 21' UNION ALL
SELECT 5503302, 0, 39, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6168.7, -3899.25, -59.9417, 0, 0, 'Mirage Raceway - pool marker 22' UNION ALL
SELECT 5503302, 0, 40, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6168.31, -3906.6, -59.9298, 0, 0, 'Mirage Raceway - pool marker 23' UNION ALL
SELECT 5503302, 0, 41, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6141.92, -3896.65, -59.8812, 0, 0, 'Mirage Raceway - pool marker 24' UNION ALL
SELECT 5503302, 0, 42, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6096.11, -3887.88, -60.061, 0, 0, 'Mirage Raceway - pool marker 25' UNION ALL
SELECT 5503302, 0, 43, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6074.25, -3888.96, -60.0756, 0, 0, 'Mirage Raceway - pool marker 26' UNION ALL
SELECT 5503302, 0, 44, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6008.51, -3857.35, -60.5044, 0, 0, 'Mirage Raceway - pool marker 27' UNION ALL
SELECT 5503302, 0, 45, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5970.14, -3840.32, -60.7226, 0, 0, 'Mirage Raceway - pool marker 28' UNION ALL
SELECT 5503302, 0, 46, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5932.73, -3821.27, -60.3359, 0, 0, 'Mirage Raceway - pool marker 29' UNION ALL
SELECT 5503302, 0, 47, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5908.78, -3814.33, -59.7494, 0, 0, 'Mirage Raceway - pool marker 30' UNION ALL
SELECT 5503302, 0, 48, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5885.44, -3793.31, -60.0887, 0, 0, 'Mirage Raceway - pool marker 31' UNION ALL
SELECT 5503302, 0, 49, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5842.47, -3782.85, -61.0047, 0, 0, 'Mirage Raceway - pool marker 32' UNION ALL
SELECT 5503302, 0, 50, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5784.94, -3779.09, -61.501, 0, 0, 'Mirage Raceway - pool marker 33' UNION ALL
SELECT 5503302, 0, 51, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5737.71, -3794.85, -60.4773, 0, 0, 'Mirage Raceway - pool marker 34' UNION ALL
SELECT 5503302, 0, 52, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5698.81, -3813.19, -61.5379, 0, 0, 'Mirage Raceway - pool marker 35' UNION ALL
SELECT 5503302, 0, 53, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5666.96, -3872.2, -62.0234, 0, 0, 'Mirage Raceway - pool marker 36' UNION ALL
SELECT 5503302, 0, 54, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5650.89, -3897.62, -61.7227, 0, 0, 'Mirage Raceway - pool marker 37' UNION ALL
SELECT 5503302, 0, 55, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5659.54, -3920.85, -61.4246, 0, 0, 'Mirage Raceway - pool marker 38' UNION ALL
SELECT 5503302, 0, 56, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5647.12, -3962.56, -61.1855, 0, 0, 'Mirage Raceway - pool marker 39' UNION ALL
SELECT 5503302, 0, 57, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5652.83, -3978.41, -61.1718, 0, 0, 'Mirage Raceway - pool marker 40' UNION ALL
SELECT 5503302, 0, 58, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5644.27, -4003.11, -61.1481, 0, 0, 'Mirage Raceway - pool marker 41' UNION ALL
SELECT 5503302, 0, 59, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5655.68, -4009.87, -60.9243, 0, 0, 'Mirage Raceway - pool marker 42' UNION ALL
SELECT 5503302, 0, 60, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5640.59, -4058.41, -61.1986, 0, 0, 'Mirage Raceway - pool marker 43' UNION ALL
SELECT 5503302, 0, 61, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5650.44, -4083.08, -61.3705, 0, 0, 'Mirage Raceway - pool marker 44' UNION ALL
SELECT 5503302, 0, 62, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5653.29, -4108.54, -61.4863, 0, 0, 'Mirage Raceway - pool marker 45' UNION ALL
SELECT 5503302, 0, 63, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5675.98, -4143.84, -61.5861, 0, 0, 'Mirage Raceway - pool marker 46' UNION ALL
SELECT 5503302, 0, 64, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5700.35, -4158.4, -60.38, 0, 0, 'Mirage Raceway - pool marker 47' UNION ALL
SELECT 5503302, 0, 65, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5716.27, -4178.49, -60.9616, 0, 0, 'Mirage Raceway - pool marker 48' UNION ALL
SELECT 5503302, 0, 66, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5767.6, -4184.46, -61.5557, 0, 0, 'Mirage Raceway - pool marker 49' UNION ALL
SELECT 5503302, 0, 67, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5797.67, -4196.96, -61.2527, 0, 0, 'Mirage Raceway - pool marker 50' UNION ALL
SELECT 5503302, 0, 68, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5817.36, -4189.44, -61.6969, 0, 0, 'Mirage Raceway - pool marker 51' UNION ALL
SELECT 5503302, 0, 69, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5860.39, -4203.96, -62.6341, 0, 0, 'Mirage Raceway - pool marker 52' UNION ALL
SELECT 5503302, 0, 70, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5883.4, -4192.37, -62.8028, 0, 0, 'Mirage Raceway - pool marker 53' UNION ALL
SELECT 5503302, 0, 71, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5912.22, -4201.35, -62.8427, 0, 0, 'Mirage Raceway - pool marker 54' UNION ALL
SELECT 5503302, 0, 72, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5947.57, -4205.34, -62.4424, 0, 0, 'Mirage Raceway - pool marker 55' UNION ALL
SELECT 5503302, 0, 73, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5968.67, -4194.83, -62.2133, 0, 0, 'Mirage Raceway - pool marker 56' UNION ALL
SELECT 5503302, 0, 74, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5999.46, -4202.01, -62.3811, 0, 0, 'Mirage Raceway - pool marker 57' UNION ALL
SELECT 5503302, 0, 75, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6046.75, -4189.5, -62.6701, 0, 0, 'Mirage Raceway - pool marker 58' UNION ALL
SELECT 5503302, 0, 76, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6068.59, -4194.98, -62.3636, 0, 0, 'Mirage Raceway - pool marker 59' UNION ALL
SELECT 5503302, 0, 77, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6095.29, -4181.1, -62.0564, 0, 0, 'Mirage Raceway - pool marker 60' UNION ALL
SELECT 5503302, 0, 78, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6117.26, -4190.24, -62.5743, 0, 0, 'Mirage Raceway - pool marker 61' UNION ALL
SELECT 5503302, 0, 79, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6183.04, -4184.78, -61.6778, 0, 0, 'Mirage Raceway - pool marker 62' UNION ALL
SELECT 5503302, 0, 80, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6156.79, -4183.43, -61.8667, 0, 0, 'Mirage Raceway - pool marker 63' UNION ALL
SELECT 5503302, 0, 81, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6138.99, -3902.99, -59.8894, 0, 0, 'Mirage Raceway - pool marker 64' UNION ALL
SELECT 5503302, 0, 82, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6033.26, -3867.92, -60.3826, 0, 0, 'Mirage Raceway - pool marker 65' UNION ALL
SELECT 5503302, 0, 83, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5986.01, -3846.16, -60.641, 0, 0, 'Mirage Raceway - pool marker 66' UNION ALL
SELECT 5503302, 0, 84, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5800.41, -3782.72, -61.4215, 0, 0, 'Mirage Raceway - pool marker 67' UNION ALL
SELECT 5503302, 0, 85, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5716.76, -3800.1, -60.7028, 0, 0, 'Mirage Raceway - pool marker 68' UNION ALL
SELECT 5503302, 0, 86, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5647.85, -4058.74, -61.1982, 0, 0, 'Mirage Raceway - pool marker 69' UNION ALL
SELECT 5503302, 0, 87, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5651.06, -3945.75, -61.2005, 0, 0, 'Mirage Raceway - pool marker 70' UNION ALL
SELECT 5503302, 0, 88, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5712.37, -4170.39, -60.8076, 0, 0, 'Mirage Raceway - pool marker 71' UNION ALL
SELECT 5503302, 0, 89, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5819, -4196.16, -61.7695, 0, 0, 'Mirage Raceway - pool marker 72' UNION ALL
SELECT 5503302, 0, 90, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5980.63, -4199.89, -62.2826, 0, 0, 'Mirage Raceway - pool marker 73' UNION ALL
SELECT 5503302, 0, 91, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6181.22, -4191.54, -61.6828, 0, 0, 'Mirage Raceway - pool marker 74' UNION ALL
SELECT 5503302, 0, 92, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6295.57, -4214.81, -61.376, 0, 0, 'Mirage Raceway - pool marker 75' UNION ALL
SELECT 5503302, 0, 93, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6433.23, -4051.22, -63.2977, 0, 0, 'Mirage Raceway - pool marker 76' UNION ALL
SELECT 5503302, 0, 94, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6415.71, -3941.8, -62.6632, 0, 0, 'Mirage Raceway - pool marker 77' UNION ALL
SELECT 5503302, 0, 95, 10, 5502901, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6292.88, -3899.84, -62.8398, 0, 0, 'Mirage Raceway - pool marker 78' UNION ALL
SELECT 5503302, 0, 96, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the pool spawner goes once its summons are out, before the rolls'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5503302)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502913 AS `id`, 0 AS `delay`, 0 AS `priority`, 5 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the racer stops casting' AS `comments` UNION ALL
SELECT 5502913, 0, 1, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - and fighting' UNION ALL
SELECT 5502913, 0, 2, 14, 78, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no mount' UNION ALL
SELECT 5502913, 0, 3, 14, 56, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no transform' UNION ALL
SELECT 5502913, 0, 4, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6206.02, -3899.59, -60.3667, 3.141593, @mirage_d1eq0, 'Mirage Raceway - an odd racer to the start 2 yd left' UNION ALL
SELECT 5502913, 0, 5, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6206.02, -3903.59, -60.3667, 3.141593, @mirage_d1eq1, 'Mirage Raceway - an even racer to the start 2 yd right' UNION ALL
SELECT 5502913, 0, 6, 114, 1, 1, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the parity counts' UNION ALL
SELECT 5502913, 0, 7, 114, 1, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_d1ge2_sw, 'Mirage Raceway - the parity wraps' UNION ALL
SELECT 5502913, 0, 8, 15, 50062, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_tk50311, 'Mirage Raceway - the goblin car while the goblin quest is in the log' UNION ALL
SELECT 5502913, 0, 9, 15, 50061, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_ntk50311, 'Mirage Raceway - else the gnome car' UNION ALL
SELECT 5502913, 0, 10, 74, 20548, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - rooted for the countdown' UNION ALL
SELECT 5502913, 0, 11, 0, 11, 0, 0, 0, 0, 0, 0, 4, 5502906, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - THREE' UNION ALL
SELECT 5502913, 0, 12, 16, 30215, 9, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the race music' UNION ALL
SELECT 5502913, 0, 13, 114, 2, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the racer races'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502913)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502919 AS `id`, 1000 AS `delay`, 0 AS `priority`, 68 AS `command`, 5502921 AS `datalong`, 5 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 512 AS `data_flags`, @mirage_racer1 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_d0ge1 AS `condition_id`, 'Mirage Raceway - the countdown to the racers while the race runs' AS `comments` UNION ALL
SELECT 5502919, 2000, 1, 68, 5502922, 5, 0, 0, 0, 0, 0, 512, @mirage_racer1, 0, 0, 0, 0, 0, 0, 0, @mirage_d0ge1, 'Mirage Raceway - the countdown to the racers while the race runs' UNION ALL
SELECT 5502919, 3000, 2, 68, 5502923, 5, 0, 0, 0, 0, 0, 512, @mirage_racer1, 0, 0, 0, 0, 0, 0, 0, @mirage_d0ge1, 'Mirage Raceway - the countdown to the racers while the race runs'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502919)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502924 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 4294967295 AS `datalong2`, 1 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_markable1_sw AS `condition_id`, 'Mirage Raceway - a listed racer within 15 yd: one mark back (the next pass gives it again)' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502924)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502903 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 1 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 5502905 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the manager yells the winner' AS `comments` UNION ALL
SELECT 5502903, 0, 1, 7, 50316, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the winner gets Race Against Time' UNION ALL
SELECT 5502903, 0, 2, 114, 2, 2999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the winner mark, credited at the end'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502903)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502905 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 1 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 5502903 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the race has ended' AS `comments` UNION ALL
SELECT 5502905, 0, 1, 68, 5502907, 5, 0, 0, 0, 0, 0, 0, @mirage_ge2000, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every racer of the race is cleaned up' UNION ALL
SELECT 5502905, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no race runs' UNION ALL
SELECT 5502905, 0, 3, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the manager is no longer an active object' UNION ALL
SELECT 5502905, 0, 4, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no racer left'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502905)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502907 AS `id`, 0 AS `delay`, 0 AS `priority`, 7 AS `command`, 50312 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_credit_gnome2 AS `condition_id`, 'Mirage Raceway - the winner in the gnome car gets the gnome quest' AS `comments` UNION ALL
SELECT 5502907, 0, 1, 7, 50310, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_credit_goblin2, 'Mirage Raceway - the winner in the goblin car gets the goblin quest' UNION ALL
SELECT 5502907, 0, 2, 14, 50061, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502907, 0, 3, 14, 50062, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502907, 0, 4, 14, 20548, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the car and the root removed' UNION ALL
SELECT 5502907, 0, 5, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the racer is no longer booked'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502907)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502910 AS `id`, 0 AS `delay`, 0 AS `priority`, 39 AS `command`, 5502912 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 100 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_start2 AS `condition_id`, 'Mirage Raceway - the queue still full after the drops: the race starts' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502910)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502912 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 0 AS `datalong`, 1 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the race runs' AS `comments` UNION ALL
SELECT 5502912, 0, 1, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the manager is an active object' UNION ALL
SELECT 5502912, 0, 2, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the start parity' UNION ALL
SELECT 5502912, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no racer left' UNION ALL
SELECT 5502912, 0, 4, 68, 5502914, 5, 0, 0, 0, 0, 0, 0, @mirage_q2, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - every booked player of the map is started' UNION ALL
SELECT 5502912, 0, 5, 10, 5503301, 1000, 0, 0, 0, 0, 0, 0, 262160, 5503303, -1, 3, 0, 0, 0, 0, 0, 'Mirage Raceway - the pool spawner summons the checkpoint triggers and the pool markers' UNION ALL
SELECT 5502912, 0, 40, 39, 5502915, 0, 0, 0, 5502902, 66536, 42, 16, 55, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 1 by its chance' UNION ALL
SELECT 5502912, 0, 41, 39, 5502915, 0, 0, 0, 5502902, 132072, 42, 16, 17, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 2 by its chance' UNION ALL
SELECT 5502912, 0, 42, 39, 5502915, 0, 0, 0, 5502902, 197608, 42, 16, 89, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 3 by its chance' UNION ALL
SELECT 5502912, 0, 43, 39, 5502915, 0, 0, 0, 5502902, 263144, 42, 16, 26, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 4 by its chance' UNION ALL
SELECT 5502912, 0, 44, 39, 5502915, 0, 0, 0, 5502902, 328680, 42, 16, 30, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 5 by its chance' UNION ALL
SELECT 5502912, 0, 45, 39, 5502915, 0, 0, 0, 5502902, 394216, 42, 16, 65, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 6 by its chance' UNION ALL
SELECT 5502912, 0, 46, 39, 5502915, 0, 0, 0, 5502902, 459752, 42, 16, 44, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 7 by its chance' UNION ALL
SELECT 5502912, 0, 47, 39, 5502915, 0, 0, 0, 5502902, 525288, 42, 16, 15, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 8 by its chance' UNION ALL
SELECT 5502912, 0, 48, 39, 5502915, 0, 0, 0, 5502902, 590824, 42, 16, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 9 by its chance' UNION ALL
SELECT 5502912, 0, 49, 39, 5502915, 0, 0, 0, 5502902, 656360, 42, 16, 59, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 10 by its chance' UNION ALL
SELECT 5502912, 0, 50, 39, 5502915, 0, 0, 0, 5502902, 721896, 42, 16, 37, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 11 by its chance' UNION ALL
SELECT 5502912, 0, 51, 39, 5502915, 0, 0, 0, 5502902, 787432, 42, 16, 86, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 12 by its chance' UNION ALL
SELECT 5502912, 0, 52, 39, 5502915, 0, 0, 0, 5502902, 852968, 42, 16, 40, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 13 by its chance' UNION ALL
SELECT 5502912, 0, 53, 39, 5502915, 0, 0, 0, 5502902, 918504, 42, 16, 22, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 14 by its chance' UNION ALL
SELECT 5502912, 0, 54, 39, 5502915, 0, 0, 0, 5502902, 984040, 42, 16, 70, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 15 by its chance' UNION ALL
SELECT 5502912, 0, 55, 39, 5502915, 0, 0, 0, 5502902, 1049576, 42, 16, 95, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 16 by its chance' UNION ALL
SELECT 5502912, 0, 56, 39, 5502915, 0, 0, 0, 5502902, 1115112, 42, 16, 73, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 17 by its chance' UNION ALL
SELECT 5502912, 0, 57, 39, 5502915, 0, 0, 0, 5502902, 1180648, 42, 16, 70, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 18 by its chance' UNION ALL
SELECT 5502912, 0, 58, 39, 5502915, 0, 0, 0, 5502902, 1246184, 42, 16, 30, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 19 by its chance' UNION ALL
SELECT 5502912, 0, 59, 39, 5502915, 0, 0, 0, 5502902, 1311720, 42, 16, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 20 by its chance' UNION ALL
SELECT 5502912, 0, 60, 39, 5502915, 0, 0, 0, 5502902, 1377256, 42, 16, 12, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 21 by its chance' UNION ALL
SELECT 5502912, 0, 61, 39, 5502916, 0, 0, 0, 5502902, 1442792, 42, 16, 70, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 22 by its chance' UNION ALL
SELECT 5502912, 0, 62, 39, 5502916, 0, 0, 0, 5502902, 1508328, 42, 16, 81, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 23 by its chance' UNION ALL
SELECT 5502912, 0, 63, 39, 5502916, 0, 0, 0, 5502902, 1573864, 42, 16, 96, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 24 by its chance' UNION ALL
SELECT 5502912, 0, 64, 39, 5502916, 0, 0, 0, 5502902, 1639400, 42, 16, 46, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 25 by its chance' UNION ALL
SELECT 5502912, 0, 65, 39, 5502916, 0, 0, 0, 5502902, 1704936, 42, 16, 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 26 by its chance' UNION ALL
SELECT 5502912, 0, 66, 39, 5502916, 0, 0, 0, 5502902, 1770472, 42, 16, 45, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - pool row 27 by its chance' UNION ALL
SELECT 5502912, 0, 67, 39, 5502920, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the countdown'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502912)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5503303 AS `id`, 0 AS `delay`, 0 AS `priority`, 10 AS `command`, 5502904 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 5502917 AS `dataint2`, 0 AS `dataint3`, 8 AS `dataint4`, -6210.75 AS `x`, -4013.92 AS `y`, -58.749 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - checkpoint 1' AS `comments` UNION ALL
SELECT 5503303, 0, 1, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6159.15, -4014.44, -58.749, 0, 0, 'Mirage Raceway - checkpoint 2' UNION ALL
SELECT 5503303, 0, 2, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6086.55, -4014.02, -58.749, 0, 0, 'Mirage Raceway - checkpoint 3' UNION ALL
SELECT 5503303, 0, 3, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -6022.28, -4015.71, -58.749, 0, 0, 'Mirage Raceway - checkpoint 4' UNION ALL
SELECT 5503303, 0, 4, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5949.27, -4018.5, -58.749, 0, 0, 'Mirage Raceway - checkpoint 5' UNION ALL
SELECT 5503303, 0, 5, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5895.45, -4018.76, -58.749, 0, 0, 'Mirage Raceway - checkpoint 6' UNION ALL
SELECT 5503303, 0, 6, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5833.77, -4017.99, -58.749, 0, 0, 'Mirage Raceway - checkpoint 7' UNION ALL
SELECT 5503303, 0, 7, 10, 5502904, 0, 0, 0, 0, 0, 0, 0, 0, 5502917, 0, 8, -5786.09, -4017.94, -58.7796, 0, 0, 'Mirage Raceway - checkpoint 8' UNION ALL
SELECT 5503303, 0, 8, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5996.18, -4022.64, -58.7498, 0, 0, 'Mirage Raceway - pool marker 1' UNION ALL
SELECT 5503303, 0, 9, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5928.57, -4024.24, -58.7489, 0, 0, 'Mirage Raceway - pool marker 2' UNION ALL
SELECT 5503303, 0, 10, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5835.02, -4012.23, -58.7908, 0, 0, 'Mirage Raceway - pool marker 3' UNION ALL
SELECT 5503303, 0, 11, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5843.17, -4021.73, -58.7488, 0, 0, 'Mirage Raceway - pool marker 4' UNION ALL
SELECT 5503303, 0, 12, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5812.23, -4015.08, -58.765, 0, 0, 'Mirage Raceway - pool marker 5' UNION ALL
SELECT 5503303, 0, 13, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5870.1, -4012.66, -58.7349, 0, 0, 'Mirage Raceway - pool marker 6' UNION ALL
SELECT 5503303, 0, 14, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5897.34, -4021.61, -58.7502, 0, 0, 'Mirage Raceway - pool marker 7' UNION ALL
SELECT 5503303, 0, 15, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5931.2, -4012.18, -58.7502, 0, 0, 'Mirage Raceway - pool marker 8' UNION ALL
SELECT 5503303, 0, 16, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5953.79, -4022.85, -58.7502, 0, 0, 'Mirage Raceway - pool marker 9' UNION ALL
SELECT 5503303, 0, 17, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5975.88, -4018.01, -58.7502, 0, 0, 'Mirage Raceway - pool marker 10' UNION ALL
SELECT 5503303, 0, 18, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5962.04, -4013.1, -58.7498, 0, 0, 'Mirage Raceway - pool marker 11' UNION ALL
SELECT 5503303, 0, 19, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6005.2, -4009.06, -58.7502, 0, 0, 'Mirage Raceway - pool marker 12' UNION ALL
SELECT 5503303, 0, 20, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6031.85, -4017.23, -58.7502, 0, 0, 'Mirage Raceway - pool marker 13' UNION ALL
SELECT 5503303, 0, 21, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6200.13, -4016.25, -58.7488, 0, 0, 'Mirage Raceway - pool marker 14' UNION ALL
SELECT 5503303, 0, 22, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6180.25, -4007.61, -58.7488, 0, 0, 'Mirage Raceway - pool marker 15' UNION ALL
SELECT 5503303, 0, 23, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6162.44, -4019.99, -58.7488, 0, 0, 'Mirage Raceway - pool marker 16' UNION ALL
SELECT 5503303, 0, 24, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6146.87, -4013.68, -58.7502, 0, 0, 'Mirage Raceway - pool marker 17' UNION ALL
SELECT 5503303, 0, 25, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6132.15, -4008.54, -58.7502, 0, 0, 'Mirage Raceway - pool marker 18' UNION ALL
SELECT 5503303, 0, 26, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6116.02, -4017.87, -58.7502, 0, 0, 'Mirage Raceway - pool marker 19' UNION ALL
SELECT 5503303, 0, 27, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6092.21, -4019.04, -58.7502, 0, 0, 'Mirage Raceway - pool marker 20' UNION ALL
SELECT 5503303, 0, 28, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6065.18, -4009.92, -58.7502, 0, 0, 'Mirage Raceway - pool marker 21' UNION ALL
SELECT 5503303, 0, 29, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6177.14, -4014.28, -58.7497, 0, 0, 'Mirage Raceway - pool marker 22' UNION ALL
SELECT 5503303, 0, 30, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -6069.95, -4014.93, -58.7497, 0, 0, 'Mirage Raceway - pool marker 23' UNION ALL
SELECT 5503303, 0, 31, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5998.69, -4016.71, -58.7497, 0, 0, 'Mirage Raceway - pool marker 24' UNION ALL
SELECT 5503303, 0, 32, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5940.98, -4018.31, -58.7497, 0, 0, 'Mirage Raceway - pool marker 25' UNION ALL
SELECT 5503303, 0, 33, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5903.8, -4018.31, -58.7497, 0, 0, 'Mirage Raceway - pool marker 26' UNION ALL
SELECT 5503303, 0, 34, 10, 5502902, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, -5832.07, -4018.69, -58.7497, 0, 0, 'Mirage Raceway - pool marker 27' UNION ALL
SELECT 5503303, 0, 35, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the pool spawner goes once its summons are out, before the rolls'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5503303)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502914 AS `id`, 0 AS `delay`, 0 AS `priority`, 5 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the racer stops casting' AS `comments` UNION ALL
SELECT 5502914, 0, 1, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - and fighting' UNION ALL
SELECT 5502914, 0, 2, 14, 78, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no mount' UNION ALL
SELECT 5502914, 0, 3, 14, 56, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - no transform' UNION ALL
SELECT 5502914, 0, 4, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6252.26, -4009.71, -58.749, 6.283185, @mirage_d1eq0, 'Mirage Raceway - an odd racer to the start 2 yd left' UNION ALL
SELECT 5502914, 0, 5, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6252.26, -4013.71, -58.749, 6.283185, @mirage_d1eq1, 'Mirage Raceway - an even racer to the start 2 yd right' UNION ALL
SELECT 5502914, 0, 6, 114, 1, 1, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the parity counts' UNION ALL
SELECT 5502914, 0, 7, 114, 1, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_d1ge2_sw, 'Mirage Raceway - the parity wraps' UNION ALL
SELECT 5502914, 0, 8, 15, 50062, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_tk50310, 'Mirage Raceway - the goblin car while the goblin quest is in the log' UNION ALL
SELECT 5502914, 0, 9, 15, 50061, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_ntk50310, 'Mirage Raceway - else the gnome car' UNION ALL
SELECT 5502914, 0, 10, 74, 20548, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - rooted for the countdown' UNION ALL
SELECT 5502914, 0, 11, 0, 11, 0, 0, 0, 0, 0, 0, 4, 5502906, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - THREE' UNION ALL
SELECT 5502914, 0, 12, 16, 30215, 9, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the race music' UNION ALL
SELECT 5502914, 0, 13, 114, 2, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the racer races'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502914)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502920 AS `id`, 1000 AS `delay`, 0 AS `priority`, 68 AS `command`, 5502921 AS `datalong`, 5 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 512 AS `data_flags`, @mirage_ge2000 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_d0ge1 AS `condition_id`, 'Mirage Raceway - the countdown to the racers while the race runs' AS `comments` UNION ALL
SELECT 5502920, 2000, 1, 68, 5502922, 5, 0, 0, 0, 0, 0, 512, @mirage_ge2000, 0, 0, 0, 0, 0, 0, 0, @mirage_d0ge1, 'Mirage Raceway - the countdown to the racers while the race runs' UNION ALL
SELECT 5502920, 3000, 2, 68, 5502923, 5, 0, 0, 0, 0, 0, 512, @mirage_ge2000, 0, 0, 0, 0, 0, 0, 0, @mirage_d0ge1, 'Mirage Raceway - the countdown to the racers while the race runs'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502920)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502925 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 4294967295 AS `datalong2`, 1 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_markable2_sw AS `condition_id`, 'Mirage Raceway - a listed racer within 15 yd: one mark back (the next pass gives it again)' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502925)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502901 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 1 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 5502904 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_alive AS `condition_id`, 'Mirage Raceway - the manager yells the cancel at a living racer' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502901)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502908 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - dead, flying or far: out of the queue' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502908)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502915 AS `id`, 0 AS `delay`, 0 AS `priority`, 10 AS `command`, 50513 AS `datalong`, 300000 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 65538 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 10 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - a sheep at the marker, as the manager summons it' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502915)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502916 AS `id`, 0 AS `delay`, 0 AS `priority`, 10 AS `command`, 5502905 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 6 AS `data_flags`, 65536 AS `dataint`, 5502918 AS `dataint2`, 0 AS `dataint3`, 8 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - a speed bonus trigger at the marker' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502916)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502917 AS `id`, 0 AS `delay`, 0 AS `priority`, 76 AS `command`, 1000039 AS `datalong`, 25000 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the checkpoint crystal on its trigger' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502917)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502918 AS `id`, 0 AS `delay`, 0 AS `priority`, 76 AS `command`, 1000051 AS `datalong`, 25000 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the speed bonus on its trigger' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502918)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502921 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 11 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 5502907 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - TWO' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502921)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502922 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 11 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 5502908 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - ONE' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502922)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502923 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 11 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 5502909 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - THE RACE HAS BEGUN' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502923)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502926 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 1 AS `datalong2`, 1 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - a racer within 15 yd: one mark' AS `comments` UNION ALL
SELECT 5502926, 0, 1, 188, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the checkpoint lists him'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502926)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502927 AS `id`, 0 AS `delay`, 0 AS `priority`, 15 AS `command`, 6600 AS `datalong`, 2 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 4 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - Salt Flats Race Speed on a racer within 5 yd' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502927)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502928 AS `id`, 0 AS `delay`, 0 AS `priority`, 74 AS `command`, 6601 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - Salt Flats Race Slow on the racer' AS `comments` UNION ALL
SELECT 5502928, 0, 1, 15, 5162, 2, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the sheep explodes' UNION ALL
SELECT 5502928, 0, 2, 18, 1000, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the sheep goes in 1 s'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502928)
AND @mirage_ready = 1;
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502929 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 1 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 2574946 AS `target_param1`, 0 AS `target_param2`, 9 AS `target_type`, 18 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, @mirage_racer1 AS `condition_id`, 'Mirage Raceway - a racer of race 1 left the map: the manager ends the race' AS `comments` UNION ALL
SELECT 5502929, 0, 1, 114, 2, 1, 0, 0, 2555593, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, @mirage_ge2000, 'Mirage Raceway - a racer of race 2 left the map: the manager ends the race' UNION ALL
SELECT 5502929, 0, 2, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - the player leaving the map is no longer booked'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 5502929)
AND @mirage_ready = 1;

INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502901, 90250, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502901 AND `text_id` = 90250)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502901, 90255, 0, @mirage_page_goblin FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502901 AND `text_id` = 90255)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502901, 90256, 0, @mirage_join_gnome FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502901 AND `text_id` = 90256)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502901, 90257, 0, @mirage_page_full FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502901 AND `text_id` = 90257)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502902, 90251, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502902 AND `text_id` = 90251)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 5502902, 90257, 0, @mirage_page_running FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5502902 AND `text_id` = 90257)
AND @mirage_ready = 1;

INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5502901, 0, 0, 'I\'ll join the Goblin\'s Team.', 0, 1, 1, -1, 0, 5502901, 0, 0, NULL, 0, @mirage_join_goblin FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5502901 AND `id` = 0)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5502901, 1, 0, 'I\'ll join the Gnome\'s Team.', 0, 1, 1, -1, 0, 5502901, 0, 0, NULL, 0, @mirage_join_gnome FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5502901 AND `id` = 1)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5502901, 2, 0, 'I want to leave the race queue.', 0, 1, 1, -1, 0, 5502902, 0, 0, NULL, 0, @mirage_leave FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5502901 AND `id` = 2)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5502902, 0, 0, 'I want to test drive the Goblin team\'s racecar.', 0, 1, 1, -1, 0, 5502903, 0, 0, NULL, 0, @mirage_test_goblin FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5502902 AND `id` = 0)
AND @mirage_ready = 1;
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5502902, 1, 0, 'I want to test drive the Gnomish team\'s racecar..', 0, 1, 1, -1, 0, 5502903, 0, 0, NULL, 0, @mirage_test_gnome FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `menu_id` = 5502902 AND `id` = 1)
AND @mirage_ready = 1;

INSERT INTO `gossip_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502901 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 4 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 5502901 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the join whisper' AS `comments` UNION ALL
SELECT 5502901, 0, 1, 114, 2, 1, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - booked for the real race'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `id` = 5502901)
AND @mirage_ready = 1;
INSERT INTO `gossip_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502902 AS `id`, 0 AS `delay`, 0 AS `priority`, 114 AS `command`, 2 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 2 AS `data_flags`, 0 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - out of the real race queue' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `id` = 5502902)
AND @mirage_ready = 1;
INSERT INTO `gossip_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 5502903 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 4 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 5502902 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Mirage Raceway - the test race whisper' AS `comments` UNION ALL
SELECT 5502903, 0, 1, 114, 2, 2, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mirage Raceway - booked for the test race'
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `id` = 5502903)
AND @mirage_ready = 1;

INSERT INTO `map_player_script` (`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
SELECT 1, 1, 5502929, @mirage_ours, 0, 0, 'Mirage Raceway: a booked player or racer leaves map 1' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `map_id` = 1 AND `event` = 1 AND `script_id` = 5502929)
AND @mirage_ready = 1;

INSERT INTO `quest_relation_condition` (`giver_type`, `giver_entry`, `quest`, `condition_id`)
SELECT 0, 4507, 50316, @mirage_rew_any FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_relation_condition` WHERE `giver_type` = 0 AND `giver_entry` = 4507 AND `quest` = 50316)
AND @mirage_ready = 1;

INSERT INTO `quest_start_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT * FROM (
SELECT 50316 AS `id`, 0 AS `delay`, 0 AS `priority`, 0 AS `command`, 0 AS `datalong`, 0 AS `datalong2`, 0 AS `datalong3`, 0 AS `datalong4`, 0 AS `target_param1`, 0 AS `target_param2`, 0 AS `target_type`, 0 AS `data_flags`, 66113 AS `dataint`, 0 AS `dataint2`, 0 AS `dataint3`, 0 AS `dataint4`, 0 AS `x`, 0 AS `y`, 0 AS `z`, 0 AS `o`, 0 AS `condition_id`, 'Daisy - Go ahead and queue for a race!' AS `comments`
) `v`
WHERE NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `id` = 50316)
AND @mirage_ready = 1;

UPDATE `quest_template` SET `StartScript` = 50316
WHERE `entry` = 50316 AND `Method` = 2 AND `ZoneOrSort` = 2240 AND `MinLevel` = 28 AND `MaxLevel` = 0 AND `QuestLevel` = 60 AND `Type` = 0 AND `RequiredClasses` = 0 AND `RequiredRaces` = 0 AND `RequiredSkill` = 0 AND `RequiredSkillValue` = 0 AND `RequiredCondition` = 0 AND `RepObjectiveFaction` = 0 AND `RepObjectiveValue` = 0 AND `RequiredMinRepFaction` = 0 AND `RequiredMinRepValue` = 0 AND `RequiredMaxRepFaction` = 0 AND `RequiredMaxRepValue` = 0 AND `SuggestedPlayers` = 0 AND `LimitTime` = 110 AND `QuestFlags` = 1 AND `SpecialFlags` = 3 AND `PrevQuestId` = 0 AND `NextQuestId` = 0 AND `ExclusiveGroup` = 0 AND `NextQuestInChain` = 0 AND `SrcItemId` = 0 AND `SrcItemCount` = 0 AND `SrcSpell` = 0 AND `Title` = 'Race Against Time!' AND `Details` = 'Hahahah! Did you see their faces?! Simply outstanding job, my friend!$B$BNow now, no need to be shy, you did explicitly well and I\'m sure you\'ll be able to do even better with race against time!$B$BPretty simple task. You hop in, press the accelerator and fly away to beat the best lap!$B$BGiven you don\'t hit any sheep, lost your track or stopped whatsoever you\'ll be able to win!$B$BPrize? Of course, there are some prizes, of course. Worry not.' AND `Objectives` = 'Finish the Race with best time and come back to Daisy at Shimmering Flats to collect your reward.' AND `OfferRewardText` = 'Pretty simple task. You hop in, press the accelerator and fly away to beat the best lap!' AND `RequestItemsText` = 'Well done, my friend! Be sure to come back when you\'re ready to repeat!' AND `EndText` = 'Complete the race' AND `ObjectiveText1` = '' AND `ObjectiveText2` = '' AND `ObjectiveText3` = '' AND `ObjectiveText4` = '' AND `ReqItemId1` = 0 AND `ReqItemId2` = 0 AND `ReqItemId3` = 0 AND `ReqItemId4` = 0 AND `ReqItemCount1` = 0 AND `ReqItemCount2` = 0 AND `ReqItemCount3` = 0 AND `ReqItemCount4` = 0 AND `ReqSourceId1` = 0 AND `ReqSourceId2` = 0 AND `ReqSourceId3` = 0 AND `ReqSourceId4` = 0 AND `ReqSourceCount1` = 0 AND `ReqSourceCount2` = 0 AND `ReqSourceCount3` = 0 AND `ReqSourceCount4` = 0 AND `ReqCreatureOrGOId1` = 0 AND `ReqCreatureOrGOId2` = 0 AND `ReqCreatureOrGOId3` = 0 AND `ReqCreatureOrGOId4` = 0 AND `ReqCreatureOrGOCount1` = 0 AND `ReqCreatureOrGOCount2` = 0 AND `ReqCreatureOrGOCount3` = 0 AND `ReqCreatureOrGOCount4` = 0 AND `ReqSpellCast1` = 0 AND `ReqSpellCast2` = 0 AND `ReqSpellCast3` = 0 AND `ReqSpellCast4` = 0 AND `RewChoiceItemId1` = 0 AND `RewChoiceItemId2` = 0 AND `RewChoiceItemId3` = 0 AND `RewChoiceItemId4` = 0 AND `RewChoiceItemId5` = 0 AND `RewChoiceItemId6` = 0 AND `RewChoiceItemCount1` = 0 AND `RewChoiceItemCount2` = 0 AND `RewChoiceItemCount3` = 0 AND `RewChoiceItemCount4` = 0 AND `RewChoiceItemCount5` = 0 AND `RewChoiceItemCount6` = 0 AND `RewItemId1` = 51009 AND `RewItemId2` = 0 AND `RewItemId3` = 0 AND `RewItemId4` = 0 AND `RewItemCount1` = 1 AND `RewItemCount2` = 0 AND `RewItemCount3` = 0 AND `RewItemCount4` = 0 AND `RewRepFaction1` = 0 AND `RewRepFaction2` = 0 AND `RewRepFaction3` = 0 AND `RewRepFaction4` = 0 AND `RewRepFaction5` = 0 AND `RewRepValue1` = 0 AND `RewRepValue2` = 0 AND `RewRepValue3` = 0 AND `RewRepValue4` = 0 AND `RewRepValue5` = 0 AND `RewXP` = 0 AND `RewOrReqMoney` = 0 AND `RewMoneyMaxLevel` = 0 AND `RewSpell` = 0 AND `RewSpellCast` = 0 AND `RewMailTemplateId` = 0 AND `RewMailDelaySecs` = 0 AND `RewMailMoney` = 0 AND `PointMapId` = 0 AND ABS(`PointX` - 0) < 0.01 AND ABS(`PointY` - 0) < 0.01 AND `PointOpt` = 0 AND `DetailsEmote1` = 0 AND `DetailsEmote2` = 0 AND `DetailsEmote3` = 0 AND `DetailsEmote4` = 0 AND `DetailsEmoteDelay1` = 0 AND `DetailsEmoteDelay2` = 0 AND `DetailsEmoteDelay3` = 0 AND `DetailsEmoteDelay4` = 0 AND `IncompleteEmote` = 0 AND `CompleteEmote` = 0 AND `OfferRewardEmote1` = 0 AND `OfferRewardEmote2` = 0 AND `OfferRewardEmote3` = 0 AND `OfferRewardEmote4` = 0 AND `OfferRewardEmoteDelay1` = 0 AND `OfferRewardEmoteDelay2` = 0 AND `OfferRewardEmoteDelay3` = 0 AND `OfferRewardEmoteDelay4` = 0 AND `StartScript` = 0 AND `CompleteScript` = 0
AND 1 = (SELECT COUNT(*) FROM `quest_start_scripts` WHERE `id` = 50316)
AND @mirage_ready = 1;
UPDATE `creature_template` SET `script_name` = '' WHERE `entry` = 50529 AND `script_name` = 'npc_car_controller';
UPDATE `creature_template` SET `script_name` = '' WHERE `entry` = 50531 AND `script_name` = 'npc_car_controller';
UPDATE `creature_template` SET `script_name` = '' WHERE `entry` = 50537 AND `script_name` = 'npc_landing_site';
