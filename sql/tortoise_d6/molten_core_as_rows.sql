-- Molten Core (map 409), its bosses but four, Garr and Golemagg's adds, the trash: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/molten_core.py from d6_world; molten_core_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-molten-core is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-molten-core`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Second pass: Incindis and his eggs (Quaking Stomp's one target now its spell_template column), the runes.
-- Fire Nova follows the stomp by 1 s, once (the C++ retried it until it took). A rune cannot be doused before
-- its boss is dead (gameobject_requirement: the douse fails and the Aqual Quintessence is kept -- the C++ took
-- it and did nothing); its circle is despawned for a week (the C++ deleted it for the instance's life).
-- Lucifron's Shadow Shock keeps its timer after a failed cast (the C++ lost it for the fight, D10). A firesworn made
-- to explode is picked whatever it is doing (the C++ skipped a banished one, D14); a core rager is healed every second
-- while under half health (D16); a core hound rises if any other hound lives within 100 yd (the C++: one in combat),
-- and lies dead at 1 hp (the C++: at a lethal blow, D17); the ancient core hound bites every 2 s in melee for its
-- blows (the C++: at its own swing timer, D20). The Firewalker's, Firelord's and Lava Surger's own EventAI rules,
-- dead under the C++ and different from it, are taken away.
-- Third pass: Majordomo Executus. His adds no longer hit harder as they fall (the C++ raised their base weapon
-- damage, which no row command sets, and nothing in the core recalculated it). Their mechanic immunities are
-- spells: polymorph's 29183 and stun's 5579, which is root and snare too; four left, every player's confusing
-- spell is taken off by its id. His yell at a kill is for players only (EventAI's), his summoning's steps a
-- second apart where the C++'s ticks were a little over one, and the last option's text is Blizzard's
-- (broadcast 7675), not the C++'s "and and".
-- Not the C++: Sulfuron's Inspire goes on himself first, retried until it takes, and on a friend lacking it
-- 1 s later (generic 1209810, the friend's cast unchecked); the C++ cast at the friend first and at himself in
-- the same update, which was refused, so it retried a new friend every update until none lacked it, as the
-- rows did (B65, the owner’s call of 2026-10-06).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11502;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11661;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11662;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11663;
UPDATE `creature_template` SET `spell_list_id` = 0 WHERE `entry` = 11666;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11668;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11671;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11672;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11673;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11982;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11988;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 1201800 WHERE `entry` = 12018;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12056;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12057;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12098;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12099;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12101;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12118;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12119;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12259;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12264;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 12265;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 52145;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 52146;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 52147;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 57642;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 57643;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 65020;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 65021;

-- Conditions an earlier version of this migration wrote: gone first, so their unique keys are free.
DELETE FROM `conditions` WHERE `condition_entry` IN (409001, 409010, 409011);
DELETE FROM `conditions` WHERE `condition_entry` IN (409316, 409317, 409318, 409319, 409322, 409330, 409332, 409343, 409350, 409351, 409353, 409354, 409362, 409400, 409402, 409403, 409404, 409405, 409406, 409408, 409409, 409413, 409414, 409415, 409416, 409417, 409420, 409421, 409429, 409430, 409432, 409434, 10409331, 10409333, 10409412, 10409431);
-- The range's leftovers of an older apply: what nothing names goes.
DELETE FROM `conditions` WHERE (`condition_entry` BETWEEN 409000 AND 409999 OR `condition_entry` BETWEEN 10409000 AND 10409999) AND `condition_entry` NOT IN (33003, 33004, 229251, 229561, 230000, 230040, 230050, 329004, 329152, 409020, 409320, 409321, 409407, 469000, 509001, 531070, 531080, 531082, 531108, 531312, 531440, 532000, 532003, 9028001, 9028002, 9028003, 9028004, 9028005) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = `conditions`.`condition_entry`) AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = `conditions`.`condition_entry`) OR (`command` IN (61, 63, 69) AND `conditions`.`condition_entry` IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = `conditions`.`condition_entry`) OR (`command` IN (68, 151) AND `dataint` = `conditions`.`condition_entry`)) AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND `conditions`.`condition_entry` IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = `conditions`.`condition_entry`));
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(409402, 38, 45, 1, 1, 0, 0),
(409403, 1, 23492, 0, 0, 0, 3),
(409404, -1, 409402, 409403, 0, 0, 0),
(409351, 41, 10, 1, 0, 0, 3),
(409350, 41, 50, 1, 0, 0, 3),
(409362, -1, 229251, 409350, 329152, 0, 0),
(409400, 76, 18, 100, 12265, 145, 0),
(409414, 38, 7, 1, 1, 0, 0),
(409415, -1, 409407, 409407, 0, 0, 1),
(409405, 76, 1, 100, 11671, 160, 0),
(409406, 76, 1, 100, 11671, 160, 1),
(409408, -1, 409407, 409405, 0, 0, 0),
(409409, -1, 409407, 409406, 0, 0, 0),
(10409412, -1, 509001, 329152, 0, 0, 0),
(409413, 75, 1, 0, 0, 0, 0),
(409316, 34, 16, 3, 0, 0, 0),
(409317, 34, 17, 3, 0, 0, 0),
(409318, 34, 18, 3, 0, 0, 0),
(409319, 34, 19, 3, 0, 0, 0),
(409322, 34, 22, 3, 0, 0, 0),
(409330, -1, 409316, 409317, 409318, 409319, 0),
(409332, 34, 23, 3, 0, 0, 1),
(10409331, -1, 409320, 409321, 409322, 409332, 0),
(10409333, -1, 409330, 10409331, 329004, 230000, 0),
(409343, 66, 75809, -117671, 100, 0, 0),
(409416, 90, 0, 0, 0, 0, 0),
(409417, -1, 85, 409416, 0, 0, 1),
(409420, 75, 2, 3, 0, 0, 0),
(409421, 75, 2, 3, 0, 0, 1),
(409429, 71, 3, 2, 2, 0, 2),
(409430, 76, 1, 150, 12143, 65, 1),
(10409431, -1, 531080, 409430, 0, 0, 0),
(409432, 76, 1, 0, 0, 3, 1),
(409434, -1, 85, 409429, 0, 0, 0),
(409354, 41, 75, 1, 0, 0, 3),
(409353, 41, 25, 1, 0, 0, 3);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(531108, 77, 12, 0, 0, 0, 1),
(229251, 34, 3, 3, 0, 0, 1),
(329152, 71, 0, 0, 0, 0, 2),
(409407, 71, 0, 1, 0, 0, 2),
(509001, 43, 0, 0, 0, 0, 2),
(532000, 34, 0, 3, 0, 0, 0),
(532003, 34, 3, 3, 0, 0, 0),
(230040, 34, 6, 3, 0, 0, 0),
(230050, 34, 7, 3, 0, 0, 0),
(33004, 34, 5, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(230000, 62, 0, 0, 0, 0, 1),
(409320, 34, 20, 3, 0, 0, 0),
(409321, 34, 21, 3, 0, 0, 0),
(329004, 34, 9, 3, 0, 0, 1),
(469000, 34, 8, 3, 0, 0, 1),
(229561, 71, 1, 0, 0, 0, 2),
(531082, 71, 1, 1, 0, 0, 2),
(531080, 71, 2, 0, 0, 0, 2),
(531312, 71, 3, 1, 0, 0, 2),
(531070, 71, 3, 2, 0, 0, 2),
(531440, 41, 5, 1, 0, 0, 3),
(9028001, 31, 46, 262144, 0, 0, 0),
(9028002, 31, 46, 4194304, 0, 0, 0),
(9028003, 31, 46, 8388608, 0, 0, 0),
(9028004, -2, 9028001, 9028002, 9028003, 0, 1),
(9028005, -1, 1000, 9028004, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` BETWEEN 409100 AND 409999;
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(409101, '%s refuses to die while its master is in trouble.', '%s refuses to die while its master is in trouble.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(409102, 'Core Hound reignites from the heat of another Core Hound!', 'Core Hound reignites from the heat of another Core Hound!', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(409103, 'Core Hound collapses and begins to smolder.', 'Core Hound collapses and begins to smolder.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(409301, 'The runes of warding have been destroyed! Hunt down the infidels, my brethren!', 'The runes of warding have been destroyed! Hunt down the infidels, my brethren!', 6, 8039, 0, 0, 0, 0, 0, 0, 0),
(409104, 'Reckless mortals, none may challenge the sons of the living flame!', 'Reckless mortals, none may challenge the sons of the living flame!', 1, 8035, 0, 0, 0, 0, 0, 0, 0),
(409105, 'Ashes to Ashes!', 'Ashes to Ashes!', 1, 8037, 0, 0, 0, 0, 0, 0, 0),
(409106, 'You think you''ve won already? Perhaps you''ll need another lesson in pain!', 'You think you''ve won already? Perhaps you''ll need another lesson in pain!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(409107, 'Impossible! Stay your attack, mortals... I submit! I submit! Brashly, you have come to wrest the secrets of the Living Flame! You will soon regret the recklessness of your quest. I go now to summon the lord whose house this is. Should you seek an audience with him, your paltry lives will surely be forfeit! Nevertheless, seek out his lair, if you dare!', 'Impossible! Stay your attack, mortals... I submit! I submit! Brashly, you have come to wrest the secrets of the Living Flame! You will soon regret the recklessness of your quest. I go now to summon the lord whose house this is. Should you seek an audience with him, your paltry lives will surely be forfeit! Nevertheless, seek out his lair, if you dare!', 1, 8038, 0, 0, 0, 0, 0, 0, 0),
(409108, 'TOO SOON! YOU HAVE AWAKENED ME TOO SOON, EXECUTUS! WHAT IS THE MEANING OF THIS INTRUSION???', 'TOO SOON! YOU HAVE AWAKENED ME TOO SOON, EXECUTUS! WHAT IS THE MEANING OF THIS INTRUSION???', 1, 8043, 0, 0, 0, 0, 0, 0, 0),
(409109, 'FOOL! YOU ALLOWED THESE INSECTS TO RUN RAMPANT THROUGH THE HALLOWED CORE, AND NOW YOU LEAD THEM TO MY VERY LAIR? YOU HAVE FAILED ME, EXECUTUS! JUSTICE SHALL BE MET, INDEED!', 'FOOL! YOU ALLOWED THESE INSECTS TO RUN RAMPANT THROUGH THE HALLOWED CORE, AND NOW YOU LEAD THEM TO MY VERY LAIR? YOU HAVE FAILED ME, EXECUTUS! JUSTICE SHALL BE MET, INDEED!', 1, 8044, 0, 0, 0, 0, 0, 0, 0),
(409110, 'Imprudent whelps! You''ve rushed headlong to your own deaths! See now, the master stirs!', 'Imprudent whelps! You''ve rushed headlong to your own deaths! See now, the master stirs!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(409111, 'Behold Ragnaros, the Firelord! He who was ancient when this world was young! Bow before him, mortals! Bow before your ending!', 'Behold Ragnaros, the Firelord! He who was ancient when this world was young! Bow before him, mortals! Bow before your ending!', 1, 8040, 0, 0, 0, 0, 0, 0, 0),
(409112, 'These mortal infidels, my lord! They have invaded your sanctum and seek to steal your secrets!', 'These mortal infidels, my lord! They have invaded your sanctum and seek to steal your secrets!', 1, 8041, 0, 0, 0, 0, 0, 0, 0),
(409113, 'NOW FOR YOU, INSECTS! BOLDLY, YOU SOUGHT THE POWER OF RAGNAROS. NOW YOU SHALL SEE IT FIRSTHAND!', 'NOW FOR YOU, INSECTS! BOLDLY, YOU SOUGHT THE POWER OF RAGNAROS. NOW YOU SHALL SEE IT FIRSTHAND!', 1, 8045, 0, 0, 0, 0, 0, 0, 0),
(409114, 'DIE INSECT!', 'DIE INSECT!', 1, 8051, 0, 0, 0, 0, 0, 0, 0),
(409115, 'MY PATIENCE IS DWINDLING! COME GNATS TO YOUR DEATH!', 'MY PATIENCE IS DWINDLING! COME GNATS TO YOUR DEATH!', 1, 8048, 0, 0, 0, 0, 0, 0, 0),
(409116, 'TASTE THE FLAMES OF SULFURON!', 'TASTE THE FLAMES OF SULFURON!', 1, 8047, 0, 0, 0, 0, 0, 0, 0),
(409117, 'BY FIRE BE PURGED!', 'BY FIRE BE PURGED!', 1, 8046, 0, 0, 0, 0, 0, 0, 0),
(409118, 'COME FORTH, MY SERVANTS! DEFEND YOUR MASTER!', 'COME FORTH, MY SERVANTS! DEFEND YOUR MASTER!', 1, 8049, 0, 0, 0, 0, 0, 0, 0),
(409119, 'YOU CANNOT DEFEAT THE LIVING FLAME! COME YOU MINIONS OF FIRE! COME FORTH YOU CREATURES OF HATE! YOUR MASTER CALLS!', 'YOU CANNOT DEFEAT THE LIVING FLAME! COME YOU MINIONS OF FIRE! COME FORTH YOU CREATURES OF HATE! YOUR MASTER CALLS!', 1, 8050, 0, 0, 0, 0, 0, 0, 0),
(409120, '%s performs one last service for Ragnaros.', '%s performs one last service for Ragnaros.', 2, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1166602;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1166602;
DELETE FROM `creature_ai_events` WHERE `id` = 1166603;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1166603;
DELETE FROM `creature_ai_events` WHERE `id` = 1166801;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1166801;
DELETE FROM `creature_ai_events` WHERE `id` = 1166802;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1166802;
DELETE FROM `creature_ai_events` WHERE `id` = 1210101;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1210101;
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_events` WHERE `id` IN (1167201, 1167202, 1167323, 1167324);
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_ai_scripts` WHERE `id` IN (1167201, 1167202, 1167323, 1167324);
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `generic_scripts` WHERE `id` BETWEEN 4090000 AND 4099999 OR `id` IN (1209810, 1209910);
DELETE FROM `creature_ai_events` WHERE `id` IN (1150201, 1150202, 1150203, 1150204, 1150205, 1150206, 1150210, 1150211, 1150212, 1150213, 1150214, 1150215, 1150216, 1150217, 1150218, 1150219, 1150291, 1150292, 1150293, 1166180, 1166280, 1166385, 1166485, 1166611, 1166612, 1166613, 1166811, 1166812, 1166813, 1166814, 1167101, 1167102, 1167103, 1167104, 1167105, 1167106, 1167107, 1167180, 1167203, 1167204, 1167205, 1167206, 1167280, 1167301, 1167302, 1167311, 1167312, 1167313, 1167314, 1167315, 1167316, 1167321, 1167322, 1167325, 1167326, 1167380, 1198201, 1198202, 1198203, 1198204, 1198211, 1198212, 1198291, 1198292, 1198293, 1198801, 1198802, 1198803, 1198804, 1198811, 1198812, 1198891, 1198892, 1198893, 1201801, 1201802, 1201803, 1201804, 1201805, 1201806, 1201807, 1201808, 1201809, 1201810, 1201820, 1201821, 1201822, 1201823, 1201824, 1201825, 1201826, 1201827, 1201828, 1201829, 1201830, 1201831, 1201832, 1201833, 1201834, 1201835, 1201842, 1201843, 1201885, 1205601, 1205602, 1205603, 1205604, 1205610, 1205611, 1205691, 1205692, 1205693, 1205701, 1205702, 1205703, 1205780, 1205791, 1205792, 1205793, 1209801, 1209802, 1209803, 1209804, 1209805, 1209891, 1209892, 1209893, 1209901, 1209902, 1209903, 1209904, 1209905, 1209980, 1210111, 1210180, 1211801, 1211802, 1211803, 1211891, 1211892, 1211893, 1211980, 1225901, 1225902, 1225903, 1225904, 1225991, 1225992, 1225993, 1226401, 1226402, 1226403, 1226404, 1226405, 1226491, 1226492, 1226493, 1226510, 1226511, 5214511, 5214512, 5214513, 5214514, 5214515, 5214611, 5214612, 5214613, 5214711, 5214712, 5214713, 5764201, 5764202, 5764203, 5764204, 5764205, 5764206, 5764207, 5764210, 5764220, 5764221, 5764230, 5764240, 5764241, 5764301, 5764302, 6502001, 6502101);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1211891, 12118, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1211891, 0, 0, 'Lucifron - aggro: in progress (7)'),
(1211892, 12118, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1211892, 0, 0, 'Lucifron - evading: not started (7)'),
(1211893, 12118, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1211893, 0, 0, 'Lucifron - dead: done (7)'),
(1211801, 12118, 0, 0, 0, 100, 137, 10000, 10000, 20000, 20000, 1211801, 0, 0, 'Lucifron - Impending Doom'),
(1211802, 12118, 0, 0, 0, 100, 137, 20000, 20000, 15000, 15000, 1211802, 0, 0, 'Lucifron - Lucifron''s Curse'),
(1211803, 12118, 0, 0, 0, 100, 137, 6000, 6000, 6000, 6000, 1211803, 0, 0, 'Lucifron - Shadow Shock at a random attacker'),
(1198291, 11982, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1198291, 0, 0, 'Magmadar - aggro: in progress (5)'),
(1198292, 11982, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1198292, 0, 0, 'Magmadar - evading: not started (5)'),
(1198293, 11982, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1198293, 0, 0, 'Magmadar - dead: done (5)'),
(1198211, 11982, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1198211, 0, 0, 'Magmadar - Magma Spit kept up'),
(1198212, 11982, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1198212, 0, 0, 'Magmadar - Magma Spit kept up'),
(1198201, 11982, 0, 0, 0, 100, 137, 15000, 15000, 15000, 20000, 1198201, 0, 0, 'Magmadar - Frenzy, with its emote'),
(1198202, 11982, 0, 0, 0, 100, 137, 10000, 10000, 30000, 35000, 1198202, 0, 0, 'Magmadar - Panic'),
(1198203, 11982, 0, 0, 0, 100, 137, 12000, 12000, 12000, 15000, 1198203, 0, 0, 'Magmadar - Lava Bomb at a random player'),
(1198204, 11982, 0, 0, 0, 100, 137, 18000, 18000, 12000, 15000, 1198204, 0, 0, 'Magmadar - Lava Bomb at a random player with mana'),
(1225991, 12259, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1225991, 0, 0, 'Gehennas - aggro: in progress (6)'),
(1225992, 12259, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1225992, 0, 0, 'Gehennas - evading: not started (6)'),
(1225993, 12259, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1225993, 0, 0, 'Gehennas - dead: done (6)'),
(1225901, 12259, 0, 0, 0, 100, 137, 6000, 12000, 6000, 12000, 1225901, 0, 0, 'Gehennas - Rain of Fire at a random attacker'),
(1225902, 12259, 0, 0, 0, 100, 137, 5000, 10000, 25000, 30000, 1225902, 0, 0, 'Gehennas - Gehennas'' Curse'),
(1225903, 12259, 0, 0, 0, 100, 137, 3000, 6000, 3000, 6000, 1225903, 0, 0, 'Gehennas - Shadow Bolt at a random attacker'),
(1225904, 12259, 0, 0, 0, 100, 137, 3000, 6000, 3000, 6000, 1225904, 0, 0, 'Gehennas - Shadow Bolt'),
(1226491, 12264, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1226491, 0, 0, 'Shazzrah - aggro: in progress (2)'),
(1226492, 12264, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1226492, 0, 0, 'Shazzrah - evading: not started (2)'),
(1226493, 12264, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1226493, 0, 0, 'Shazzrah - dead: done (2)'),
(1226401, 12264, 0, 0, 0, 100, 137, 2000, 2000, 3000, 5000, 1226401, 0, 0, 'Shazzrah - Arcane Explosion'),
(1226402, 12264, 0, 0, 0, 100, 137, 10000, 10000, 20000, 20000, 1226402, 0, 0, 'Shazzrah - Shazzrah''s Curse'),
(1226403, 12264, 0, 0, 0, 100, 137, 5000, 5000, 7000, 14000, 1226403, 0, 0, 'Shazzrah - Deaden Magic'),
(1226404, 12264, 0, 0, 0, 100, 137, 15000, 15000, 16000, 18000, 1226404, 0, 0, 'Shazzrah - Counterspell'),
(1226405, 12264, 0, 0, 0, 100, 137, 25000, 30000, 25000, 35000, 1226405, 0, 0, 'Shazzrah - Blink to a random player'),
(1209891, 12098, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1209891, 0, 0, 'Sulfuron Harbinger - aggro: in progress (0)'),
(1209892, 12098, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1209892, 0, 0, 'Sulfuron Harbinger - evading: not started (0)'),
(1209893, 12098, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1209893, 0, 0, 'Sulfuron Harbinger - dead: done (0)'),
(1209801, 12098, 0, 0, 0, 100, 137, 15000, 15000, 15000, 20000, 1209801, 0, 0, 'Sulfuron Harbinger - Demoralizing Shout'),
(1209802, 12098, 0, 0, 0, 100, 137, 6000, 6000, 12000, 15000, 1209802, 0, 0, 'Sulfuron Harbinger - Hand of Ragnaros'),
(1209803, 12098, 0, 0, 0, 100, 137, 2000, 2000, 12000, 16000, 1209803, 0, 0, 'Sulfuron Harbinger - Flame Spear at a random attacker'),
(1209804, 12098, 0, 0, 0, 100, 137, 10000, 10000, 15000, 18000, 1209804, 0, 0, 'Sulfuron Harbinger - Dark Strike'),
(1209805, 12098, 0, 0, 0, 100, 137, 13000, 13000, 20000, 26000, 1209805, 0, 0, 'Sulfuron Harbinger - Inspire, himself and a friend lacking it'),
(1205791, 12057, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1205791, 0, 0, 'Garr - aggro: in progress (4)'),
(1205792, 12057, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1205792, 0, 0, 'Garr - evading: not started (4)'),
(1205793, 12057, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1205793, 0, 0, 'Garr - dead: done (4)'),
(1205701, 12057, 0, 0, 0, 100, 137, 15000, 15000, 20000, 20000, 1205701, 0, 0, 'Garr - Antimagic Pulse'),
(1205702, 12057, 0, 0, 0, 100, 137, 10000, 10000, 15000, 15000, 1205702, 0, 0, 'Garr - Magma Shackles'),
(1205703, 12057, 0, 0, 0, 100, 129, 360000, 360000, 20000, 20000, 1205703, 0, 0, 'Garr - after six minutes, every 20 s: a firesworn made to explode'),
(1209901, 12099, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1209901, 0, 0, 'Firesworn - aggro: Thrash, Immolate, the zone into the fight'),
(1209902, 12099, 0, 8, 0, 100, 0, 20482, -1, 0, 0, 1209902, 0, 0, 'Firesworn - made to explode: Massive Eruption (phase 1)'),
(1209903, 12099, 0, 6, 2, 100, 0, 0, 0, 0, 0, 1209903, 0, 0, 'Firesworn - dead: Garr enraged, its eruption'),
(1209904, 12099, 0, 6, 1, 100, 0, 0, 0, 0, 0, 1209904, 0, 0, 'Firesworn - dead after exploding: Garr enraged'),
(1209905, 12099, 0, 0, 0, 100, 137, 10000, 10000, 5000, 5000, 1209905, 0, 0, 'Firesworn - Separation Anxiety, 45 yd or more from Garr'),
(1198891, 11988, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1198891, 0, 0, 'Golemagg the Incinerator - aggro: in progress (3)'),
(1198892, 11988, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1198892, 0, 0, 'Golemagg the Incinerator - evading: not started (3)'),
(1198893, 11988, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1198893, 0, 0, 'Golemagg the Incinerator - dead: done (3)'),
(1198801, 11988, 0, 0, 0, 100, 137, 7000, 7000, 3000, 6000, 1198801, 0, 0, 'Golemagg the Incinerator - Pyroblast at a random attacker'),
(1198802, 11988, 0, 0, 0, 100, 137, 10000, 10000, 2000, 2000, 1198802, 0, 0, 'Golemagg the Incinerator - Golemagg''s Trust'),
(1198803, 11988, 409351, 0, 0, 100, 136, 0, 0, 0, 0, 1198803, 0, 0, 'Golemagg the Incinerator - Enrage under 10 %, Earthquake from then on (phase 1)'),
(1198804, 11988, 0, 0, 1, 100, 137, 3000, 3000, 3000, 3000, 1198804, 0, 0, 'Golemagg the Incinerator - Earthquake, enraged'),
(1198811, 11988, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1198811, 0, 0, 'Golemagg the Incinerator - evading: his ragers back'),
(1198812, 11988, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1198812, 0, 0, 'Golemagg the Incinerator - dead: his ragers with him'),
(1167205, 11672, 229251, 37, 0, 100, 1, 0, 1, 0, 0, 1167205, 0, 0, 'Core Rager - a lethal hit: it stops at 1 hp, then whole again'),
(1167206, 11672, 409362, 37, 0, 100, 1, 100, 0, 0, 0, 1167206, 0, 0, 'Core Rager - a hit under half health: whole again'),
(1167203, 11672, 0, 0, 0, 100, 137, 7000, 7000, 10000, 10000, 1167203, 0, 0, 'Core Rager - Mangle'),
(1167204, 11672, 0, 0, 0, 10, 129, 1000, 1000, 1000, 1000, 1167204, 0, 0, 'Core Rager - Thrash, one time in ten a second'),
(1166611, 11666, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1166611, 0, 0, 'Firewalker - aggro: the zone into the fight'),
(1166612, 11666, 0, 0, 0, 100, 137, 6000, 6000, 12000, 12000, 1166612, 0, 0, 'Firewalker - Fire Blossom'),
(1166613, 11666, 0, 0, 0, 100, 137, 20000, 20000, 20000, 20000, 1166613, 0, 0, 'Firewalker - Incite Flames'),
(1166811, 11668, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1166811, 0, 0, 'Firelord - aggro: Incinerate'),
(1166812, 11668, 0, 0, 0, 100, 137, 7500, 12500, 15000, 20000, 1166812, 0, 0, 'Firelord - Summon Lava Spawn'),
(1166813, 11668, 0, 0, 0, 100, 137, 4000, 6000, 3000, 4000, 1166813, 0, 0, 'Firelord - Soul Burn at a random player'),
(1166814, 11668, 0, 17, 0, 100, 1, 12265, 0, 0, 0, 1166814, 0, 0, 'Firelord - a Lava Spawn summoned: it attacks a random attacker of his'),
(1226510, 12265, 409400, 1, 0, 100, 128, 1000, 1000, 0, 0, 1226510, 0, 0, 'Lava Spawn - 1 s on, past the 18 others within 100 yd: gone'),
(1226511, 12265, 409400, 0, 0, 100, 128, 1000, 1000, 0, 0, 1226511, 0, 0, 'Lava Spawn - 1 s on, past the 18 others within 100 yd: gone'),
(1210111, 12101, 0, 0, 0, 100, 137, 1000, 2000, 5000, 6000, 1210111, 0, 0, 'Lava Surger - Surge at the farthest player, over 7 yd away'),
(1167101, 11671, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1167101, 0, 0, 'Core Hound - created or back: not feigning'),
(1167102, 11671, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1167102, 0, 0, 'Core Hound - aggro: the zone into the fight'),
(1167103, 11671, 409415, 0, 0, 100, 137, 4000, 7000, 4000, 7000, 1167103, 0, 0, 'Core Hound - Serrated Bite'),
(1167104, 11671, 10409412, 37, 0, 100, 1, 0, 2, 0, 0, 1167104, 0, 0, 'Core Hound - a blow that would kill, in combat: taken whole, it feigns death 10 s'),
(1167105, 11671, 409407, 37, 0, 100, 1, 100, 2, 0, 0, 1167105, 0, 0, 'Core Hound - a blow while it smoulders: none lands'),
(1167107, 11671, 999, 37, 0, 100, 1, 0, 2, 0, 0, 1167107, 0, 0, 'Core Hound - a blow that would kill, out of combat: none lands'),
(1167106, 11671, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1167106, 0, 0, 'Core Hound - evading: whole and up again, not feigning'),
(1167301, 11673, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1167301, 0, 0, 'Ancient Core Hound - its breath, one of six'),
(1167302, 11673, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1167302, 0, 0, 'Ancient Core Hound - its breath, one of six'),
(1167311, 11673, 0, 0, 125, 100, 137, 12000, 15000, 14000, 24000, 1167311, 0, 0, 'Ancient Core Hound - its breath 19364'),
(1167312, 11673, 0, 0, 123, 100, 137, 12000, 15000, 14000, 24000, 1167312, 0, 0, 'Ancient Core Hound - its breath 19365'),
(1167313, 11673, 0, 0, 119, 100, 137, 12000, 15000, 14000, 24000, 1167313, 0, 0, 'Ancient Core Hound - its breath 19366'),
(1167314, 11673, 0, 0, 111, 100, 137, 12000, 15000, 14000, 24000, 1167314, 0, 0, 'Ancient Core Hound - its breath 19367'),
(1167315, 11673, 0, 0, 95, 100, 137, 12000, 15000, 14000, 24000, 1167315, 0, 0, 'Ancient Core Hound - its breath 19369'),
(1167316, 11673, 0, 0, 63, 100, 137, 12000, 15000, 14000, 24000, 1167316, 0, 0, 'Ancient Core Hound - its breath 19372'),
(1167321, 11673, 0, 0, 0, 100, 129, 4000, 7000, 6000, 8000, 1167321, 0, 0, 'Ancient Core Hound - Cone of Fire'),
(1167322, 11673, 409413, 0, 0, 100, 137, 4000, 4000, 6000, 6000, 1167322, 0, 0, 'Ancient Core Hound - Bite'),
(1167325, 11673, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1167325, 0, 0, 'Ancient Core Hound - Vicious Bite for his blows'),
(1167326, 11673, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1167326, 0, 0, 'Ancient Core Hound - Vicious Bite for his blows'),
(1166280, 11662, 532000, 11, 0, 100, 1, 0, 0, 0, 0, 1166280, 0, 0, 'Flamewaker Priest - created or back after its boss is done: gone for a week'),
(1167280, 11672, 532003, 11, 0, 100, 1, 0, 0, 0, 0, 1167280, 0, 0, 'Core Rager - created or back after its boss is done: gone for a week'),
(1166180, 11661, 230040, 11, 0, 100, 1, 0, 0, 0, 0, 1166180, 0, 0, 'Flamewaker - created or back after its boss is done: gone for a week'),
(1211980, 12119, 230050, 11, 0, 100, 1, 0, 0, 0, 0, 1211980, 0, 0, 'Flamewaker Protector - created or back after its boss is done: gone for a week'),
(1167180, 11671, 33004, 11, 0, 100, 1, 0, 0, 0, 0, 1167180, 0, 0, 'Core Hound - created or back after its boss is done: gone for a week'),
(1167380, 11673, 33004, 11, 0, 100, 1, 0, 0, 0, 0, 1167380, 0, 0, 'Ancient Core Hound - created or back after its boss is done: gone for a week'),
(1209980, 12099, 33003, 11, 0, 100, 1, 0, 0, 0, 0, 1209980, 0, 0, 'Firesworn - created or back after its boss is done: gone for a week'),
(1210180, 12101, 33003, 11, 0, 100, 1, 0, 0, 0, 0, 1210180, 0, 0, 'Lava Surger - created or back after its boss is done: gone for a week'),
(1205780, 12057, 33003, 11, 0, 100, 1, 0, 0, 0, 0, 1205780, 0, 0, 'Garr - created or back after its boss is done: gone for a week'),
(5214511, 52145, 0, 0, 0, 100, 137, 6000, 6000, 6000, 6000, 5214511, 0, 0, 'Incindis - Molten Bite'),
(5214512, 52145, 0, 0, 0, 100, 137, 24000, 30000, 24000, 30000, 5214512, 0, 0, 'Incindis - Quaking Stomp, then Fire Nova'),
(5214515, 52145, 0, 0, 509, 100, 137, 1000, 1000, 1000, 1000, 5214515, 0, 0, 'Incindis - 1 s after a stomp that took: Fire Nova (phase 1, then 0)'),
(5214513, 52145, 409350, 0, 0, 100, 128, 0, 0, 0, 0, 5214513, 0, 0, 'Incindis - below half health: a large egg and two small ones within 15 yd'),
(5214514, 52145, 0, 7, 0, 100, 0, 0, 0, 0, 0, 5214514, 0, 0, 'Incindis - home: his eggs gone'),
(5214611, 52146, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5214611, 0, 0, 'Small Incendic Egg - laid: never fighting, never moving'),
(5214612, 52146, 0, 1, 2, 100, 137, 0, 0, 1000, 1000, 5214612, 0, 0, 'Small Incendic Egg - hatching until it takes (phase 0, then 1)'),
(5214613, 52146, 0, 0, 2, 100, 137, 0, 0, 1000, 1000, 5214613, 0, 0, 'Small Incendic Egg - hatching until it takes (phase 0, then 1)'),
(5214711, 52147, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5214711, 0, 0, 'Large Incendic Egg - laid: never fighting, never moving'),
(5214712, 52147, 0, 1, 2, 100, 137, 0, 0, 1000, 1000, 5214712, 0, 0, 'Large Incendic Egg - hatching until it takes (phase 0, then 1)'),
(5214713, 52147, 0, 0, 2, 100, 137, 0, 0, 1000, 1000, 5214713, 0, 0, 'Large Incendic Egg - hatching until it takes (phase 0, then 1)'),
(1201885, 12018, 409417, 4, 0, 100, 0, 0, 0, 0, 0, 1201885, 0, 0, 'Majordomo''s side - aggro: the others of his side that are free fight too'),
(1166385, 11663, 409417, 4, 0, 100, 0, 0, 0, 0, 0, 1166385, 0, 0, 'Majordomo''s side - aggro: the others of his side that are free fight too'),
(1166485, 11664, 409417, 4, 0, 100, 0, 0, 0, 0, 0, 1166485, 0, 0, 'Majordomo''s side - aggro: the others of his side that are free fight too'),
(1201801, 12018, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1201801, 0, 0, 'Majordomo Executus - spawned: his adds'),
(1201802, 12018, 0, 7, 256, 100, 0, 0, 0, 0, 0, 1201802, 0, 0, 'Majordomo Executus - evading, not yet submitted: his adds anew, not started'),
(1201803, 12018, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1201803, 0, 0, 'Majordomo Executus - aggro: his yell, in progress'),
(1201804, 12018, 0, 5, 0, 100, 1, 0, 0, 0, 0, 1201804, 0, 0, 'Majordomo Executus - a player killed: his yell'),
(1201805, 12018, 409350, 0, 0, 100, 137, 0, 0, 0, 0, 1201805, 0, 0, 'Majordomo Executus - Aegis under half health, on every update'),
(1201806, 12018, 0, 0, 0, 100, 129, 30000, 30000, 30000, 30000, 1201806, 0, 0, 'Majordomo Executus - Magic Reflection or Damage Shield'),
(1201807, 12018, 0, 0, 0, 100, 137, 10000, 10000, 10000, 10000, 1201807, 0, 0, 'Majordomo Executus - Blast Wave'),
(1201808, 12018, 0, 0, 0, 100, 137, 10000, 30000, 20000, 30000, 1201808, 0, 0, 'Majordomo Executus - Teleport his victim, every threat wiped'),
(1201809, 12018, 0, 0, 0, 100, 137, 10000, 30000, 20000, 30000, 1201809, 0, 0, 'Majordomo Executus - Teleport a random player but the top, every threat wiped'),
(1201834, 12018, 0, 25, 510, 100, 1, 11663, 0, 0, 0, 1201834, 0, 0, 'Majordomo Executus - a healer dead, 0 before it (phase 0)'),
(1201835, 12018, 0, 25, 510, 100, 1, 11664, 0, 0, 0, 1201835, 0, 0, 'Majordomo Executus - an elite dead, 0 before it (phase 0)'),
(1201832, 12018, 0, 25, 509, 100, 1, 11663, 0, 0, 0, 1201832, 0, 0, 'Majordomo Executus - a healer dead, 1 before it (phase 1)'),
(1201833, 12018, 0, 25, 509, 100, 1, 11664, 0, 0, 0, 1201833, 0, 0, 'Majordomo Executus - an elite dead, 1 before it (phase 1)'),
(1201830, 12018, 0, 25, 507, 100, 1, 11663, 0, 0, 0, 1201830, 0, 0, 'Majordomo Executus - a healer dead, 2 before it (phase 2)'),
(1201831, 12018, 0, 25, 507, 100, 1, 11664, 0, 0, 0, 1201831, 0, 0, 'Majordomo Executus - an elite dead, 2 before it (phase 2)'),
(1201828, 12018, 0, 25, 503, 100, 1, 11663, 0, 0, 0, 1201828, 0, 0, 'Majordomo Executus - a healer dead, 3 before it (phase 3)'),
(1201829, 12018, 0, 25, 503, 100, 1, 11664, 0, 0, 0, 1201829, 0, 0, 'Majordomo Executus - an elite dead, 3 before it (phase 3)'),
(1201826, 12018, 0, 25, 495, 100, 1, 11663, 0, 0, 0, 1201826, 0, 0, 'Majordomo Executus - a healer dead, 4 before it (phase 4)'),
(1201827, 12018, 0, 25, 495, 100, 1, 11664, 0, 0, 0, 1201827, 0, 0, 'Majordomo Executus - an elite dead, 4 before it (phase 4)'),
(1201824, 12018, 0, 25, 479, 100, 1, 11663, 0, 0, 0, 1201824, 0, 0, 'Majordomo Executus - a healer dead, 5 before it (phase 5)'),
(1201825, 12018, 0, 25, 479, 100, 1, 11664, 0, 0, 0, 1201825, 0, 0, 'Majordomo Executus - an elite dead, 5 before it (phase 5)'),
(1201822, 12018, 0, 25, 447, 100, 1, 11663, 0, 0, 0, 1201822, 0, 0, 'Majordomo Executus - a healer dead, 6 before it (phase 6)'),
(1201823, 12018, 0, 25, 447, 100, 1, 11664, 0, 0, 0, 1201823, 0, 0, 'Majordomo Executus - an elite dead, 6 before it (phase 6)'),
(1201820, 12018, 0, 25, 383, 100, 1, 11663, 0, 0, 0, 1201820, 0, 0, 'Majordomo Executus - a healer dead, 7 before it (phase 7)'),
(1201821, 12018, 0, 25, 383, 100, 1, 11664, 0, 0, 0, 1201821, 0, 0, 'Majordomo Executus - an elite dead, 7 before it (phase 7)'),
(1201810, 12018, 0, 21, 255, 100, 0, 0, 0, 0, 0, 1201810, 0, 0, 'Majordomo Executus - home, submitted: to the lair 28 s on (phase 8)'),
(1201842, 12018, 0, 29, 0, 100, 1, 8, 2, 0, 0, 1201842, 0, 0, 'Majordomo Executus - point 2 reached: on to point 3'),
(1201843, 12018, 0, 29, 0, 100, 1, 8, 3, 0, 0, 1201843, 0, 0, 'Majordomo Executus - point 3 reached: on to point 4'),
(1150291, 11502, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1150291, 0, 0, 'Ragnaros - aggro: in progress (9)'),
(1150292, 11502, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1150292, 0, 0, 'Ragnaros - evading: not started (9)'),
(1150293, 11502, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1150293, 0, 0, 'Ragnaros - dead: done (9)'),
(1150201, 11502, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1150201, 0, 0, 'Ragnaros - spawned: rising, immune to creatures, standing'),
(1150202, 11502, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1150202, 0, 0, 'Ragnaros - evading: immune to creatures again (alive), his submerge visuals gone'),
(1150203, 11502, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1150203, 0, 0, 'Ragnaros - aggro: ready, his two auras'),
(1150205, 11502, 0, 5, 0, 100, 1, 0, 0, 0, 0, 1150205, 0, 0, 'Ragnaros - a player killed: his yell'),
(1150204, 11502, 0, 36, 0, 100, 0, 19773, 0, 0, 0, 1150204, 0, 0, 'Ragnaros - Elemental Fire hit Majordomo: 7 s to the roar, 3 s more to the raid'),
(1150206, 11502, 409434, 4, 0, 100, 0, 0, 0, 0, 0, 1150206, 0, 0, 'Ragnaros - a player engaged him outside the scripted entry: the fight (phase 0, melee on)'),
(1150210, 11502, 0, 0, 29, 100, 129, 2000, 2000, 2500, 2500, 1150210, 0, 0, 'Ragnaros - Magma Blast at a player, else a pet, while nobody is in his reach (phase 1)'),
(1150211, 11502, 409421, 0, 30, 100, 129, 0, 0, 0, 0, 1150211, 0, 0, 'Ragnaros - nobody in reach (phase 1)'),
(1150212, 11502, 409420, 0, 29, 100, 129, 0, 0, 0, 0, 1150212, 0, 0, 'Ragnaros - someone in reach again (phase 0): the next blast 3 s on after a yell, the yell forgotten'),
(1150213, 11502, 0, 0, 28, 100, 137, 25000, 30000, 25000, 30000, 1150213, 0, 0, 'Ragnaros - Wrath of Ragnaros, every threat wiped, his yell'),
(1150214, 11502, 0, 0, 28, 100, 137, 10000, 15000, 9000, 14000, 1150214, 0, 0, 'Ragnaros - Might of Ragnaros at a random player with mana, looked at for 800 ms, a yell at half'),
(1150215, 11502, 0, 0, 28, 100, 137, 180000, 180000, 180000, 180000, 1150215, 0, 0, 'Ragnaros - 3 min of the first phase: submerges, eight sons, back in 90 s'),
(1150216, 11502, 0, 0, 27, 100, 136, 90000, 90000, 0, 0, 1150216, 0, 0, 'Ragnaros - 90 s on, or no son left unbanished: emerges (phase 3 for 2.9 s)'),
(1150217, 11502, 10409431, 0, 27, 100, 129, 0, 0, 0, 0, 1150217, 0, 0, 'Ragnaros - submerged, and no son of flame alive and not banished within 150 yd: emerges now'),
(1150219, 11502, 531070, 27, 27, 100, 1, 21107, 1, 1000, 1000, 1150219, 0, 0, 'Ragnaros - hidden: the stealth aura kept up'),
(1150218, 11502, 0, 0, 24, 100, 129, 10000, 15000, 15000, 20000, 1150218, 0, 0, 'Ragnaros - a wave of three lava bursts (the first phase and submerged)'),
(1205691, 12056, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1205691, 0, 0, 'Baron Geddon - aggro: in progress (1)'),
(1205692, 12056, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1205692, 0, 0, 'Baron Geddon - evading: not started (1)'),
(1205693, 12056, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1205693, 0, 0, 'Baron Geddon - dead: done (1)'),
(1205601, 12056, 531440, 0, 2, 100, 128, 0, 0, 0, 0, 1205601, 0, 0, 'Baron Geddon - under 5 % health: Armageddon, then nothing (phase 1)'),
(1205602, 12056, 0, 0, 2, 100, 137, 10000, 15000, 20000, 30000, 1205602, 0, 0, 'Baron Geddon - Ignite Mana'),
(1205603, 12056, 0, 0, 2, 100, 137, 15000, 20000, 12000, 15000, 1205603, 0, 0, 'Baron Geddon - Living Bomb at a random player (a GM too), looked at for 800 ms'),
(1205604, 12056, 0, 0, 2, 100, 137, 18000, 24000, 18000, 24000, 1205604, 0, 0, 'Baron Geddon - Inferno: rooted, no melee, nine growing ticks'),
(1205610, 12056, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1205610, 0, 0, 'Baron Geddon - home: as new (his movement is not given back, as the C++)'),
(1205611, 12056, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1205611, 0, 0, 'Baron Geddon - dead: no Inferno tick'),
(5764201, 57642, 0, 0, 0, 100, 137, 5000, 5000, 6000, 6000, 5764201, 0, 0, 'Sorcerer-Thane Thaurissan - Arcane Rupture'),
(5764202, 57642, 0, 0, 0, 100, 137, 10000, 10000, 16000, 16000, 5764202, 0, 0, 'Sorcerer-Thane Thaurissan - Arcane Barrage at a random player'),
(5764301, 57643, 0, 0, 0, 100, 137, 5000, 5000, 6000, 6000, 5764301, 0, 0, 'Image of Sorcerer-Thane - Arcane Rupture'),
(5764302, 57643, 0, 0, 0, 100, 137, 10000, 10000, 16000, 16000, 5764302, 0, 0, 'Image of Sorcerer-Thane - Arcane Barrage at a random player'),
(5764203, 57642, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5764203, 0, 0, 'Sorcerer-Thane Thaurissan - aggro: his yell'),
(5764204, 57642, 0, 0, 1020, 100, 128, 5000, 5000, 0, 0, 5764204, 0, 0, 'Sorcerer-Thane Thaurissan - 5 s into the fight: a Rune of Power (stage 0 to 1)'),
(5764205, 57642, 409354, 0, 1011, 100, 128, 0, 0, 0, 0, 5764205, 0, 0, 'Sorcerer-Thane Thaurissan - under 75 %: a Rune of Power (stage 1 to 2)'),
(5764206, 57642, 409350, 0, 975, 100, 128, 0, 0, 0, 0, 5764206, 0, 0, 'Sorcerer-Thane Thaurissan - under 50 %: a Rune of Power (stage 2 to 3)'),
(5764207, 57642, 409353, 0, 831, 100, 128, 0, 0, 0, 0, 5764207, 0, 0, 'Sorcerer-Thane Thaurissan - under 25 %: a Rune of Power (stage 3 to 4)'),
(5764210, 57642, 0, 0, 3, 100, 129, 7000, 7000, 2000, 2000, 5764210, 0, 0, 'Sorcerer-Thane Thaurissan - the Runes of Power 2 s longer'),
(5764220, 57642, 0, 0, 682, 100, 137, 20000, 20000, 20000, 20000, 5764220, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Detonation, his yell and the raid message, then the other'),
(5764221, 57642, 0, 0, 341, 100, 137, 20000, 20000, 20000, 20000, 5764221, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Combustion, his yell and the raid message, then the other'),
(5764230, 57642, 409350, 0, 0, 100, 136, 0, 0, 0, 0, 5764230, 0, 0, 'Sorcerer-Thane Thaurissan - under half health: his image, once'),
(5764240, 57642, 0, 6, 0, 100, 0, 0, 0, 0, 0, 5764240, 0, 0, 'Sorcerer-Thane Thaurissan - dead: his image and his runes gone, his yell'),
(5764241, 57642, 0, 7, 0, 100, 0, 0, 0, 0, 0, 5764241, 0, 0, 'Sorcerer-Thane Thaurissan - home: his image and his runes gone'),
(6502001, 65020, 0, 4, 0, 100, 0, 0, 0, 0, 0, 6502001, 0, 0, 'Twin golem - aggro: the zone, its health one with the other, the other pulled in if free'),
(6502101, 65021, 0, 4, 0, 100, 0, 0, 0, 0, 0, 6502101, 0, 0, 'Twin golem - aggro: the zone, its health one with the other, the other pulled in if free');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1150201, 1150202, 1150203, 1150204, 1150205, 1150206, 1150210, 1150211, 1150212, 1150213, 1150214, 1150215, 1150216, 1150217, 1150218, 1150219, 1150291, 1150292, 1150293, 1166180, 1166280, 1166385, 1166485, 1166611, 1166612, 1166613, 1166811, 1166812, 1166813, 1166814, 1167101, 1167102, 1167103, 1167104, 1167105, 1167106, 1167107, 1167180, 1167203, 1167204, 1167205, 1167206, 1167280, 1167301, 1167302, 1167311, 1167312, 1167313, 1167314, 1167315, 1167316, 1167321, 1167322, 1167325, 1167326, 1167380, 1198201, 1198202, 1198203, 1198204, 1198211, 1198212, 1198291, 1198292, 1198293, 1198801, 1198802, 1198803, 1198804, 1198811, 1198812, 1198891, 1198892, 1198893, 1201801, 1201802, 1201803, 1201804, 1201805, 1201806, 1201807, 1201808, 1201809, 1201810, 1201820, 1201821, 1201822, 1201823, 1201824, 1201825, 1201826, 1201827, 1201828, 1201829, 1201830, 1201831, 1201832, 1201833, 1201834, 1201835, 1201842, 1201843, 1201885, 1205601, 1205602, 1205603, 1205604, 1205610, 1205611, 1205691, 1205692, 1205693, 1205701, 1205702, 1205703, 1205780, 1205791, 1205792, 1205793, 1209801, 1209802, 1209803, 1209804, 1209805, 1209891, 1209892, 1209893, 1209901, 1209902, 1209903, 1209904, 1209905, 1209980, 1210111, 1210180, 1211801, 1211802, 1211803, 1211891, 1211892, 1211893, 1211980, 1225901, 1225902, 1225903, 1225904, 1225991, 1225992, 1225993, 1226401, 1226402, 1226403, 1226404, 1226405, 1226491, 1226492, 1226493, 1226510, 1226511, 5214511, 5214512, 5214513, 5214514, 5214515, 5214611, 5214612, 5214613, 5214711, 5214712, 5214713, 5764201, 5764202, 5764203, 5764204, 5764205, 5764206, 5764207, 5764210, 5764220, 5764221, 5764230, 5764240, 5764241, 5764301, 5764302, 6502001, 6502101);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1211891, 0, 0, 37, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - in progress'),
(1211891, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - the zone into the fight'),
(1211892, 0, 0, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - not started'),
(1211893, 0, 0, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - done'),
(1211801, 0, 0, 15, 19702, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - Impending Doom'),
(1211802, 0, 0, 15, 19703, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - Lucifron''s Curse'),
(1211803, 0, 0, 15, 19460, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lucifron - Shadow Shock at a random attacker'),
(1198291, 0, 0, 37, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - in progress'),
(1198292, 0, 0, 37, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - not started'),
(1198293, 0, 0, 37, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - done'),
(1198211, 0, 0, 15, 19449, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Magma Spit'),
(1198212, 0, 0, 15, 19449, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Magma Spit'),
(1198201, 0, 0, 15, 19451, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Frenzy, with its emote'),
(1198201, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - "%s goes into a killing frenzy!"'),
(1198202, 0, 0, 15, 19408, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Panic'),
(1198203, 0, 0, 107, 0, 0, 0, 0, 4096, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Lava Bomb at a random player: the pick'),
(1198203, 0, 1, 15, 19411, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Lava Bomb at a random player'),
(1198203, 0, 2, 39, 4091002, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - looks at the bombed player for 800 ms'),
(1198204, 0, 0, 107, 0, 0, 0, 0, 4, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Lava Bomb at a random player with mana: the pick'),
(1198204, 0, 1, 15, 20474, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - Lava Bomb at a random player with mana'),
(1198204, 0, 2, 39, 4091002, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - looks at the bombed player for 800 ms'),
(1225991, 0, 0, 37, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - in progress'),
(1225991, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - the zone into the fight'),
(1225992, 0, 0, 37, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - not started'),
(1225993, 0, 0, 37, 6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - done'),
(1225901, 0, 0, 15, 19717, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - Rain of Fire at a random attacker'),
(1225902, 0, 0, 15, 19716, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - Gehennas'' Curse'),
(1225903, 0, 0, 15, 19728, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - Shadow Bolt at a random attacker'),
(1225904, 0, 0, 15, 19729, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gehennas - Shadow Bolt'),
(1226491, 0, 0, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - in progress'),
(1226492, 0, 0, 37, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - not started'),
(1226493, 0, 0, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - done'),
(1226401, 0, 0, 15, 19712, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - Arcane Explosion'),
(1226402, 0, 0, 15, 19713, 32, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - Shazzrah''s Curse'),
(1226403, 0, 0, 15, 19714, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - Deaden Magic'),
(1226404, 0, 0, 15, 19715, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - Counterspell'),
(1226405, 0, 0, 15, 23138, 2, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - Blink to a random player'),
(1226405, 0, 1, 39, 4090001, 0, 0, 0, 2, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - to the player'),
(1209891, 0, 0, 37, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - in progress'),
(1209891, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - the zone into the fight'),
(1209892, 0, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - not started'),
(1209893, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - done'),
(1209801, 0, 0, 15, 19778, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Demoralizing Shout'),
(1209802, 0, 0, 15, 19780, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Hand of Ragnaros'),
(1209803, 0, 0, 15, 19781, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Flame Spear at a random attacker'),
(1209804, 0, 0, 15, 19777, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Dark Strike'),
(1209805, 0, 0, 15, 19779, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Inspire on himself'),
(1209805, 0, 1, 39, 1209810, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Inspire on a friend in 1 s'),
(1205791, 0, 0, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - in progress'),
(1205791, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - the zone into the fight'),
(1205792, 0, 0, 37, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - not started'),
(1205793, 0, 0, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - done'),
(1205701, 0, 0, 15, 19492, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - Antimagic Pulse'),
(1205702, 0, 0, 15, 19496, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - Magma Shackles'),
(1205703, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 8254, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - "%s forces one of his Firesworn minions to erupt!"'),
(1205703, 0, 1, 15, 20482, 2, 0, 0, 12099, 150, 26, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531108, 'Garr - Erupt on a firesworn'),
(1209901, 0, 0, 15, 8876, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - Thrash'),
(1209901, 0, 1, 15, 15733, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - Immolate'),
(1209901, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - the zone into the fight'),
(1209902, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - made to explode'),
(1209902, 0, 1, 15, 20483, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - Massive Eruption'),
(1209903, 0, 0, 15, 19516, 2, 0, 0, 56609, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Garr - Enrage'),
(1209903, 0, 1, 15, 19497, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - Eruption'),
(1209904, 0, 0, 15, 19516, 2, 0, 0, 56609, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Garr - Enrage'),
(1209905, 0, 0, 39, 1209910, 0, 0, 0, 56609, 0, 9, 8, 100, 0, 0, 0, 0, 0, 0, 0, 409404, 'Firesworn - Separation Anxiety, Garr 45 yd or more away'),
(1198891, 0, 0, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - in progress'),
(1198892, 0, 0, 37, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - not started'),
(1198893, 0, 0, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - done'),
(1198801, 0, 0, 15, 20228, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - Pyroblast at a random attacker'),
(1198802, 0, 0, 15, 20553, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - Golemagg''s Trust'),
(1198803, 0, 0, 15, 19953, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - Enrage'),
(1198803, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg - enraged'),
(1198804, 0, 0, 15, 19798, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg the Incinerator - Earthquake, enraged'),
(1198811, 0, 0, 68, 4090002, 2, 11672, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg - the ragers back'),
(1198811, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg - phase 0'),
(1198812, 0, 0, 68, 4090003, 2, 11672, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Golemagg - the ragers die'),
(1167205, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - a heal on its way (data 0 = 1)'),
(1167205, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 409101, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - "%s refuses to die while its master is in trouble."'),
(1167205, 0, 2, 39, 4091003, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - whole again, after the hit'),
(1167206, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - a heal on its way (data 0 = 1)'),
(1167206, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 409101, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - "%s refuses to die while its master is in trouble."'),
(1167206, 0, 2, 39, 4091003, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - whole again, after the hit'),
(1167203, 0, 0, 15, 19820, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - Mangle'),
(1167204, 0, 0, 15, 3391, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - Thrash'),
(1166611, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firewalker - into the fight'),
(1166612, 0, 0, 15, 19636, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firewalker - Fire Blossom'),
(1166612, 0, 1, 39, 4090004, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Firewalker - six blossoms, a second apart'),
(1166613, 0, 0, 15, 19635, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firewalker - Incite Flames'),
(1166811, 0, 0, 15, 19396, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firelord - Incinerate'),
(1166812, 0, 0, 15, 19569, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firelord - Summon Lava Spawn'),
(1166813, 0, 0, 15, 19393, 2, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firelord - Soul Burn at a random player'),
(1166814, 0, 0, 26, 0, 0, 0, 0, 0, 0, 4, 257, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lava Spawn - at a random attacker of the Firelord'),
(1226510, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lava Spawn - one too many: gone'),
(1226511, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lava Spawn - one too many: gone'),
(1210111, 0, 0, 15, 19196, 0, 0, 0, 3, 0, 35, 24, 0, 0, 0, 0, 0, 0, 0, 0, 409414, 'Lava Surger - Surge at the farthest player'),
(1167101, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - not feigning (data 0 = 0)'),
(1167102, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - into the fight'),
(1167103, 0, 0, 15, 19771, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - Serrated Bite'),
(1167104, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - feigning (data 0 = 1)'),
(1167104, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 409103, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - "Core Hound collapses and begins to smolder."'),
(1167104, 0, 2, 94, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - health 0'),
(1167104, 0, 3, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - every aura off'),
(1167104, 0, 4, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - down'),
(1167104, 0, 5, 4, 143, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - looks dead'),
(1167104, 0, 6, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - lies still'),
(1167104, 0, 7, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - no blows'),
(1167104, 0, 8, 39, 4090005, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - rises or dies in 10 s'),
(1167105, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - still feigning (data 0 = 1)'),
(1167107, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - not feigning (data 0 = 0)'),
(1167106, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - not feigning (data 0 = 0)'),
(1167106, 0, 1, 94, 100, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - whole'),
(1167106, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - up'),
(1167106, 0, 3, 4, 143, 32, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - alive'),
(1167106, 0, 4, 43, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - moves'),
(1167106, 0, 5, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - strikes'),
(1167301, 0, 0, 39, 4090012, 4090013, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - one of six breaths'),
(1167302, 0, 0, 39, 4090012, 4090013, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - one of six breaths'),
(1167311, 0, 0, 15, 19364, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19364'),
(1167312, 0, 0, 15, 19365, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19365'),
(1167313, 0, 0, 15, 19366, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19366'),
(1167314, 0, 0, 15, 19367, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19367'),
(1167315, 0, 0, 15, 19369, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19369'),
(1167316, 0, 0, 15, 19372, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19372'),
(1167321, 0, 0, 15, 19630, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - Cone of Fire'),
(1167322, 0, 0, 15, 19771, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - Bite'),
(1167325, 0, 0, 121, 19319, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - Vicious Bite replaces the swing'),
(1167326, 0, 0, 121, 19319, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - Vicious Bite replaces the swing'),
(1166280, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker Priest - its boss is done: gone'),
(1167280, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - its boss is done: gone'),
(1166180, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker - its boss is done: gone'),
(1211980, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker Protector - its boss is done: gone'),
(1167180, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Hound - its boss is done: gone'),
(1167380, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its boss is done: gone'),
(1209980, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firesworn - its boss is done: gone'),
(1210180, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lava Surger - its boss is done: gone'),
(1205780, 0, 0, 18, 0, 604800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Garr - its boss is done: gone'),
(5214511, 0, 0, 15, 42040, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - Molten Bite'),
(5214512, 0, 0, 15, 42036, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - Quaking Stomp, then Fire Nova'),
(5214512, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - stomped (phase 1): Fire Nova is due'),
(5214515, 0, 0, 15, 42037, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - Fire Nova'),
(5214515, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - Fire Nova cast (phase 0)'),
(5214513, 0, 0, 10, 52147, 0, 0, 0, 0, 0, 0, 0, 589824, 0, -1, 5, 15, 0, 0, 0, 0, 'Incindis - a large Incendic Egg'),
(5214513, 0, 1, 10, 52146, 0, 0, 0, 0, 0, 0, 0, 589824, 0, -1, 5, 15, 0, 0, 0, 0, 'Incindis - a small Incendic Egg'),
(5214513, 0, 2, 10, 52146, 0, 0, 0, 0, 0, 0, 0, 589824, 0, -1, 5, 15, 0, 0, 0, 0, 'Incindis - a small Incendic Egg'),
(5214514, 0, 0, 68, 4090015, 2, 52146, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - his eggs gone (52146)'),
(5214514, 0, 1, 68, 4090015, 2, 52147, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incindis - his eggs gone (52147)'),
(5214611, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - passive'),
(5214611, 0, 1, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - standing'),
(5214611, 0, 2, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - no melee'),
(5214612, 0, 0, 15, 42042, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - Fiery Hatching'),
(5214612, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - hatching (phase 1)'),
(5214613, 0, 0, 15, 42042, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - Fiery Hatching'),
(5214613, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Small Incendic Egg - hatching (phase 1)'),
(5214711, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - passive'),
(5214711, 0, 1, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - standing'),
(5214711, 0, 2, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - no melee'),
(5214712, 0, 0, 15, 42044, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - Fiery Hatching'),
(5214712, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - hatching (phase 1)'),
(5214713, 0, 0, 15, 42044, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - Fiery Hatching'),
(5214713, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Large Incendic Egg - hatching (phase 1)'),
(1201885, 0, 0, 68, 4091011, 2, 12018, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (12018) at the aggressor'),
(1201885, 0, 1, 68, 4091011, 2, 11663, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11663) at the aggressor'),
(1201885, 0, 2, 68, 4091011, 2, 11664, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11664) at the aggressor'),
(1166385, 0, 0, 68, 4091011, 2, 12018, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (12018) at the aggressor'),
(1166385, 0, 1, 68, 4091011, 2, 11663, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11663) at the aggressor'),
(1166385, 0, 2, 68, 4091011, 2, 11664, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11664) at the aggressor'),
(1166485, 0, 0, 68, 4091011, 2, 12018, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (12018) at the aggressor'),
(1166485, 0, 1, 68, 4091011, 2, 11663, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11663) at the aggressor'),
(1166485, 0, 2, 68, 4091011, 2, 11664, 150, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - the free ones (11664) at the aggressor'),
(1201801, 0, 0, 39, 4090019, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - his adds'),
(1201802, 0, 0, 68, 4090020, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - his adds gone (11663)'),
(1201802, 0, 1, 68, 4090020, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - his adds gone (11664)'),
(1201802, 0, 2, 39, 4090019, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - his adds anew (D26: after the despawns above)'),
(1201802, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - no add dead (phase 0)'),
(1201802, 0, 4, 37, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Majordomo Executus - not started (8 = 0)'),
(1201803, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409104, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - aggro'),
(1201803, 0, 1, 37, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Majordomo Executus - in progress (8 = 1)'),
(1201804, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409105, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - a kill'),
(1201805, 0, 0, 15, 20620, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Aegis'),
(1201806, 0, 0, 39, 4090023, 4090024, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - one of his reflections'),
(1201807, 0, 0, 15, 20229, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Blast Wave'),
(1201808, 0, 0, 15, 20618, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 85, 'Majordomo Executus - Teleport his victim'),
(1201808, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Majordomo Executus - every threat wiped'),
(1201809, 0, 0, 15, 20618, 0, 0, 0, 2, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Teleport a random player but the top'),
(1201809, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Majordomo Executus - every threat wiped'),
(1201834, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 dead (phase 1)'),
(1201834, 0, 1, 68, 4091012, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 left: damage up (11663)'),
(1201834, 0, 2, 68, 4091012, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 left: damage up (11664)'),
(1201835, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 dead (phase 1)'),
(1201835, 0, 1, 68, 4091012, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 left: damage up (11663)'),
(1201835, 0, 2, 68, 4091012, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 left: damage up (11664)'),
(1201832, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 dead (phase 2)'),
(1201832, 0, 1, 68, 4091013, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 left: damage up (11663)'),
(1201832, 0, 2, 68, 4091013, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 left: damage up (11664)'),
(1201833, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 dead (phase 2)'),
(1201833, 0, 1, 68, 4091013, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 left: damage up (11663)'),
(1201833, 0, 2, 68, 4091013, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 left: damage up (11664)'),
(1201830, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 dead (phase 3)'),
(1201830, 0, 1, 68, 4091014, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 left: damage up (11663)'),
(1201830, 0, 2, 68, 4091014, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 left: damage up (11664)'),
(1201831, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 dead (phase 3)'),
(1201831, 0, 1, 68, 4091014, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 left: damage up (11663)'),
(1201831, 0, 2, 68, 4091014, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 left: damage up (11664)'),
(1201828, 0, 0, 44, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 dead (phase 4)'),
(1201828, 0, 1, 68, 4091015, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 left: damage up (11663)'),
(1201828, 0, 2, 68, 4091015, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 left: damage up (11664)'),
(1201828, 0, 3, 68, 4090021, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - four left: immune (11663)'),
(1201828, 0, 4, 68, 4090021, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - four left: immune (11664)'),
(1201829, 0, 0, 44, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 dead (phase 4)'),
(1201829, 0, 1, 68, 4091015, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 left: damage up (11663)'),
(1201829, 0, 2, 68, 4091015, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 4 left: damage up (11664)'),
(1201829, 0, 3, 68, 4090021, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - four left: immune (11663)'),
(1201829, 0, 4, 68, 4090021, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - four left: immune (11664)'),
(1201826, 0, 0, 44, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 dead (phase 5)'),
(1201826, 0, 1, 68, 4091016, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 left: damage up (11663)'),
(1201826, 0, 2, 68, 4091016, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 left: damage up (11664)'),
(1201827, 0, 0, 44, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 5 dead (phase 5)'),
(1201827, 0, 1, 68, 4091016, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 left: damage up (11663)'),
(1201827, 0, 2, 68, 4091016, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 3 left: damage up (11664)'),
(1201824, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 dead (phase 6)'),
(1201824, 0, 1, 68, 4091017, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 left: damage up (11663)'),
(1201824, 0, 2, 68, 4091017, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 left: damage up (11664)'),
(1201825, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 6 dead (phase 6)'),
(1201825, 0, 1, 68, 4091017, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 left: damage up (11663)'),
(1201825, 0, 2, 68, 4091017, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 2 left: damage up (11664)'),
(1201822, 0, 0, 44, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 dead (phase 7)'),
(1201822, 0, 1, 68, 4091018, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 left: damage up (11663)'),
(1201822, 0, 2, 68, 4091018, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 left: damage up (11664)'),
(1201822, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409106, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - one add left'),
(1201822, 0, 4, 68, 4090022, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the last whole (11663)'),
(1201822, 0, 5, 68, 4090022, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the last whole (11664)'),
(1201823, 0, 0, 44, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 7 dead (phase 7)'),
(1201823, 0, 1, 68, 4091018, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 left: damage up (11663)'),
(1201823, 0, 2, 68, 4091018, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 1 left: damage up (11664)'),
(1201823, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409106, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - one add left'),
(1201823, 0, 4, 68, 4090022, 2, 11663, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the last whole (11663)'),
(1201823, 0, 5, 68, 4090022, 2, 11664, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the last whole (11664)'),
(1201820, 0, 0, 44, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 8 dead (phase 8)'),
(1201820, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - not selectable'),
(1201820, 0, 2, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - friendly'),
(1201820, 0, 3, 9, 362148, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Majordomo Executus - the cache (179703, guid 362148) back for an hour'),
(1201820, 0, 4, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - done (8 = 3)'),
(1201820, 0, 5, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - home'),
(1201820, 0, 6, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409107, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - defeated'),
(1201821, 0, 0, 44, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 8 dead (phase 8)'),
(1201821, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - not selectable'),
(1201821, 0, 2, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - friendly'),
(1201821, 0, 3, 9, 362148, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Majordomo Executus - the cache (179703, guid 362148) back for an hour'),
(1201821, 0, 4, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - done (8 = 3)'),
(1201821, 0, 5, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - home'),
(1201821, 0, 6, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409107, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - defeated'),
(1201810, 0, 0, 39, 4090026, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - to the lair'),
(1201842, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 0, 3, 0, 0, 0, 830.484, -814.4016, -228.9452, 0, 0, 'Majordomo Executus - to point 3'),
(1201843, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 0, 4, 0, 0, 0, 831.484, -815.4016, -228.9452, 0, 0, 'Majordomo Executus - to point 4'),
(1150291, 0, 0, 37, 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - in progress'),
(1150291, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the zone into the fight'),
(1150292, 0, 0, 37, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - not started'),
(1150293, 0, 0, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - done'),
(1150201, 0, 0, 4, 46, 514, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - rising and immune to creatures'),
(1150201, 0, 1, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no combat movement'),
(1150201, 0, 2, 44, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - inert until the raid is engaged (phase 4)'),
(1150201, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no melee yet'),
(1150201, 0, 4, 122, 1, 100, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - K3: the melee goes to whoever is in reach, all his threat handed over'),
(1150202, 0, 0, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Ragnaros - immune to creatures'),
(1150202, 0, 1, 68, 4090020, 2, 21000, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the submerge visuals gone'),
(1150202, 0, 2, 44, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - inert again (phase 4)'),
(1150202, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no melee until the next engagement'),
(1150202, 0, 4, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - seen again, the hold ended'),
(1150202, 0, 5, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his own faction again'),
(1150202, 0, 6, 14, 21107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no stealth'),
(1150202, 0, 7, 14, 21859, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no submerge effect'),
(1150202, 0, 8, 4, 46, 33554434, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - selectable, no longer rising'),
(1150202, 0, 9, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - object data 0 cleared'),
(1150202, 0, 10, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - object data 1 cleared'),
(1150202, 0, 11, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - object data 2 cleared'),
(1150202, 0, 12, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - object data 3 cleared'),
(1150203, 0, 0, 4, 46, 514, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no longer rising nor immune to creatures'),
(1150203, 0, 1, 15, 21387, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Melt Weapon aura'),
(1150203, 0, 2, 15, 20563, 34, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Elemental Fire aura'),
(1150205, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409114, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - a kill'),
(1150204, 0, 0, 114, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - arriving (data 3 = 3): no AGGRO opens the fight yet'),
(1150204, 0, 1, 113, 4091026, 7000, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the roar in 7 s'),
(1150206, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the fight (phase 0)'),
(1150206, 0, 1, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his melee on'),
(1150210, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409115, 0, 0, 0, 0, 0, 0, 0, 329152, 'Ragnaros - Magma Blast: his yell'),
(1150210, 0, 1, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329152, 'Ragnaros - the Magma Blast yell is said (data 0 = 1)'),
(1150210, 0, 2, 15, 20565, 0, 0, 0, 512, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Magma Blast at a player'),
(1150210, 0, 3, 15, 20565, 0, 0, 0, 1024, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409432, 'Ragnaros - Magma Blast at a pet, when no player lives'),
(1150211, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - nobody in reach (phase 1)'),
(1150212, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - someone in reach (phase 0)'),
(1150212, 0, 1, 115, 1150210, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Ragnaros - the next Magma Blast 3 s on'),
(1150212, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Ragnaros - the Magma Blast yell is forgotten (data 0 = 0)'),
(1150213, 0, 0, 15, 20566, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Wrath of Ragnaros, every threat wiped, his yell'),
(1150213, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Ragnaros - every threat wiped'),
(1150213, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409116, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Wrath: his yell'),
(1150214, 0, 0, 107, 0, 0, 0, 0, 518, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Might: the pick, a player with mana who is not a GM'),
(1150214, 0, 1, 15, 21154, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Might of Ragnaros'),
(1150214, 0, 2, 39, 4091002, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - looks at the player Might flies to for 800 ms'),
(1150214, 0, 3, 39, 4091028, 0, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his hand yell, one in two'),
(1150215, 0, 0, 15, 26234, 1, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Submerge'),
(1150215, 0, 1, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - submerged (phase 2)'),
(1150215, 0, 2, 4, 46, 33554434, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - rising and not selectable'),
(1150215, 0, 3, 15, 17507, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - rooted'),
(1150215, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409118, 0, 0, 0, 0, 0, 0, 0, 229561, 'Ragnaros - the first submerge: his yell'),
(1150215, 0, 5, 0, 1, 0, 0, 0, 0, 0, 0, 0, 409119, 0, 0, 0, 0, 0, 0, 0, 531082, 'Ragnaros - a later submerge: his yell'),
(1150215, 0, 6, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - has submerged once (data 1 = 1)'),
(1150215, 0, 7, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the early emerge is shut until his sons are out (data 2 = 1)'),
(1150215, 0, 8, 114, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - submerging (data 3 = 1)'),
(1150215, 0, 9, 39, 4091029, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his eight sons'),
(1150215, 0, 10, 115, 1150216, 90000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - back in 90 s'),
(1150215, 0, 11, 39, 4091033, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - hides in 1.5 s, the early emerge shuts at 88.5 s'),
(1150216, 0, 0, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the early emerge is over (data 2 = 1)'),
(1150216, 0, 1, 14, 21107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no stealth'),
(1150216, 0, 2, 14, 21859, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no submerge effect'),
(1150216, 0, 3, 22, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - hostile again'),
(1150216, 0, 4, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - seen again, the hold ended'),
(1150216, 0, 5, 15, 20568, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Ragnaros Emerge'),
(1150216, 0, 6, 68, 4090020, 2, 21000, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the submerge visual gone'),
(1150216, 0, 7, 4, 46, 33554434, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - selectable, no longer rising'),
(1150216, 0, 8, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - no melee for 2.9 s'),
(1150216, 0, 9, 44, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - emerging (phase 3)'),
(1150216, 0, 10, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the Magma Blast yell is forgotten (data 0 = 0)'),
(1150216, 0, 11, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - up (data 3 = 0)'),
(1150216, 0, 12, 115, 1150210, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the next Magma Blast 3 s on'),
(1150216, 0, 13, 39, 4091035, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - fighting again in 2.9 s'),
(1150217, 0, 0, 115, 1150216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - back now'),
(1150219, 0, 0, 15, 21107, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Submerge Fade'),
(1150218, 0, 0, 39, 4091050, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the wave'),
(1205691, 0, 0, 37, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - in progress'),
(1205691, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - the zone into the fight'),
(1205692, 0, 0, 37, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - not started'),
(1205693, 0, 0, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - done'),
(1205601, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Armageddon (phase 1)'),
(1205601, 0, 1, 15, 20478, 3, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Armageddon'),
(1205601, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no Inferno tick (data 0 = 0)'),
(1205601, 0, 3, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no combat movement'),
(1205601, 0, 4, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no melee'),
(1205601, 0, 5, 0, 2, 0, 0, 0, 0, 0, 0, 0, 409120, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Armageddon: his emote'),
(1205602, 0, 0, 15, 19659, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Ignite Mana'),
(1205603, 0, 0, 107, 0, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Living Bomb: the pick'),
(1205603, 0, 1, 15, 20475, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Living Bomb'),
(1205603, 0, 2, 39, 4091002, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - looks at the bombed player for 800 ms'),
(1205604, 0, 0, 15, 19695, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Inferno'),
(1205604, 0, 1, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - Inferno is running (data 0 = 1)'),
(1205604, 0, 2, 15, 17507, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - rooted'),
(1205604, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no melee'),
(1205604, 0, 4, 39, 4091051, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - the nine ticks'),
(1205610, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - phase 0'),
(1205610, 0, 1, 14, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - unrooted'),
(1205610, 0, 2, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - his melee back'),
(1205610, 0, 3, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no Inferno (data 0 = 0)'),
(1205611, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Geddon - no Inferno (data 0 = 0)'),
(5764201, 0, 0, 15, 52722, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Arcane Rupture'),
(5764202, 0, 0, 15, 52723, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Arcane Barrage at a random player'),
(5764301, 0, 0, 15, 52722, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Image of Sorcerer-Thane - Arcane Rupture'),
(5764302, 0, 0, 15, 52723, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Image of Sorcerer-Thane - Arcane Barrage at a random player'),
(5764203, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764201, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - aggro yell'),
(5764204, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764204, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power yell'),
(5764204, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764204, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764204, 0, 3, 15, 52724, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52724'),
(5764204, 0, 4, 15, 52729, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52729'),
(5764204, 0, 5, 44, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the next stage'),
(5764204, 0, 6, 115, 5764210, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the runes lengthened in 7 s'),
(5764205, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764204, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power yell'),
(5764205, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764205, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764205, 0, 3, 15, 52724, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52724'),
(5764205, 0, 4, 15, 52729, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52729'),
(5764205, 0, 5, 44, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the next stage'),
(5764205, 0, 6, 115, 5764210, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the runes lengthened in 7 s'),
(5764206, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764204, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power yell'),
(5764206, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764206, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764206, 0, 3, 15, 52724, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52724'),
(5764206, 0, 4, 15, 52729, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52729'),
(5764206, 0, 5, 44, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the next stage'),
(5764206, 0, 6, 115, 5764210, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the runes lengthened in 7 s'),
(5764207, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764204, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power yell'),
(5764207, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764207, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764207, 0, 3, 15, 52724, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52724'),
(5764207, 0, 4, 15, 52729, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Power 52729'),
(5764207, 0, 5, 44, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the next stage'),
(5764207, 0, 6, 115, 5764210, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the runes lengthened in 7 s'),
(5764210, 0, 0, 123, 52724, 1, 0, 0, 0, 0, 0, 0, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 2 s longer'),
(5764210, 0, 1, 123, 52729, 1, 0, 0, 0, 0, 0, 0, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 2 s longer'),
(5764220, 0, 0, 15, 52725, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Detonation'),
(5764220, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764205, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Detonation yell'),
(5764220, 0, 2, 0, 3, 0, 0, 0, 0, 0, 0, 0, 5764208, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Detonation raid message'),
(5764220, 0, 3, 44, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the other rune is next'),
(5764221, 0, 0, 15, 52726, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Rune of Combustion'),
(5764221, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764206, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Combustion yell'),
(5764221, 0, 2, 0, 3, 0, 0, 0, 0, 0, 0, 0, 5764207, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Combustion raid message'),
(5764221, 0, 3, 44, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the other rune is next'),
(5764230, 0, 0, 15, 52727, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Mirror Image'),
(5764230, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764203, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - Mirror Image yell'),
(5764230, 0, 2, 10, 57643, 0, 0, 0, 0, 0, 0, 0, 262144, 4091060, 4, 5, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - his image, at his spot, at a random player'),
(5764240, 0, 0, 68, 4091061, 2, 57643, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - his image gone'),
(5764240, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764240, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764240, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 5764202, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - death yell'),
(5764241, 0, 0, 68, 4091061, 2, 57643, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - his image gone'),
(5764241, 0, 1, 123, 52724, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52724 gone'),
(5764241, 0, 2, 123, 52729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - the Rune of Power 52729 gone'),
(5764241, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sorcerer-Thane Thaurissan - stage 0'),
(6502001, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - the zone into the fight'),
(6502001, 0, 1, 124, 1, 31, 0, 0, 65021, 100, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - its health one with the other'),
(6502001, 0, 2, 68, 4091062, 2, 65021, 100, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - the other, if it is free, at the aggressor'),
(6502101, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - the zone into the fight'),
(6502101, 0, 1, 124, 1, 31, 0, 0, 65020, 100, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - its health one with the other'),
(6502101, 0, 2, 68, 4091062, 2, 65020, 100, 0, 0, 0, 0, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - the other, if it is free, at the aggressor');

INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4091001, 0, 0, 120, 0, 0, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Magmadar - back at his victim'),
(4091002, 0, 0, 120, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Magmadar - at the player his bomb flies to'),
(4091002, 0, 1, 113, 4091001, 800, 800, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Magmadar - back at his victim in 800 ms'),
(4090001, 0, 0, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Shazzrah - every threat wiped'),
(4090001, 0, 1, 6, 409, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - at the player'),
(4090001, 0, 2, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shazzrah - at the player'),
(1209810, 1, 0, 15, 19779, 0, 0, 0, 45, 19779, 17, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulfuron Harbinger - Inspire on a friend lacking it'),
(1209910, 0, 0, 15, 23492, 32, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 9028005, 'Firesworn - Separation Anxiety, at itself'),
(4090002, 0, 0, 71, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - back'),
(4090003, 0, 0, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - dies with Golemagg'),
(4091003, 0, 0, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - whole again'),
(4091003, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Core Rager - the heal is done (data 0 = 0)'),
(4091004, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (1 of 6)'),
(4091004, 0, 1, 113, 4091005, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091005, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (2 of 6)'),
(4091005, 0, 1, 113, 4091006, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091006, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (3 of 6)'),
(4091006, 0, 1, 113, 4091007, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091007, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (4 of 6)'),
(4091007, 0, 1, 113, 4091008, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091008, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (5 of 6)'),
(4091008, 0, 1, 113, 4091009, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091009, 0, 0, 15, 19637, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Firewalker - Fire Blossom at a random attacker (6 of 6)'),
(4090004, 0, 0, 113, 4091004, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Firewalker - the first blossom 1000 ms on'),
(4090005, 10, 0, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - whole again'),
(4090005, 10, 1, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - up'),
(4090005, 10, 2, 4, 143, 32, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - alive'),
(4090005, 10, 3, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - moves again'),
(4090005, 10, 4, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - strikes again'),
(4090005, 10, 5, 15, 19823, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - reignites'),
(4090005, 10, 6, 0, 2, 0, 0, 0, 0, 0, 0, 16, 409102, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - "Core Hound reignites from the heat of another Core Hound!"'),
(4090005, 10, 7, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409408, 'Core Hound - not feigning (data 0 = 0)'),
(4090005, 10, 8, 48, 100, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409409, 'Core Hound - none near: dead'),
(4090005, 11, 9, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409409, 'Core Hound - none near: no corpse (D18)'),
(4090006, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19364 (phase 1)'),
(4090007, 0, 0, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19365 (phase 2)'),
(4090008, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19366 (phase 3)'),
(4090009, 0, 0, 44, 4, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19367 (phase 4)'),
(4090010, 0, 0, 44, 5, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19369 (phase 5)'),
(4090011, 0, 0, 44, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - its breath 19372 (phase 6)'),
(4090012, 0, 0, 39, 4090006, 4090007, 4090008, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - one of three breaths (1 of 2)'),
(4090013, 0, 0, 39, 4090009, 4090010, 4090011, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ancient Core Hound - one of three breaths (2 of 2)'),
(4090015, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incendic Egg - gone'),
(4090016, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 16, 409301, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - "The runes of warding have been destroyed!"'),
(4091010, 0, 0, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune - the last: Majordomo Executus called as the grid loads'),
(4091010, 0, 1, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune - Majordomo called (23 = 3)'),
(4091011, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo''s side - at the aggressor'),
(4090017, 0, 0, 101, 5, 131072, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker Elite - immune to polymorph'),
(4090018, 0, 0, 101, 5, 4096, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker Healer - immune to stun'),
(4090019, 0, 0, 10, 11664, 0, 0, 0, 0, 0, 0, 16, 0, 4090017, -1, 7, 737.945, -1156.48, -118.945, 4.46804, 409343, 'Majordomo Executus - his elite (1 of 8)'),
(4090019, 0, 1, 10, 11664, 0, 0, 0, 0, 0, 0, 16, 0, 4090017, -1, 7, 752.52, -1191.02, -118.218, 2.49582, 409343, 'Majordomo Executus - his elite (2 of 8)'),
(4090019, 0, 2, 10, 11664, 0, 0, 0, 0, 0, 0, 16, 0, 4090017, -1, 7, 752.953, -1163.94, -118.869, 3.7001, 409343, 'Majordomo Executus - his elite (3 of 8)'),
(4090019, 0, 3, 10, 11664, 0, 0, 0, 0, 0, 0, 16, 0, 4090017, -1, 7, 738.814, -1197.4, -118.018, 1.8326, 409343, 'Majordomo Executus - his elite (4 of 8)'),
(4090019, 0, 4, 10, 11663, 0, 0, 0, 0, 0, 0, 16, 0, 4090018, -1, 7, 746.939, -1194.87, -118.016, 2.21657, 409343, 'Majordomo Executus - his healer (5 of 8)'),
(4090019, 0, 5, 10, 11663, 0, 0, 0, 0, 0, 0, 16, 0, 4090018, -1, 7, 747.132, -1158.87, -118.897, 4.03171, 409343, 'Majordomo Executus - his healer (6 of 8)'),
(4090019, 0, 6, 10, 11663, 0, 0, 0, 0, 0, 0, 16, 0, 4090018, -1, 7, 757.116, -1170.12, -118.793, 3.40339, 409343, 'Majordomo Executus - his healer (7 of 8)'),
(4090019, 0, 7, 10, 11663, 0, 0, 0, 0, 0, 0, 16, 0, 4090018, -1, 7, 755.91, -1184.46, -118.449, 2.80998, 409343, 'Majordomo Executus - his healer (8 of 8)'),
(4090020, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker - gone as Majordomo resets'),
(4090021, 0, 0, 101, 5, 131072, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Flamewaker - immune to polymorph'),
(4090021, 0, 1, 101, 5, 4096, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Flamewaker - immune to stun'),
(4090021, 0, 2, 14, 5, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker - no longer confused (every MOD_CONFUSE aura)'),
(4090022, 0, 0, 94, 100, 1, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Flamewaker - the last: mana whole'),
(4090022, 0, 1, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Flamewaker - the last: health whole'),
(4090023, 0, 0, 15, 20619, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Magic Reflection'),
(4090024, 0, 0, 15, 21075, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Damage Shield'),
(4091012, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.1428571428571428, 0, 1000, 'Flamewaker - 7 left: damage x (1 + 1/7) (D35)'),
(4091013, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.1666666666666667, 0, 1000, 'Flamewaker - 6 left: damage x (1 + 1/6) (D35)'),
(4091014, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.2, 0, 1000, 'Flamewaker - 5 left: damage x (1 + 1/5) (D35)'),
(4091015, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.25, 0, 1000, 'Flamewaker - 4 left: damage x (1 + 1/4) (D35)'),
(4091016, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.3333333333333333, 0, 1000, 'Flamewaker - 3 left: damage x (1 + 1/3) (D35)'),
(4091017, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 1.5, 0, 1000, 'Flamewaker - 2 left: damage x (1 + 1/2) (D35)'),
(4091018, 0, 0, 109, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 0.0, 0, 2.0, 0, 1000, 'Flamewaker - 1 left: damage x (1 + 1/1) (D35)'),
(4090025, 0, 0, 4, 147, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - gossip'),
(4090025, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - friendly'),
(4090025, 0, 2, 94, 35, 6, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 35 health at most'),
(4090025, 0, 3, 94, 35, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - 35 health'),
(4090026, 28, 0, 10, 12018, 7200000, 0, 0, 0, 0, 0, 16, 0, 4090025, -1, 3, 847.103, -816.153, -229.775, 4.344, 0, 'Majordomo Executus - himself again, in Ragnaros''s lair, for two hours'),
(4090026, 28, 1, 15, 19484, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - teleport visual'),
(4090026, 28, 2, 18, 1000, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - gone 1 s on'),
(4090027, 0, 0, 4, 46, 514, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - rising (unit flags: spawning, immune to creatures)'),
(4090027, 0, 1, 15, 20568, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Ragnaros Emerge'),
(4091019, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 16, 2, 0, 0, 0, 839.1729, -811.2748, -229.5895, 0, 0, 'Majordomo Executus - to the summoning (point 1)'),
(4091019, 0, 1, 76, 178108, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 842.237488, -833.683105, -231.916498, 3.0, 0, 'Majordomo Executus - the lava splash'),
(4091019, 0, 2, 15, 19774, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Summon Ragnaros'),
(4091019, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 16, 409110, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the summoning begins'),
(4091019, 0, 4, 113, 4091020, 15015, 15015, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 15015 ms on'),
(4091020, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 409111, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - Ragnaros called'),
(4091020, 0, 1, 113, 4091021, 7007, 7007, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 7007 ms on'),
(4091021, 0, 0, 10, 11502, 7200000, 0, 0, 0, 0, 0, 20, 0, 4090027, -1, 3, 842.237488, -833.683105, -231.916498, 2.1025, 0, 'Majordomo Executus - Ragnaros, facing him'),
(4091021, 0, 1, 35, 0, 0, 0, 0, 11502, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - at Ragnaros (D33)'),
(4091021, 0, 2, 113, 4091022, 6006, 6006, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 6006 ms on'),
(4091022, 0, 0, 0, 1, 0, 0, 0, 11502, 100, 8, 22, 409108, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - "TOO SOON! YOU HAVE AWAKENED ME TOO SOON, EXECUTUS!"'),
(4091022, 0, 1, 1, 15, 0, 0, 0, 11502, 100, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - roar'),
(4091022, 0, 2, 113, 4091023, 13013, 13013, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 13013 ms on'),
(4091023, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 409112, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - his excuse'),
(4091023, 0, 1, 113, 4091024, 8008, 8008, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 8008 ms on'),
(4091024, 0, 0, 120, 1, 0, 0, 0, 11502, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Majordomo in his target frame, no turn (D32)'),
(4091024, 0, 1, 0, 1, 0, 0, 0, 11502, 100, 8, 22, 409109, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his answer to Majordomo'),
(4091024, 0, 2, 1, 15, 0, 0, 0, 11502, 100, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - roar'),
(4091024, 0, 3, 113, 4091025, 15015, 15015, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 15015 ms on'),
(4091025, 0, 0, 15, 19773, 0, 0, 0, 11502, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Elemental Fire at Majordomo'),
(4090028, 0, 0, 113, 4091019, 6006, 6006, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - tick 6, 6 ticks on'),
(4091027, 0, 0, 4, 46, 4294440959, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - engages the raid (every unit flag cleared but the combat ones)'),
(4091027, 0, 1, 114, 3, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - up (data 3 = 0)'),
(4091027, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - the fight (phase 0)'),
(4091027, 0, 3, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - his melee on'),
(4091026, 0, 0, 1, 15, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - roar'),
(4091026, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 409113, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - his arrival yell'),
(4091026, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the zone into the fight'),
(4091026, 0, 3, 113, 4091027, 3000, 3000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 3000 ms on'),
(4091028, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 409117, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - Might: his hand yell'),
(4091029, 0, 0, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 848.740356, -816.103455, -229.74327, 2.615287, 0, 'Ragnaros - a Son of Flame, at a random player (1 of 8)'),
(4091029, 0, 1, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 852.560791, -849.861511, -228.560974, 2.836073, 0, 'Ragnaros - a Son of Flame, at a random player (2 of 8)'),
(4091029, 0, 2, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 808.710632, -852.845764, -227.914963, 0.964207, 0, 'Ragnaros - a Son of Flame, at a random player (3 of 8)'),
(4091029, 0, 3, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 786.597107, -821.132874, -226.350128, 0.949377, 0, 'Ragnaros - a Son of Flame, at a random player (4 of 8)'),
(4091029, 0, 4, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 796.219116, -800.948059, -226.010361, 0.560603, 0, 'Ragnaros - a Son of Flame, at a random player (5 of 8)'),
(4091029, 0, 5, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 821.602539, -782.744109, -226.023575, 6.15744, 0, 'Ragnaros - a Son of Flame, at a random player (6 of 8)'),
(4091029, 0, 6, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 844.924744, -769.453735, -225.521698, 4.4539958, 0, 'Ragnaros - a Son of Flame, at a random player (7 of 8)'),
(4091029, 0, 7, 10, 12143, 10000, 0, 0, 0, 0, 0, 16, 0, 0, 4, 4, 839.823364, -810.869385, -229.683182, 4.693108, 0, 'Ragnaros - a Son of Flame, at a random player (8 of 8)'),
(4091029, 0, 8, 114, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the sons are out: the early emerge opens (data 2 = 0)'),
(4091030, 0, 0, 2, 148, 373, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - the submerge visual: submerged (emote state 373)'),
(4091031, 0, 0, 10, 21000, 95000, 0, 0, 0, 0, 0, 16, 262144, 4091030, -1, 3, 0, 0, 0, 0, 531312, 'Ragnaros - the submerge visual (flames and sound) where he sinks'),
(4091031, 0, 1, 103, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531312, 'Ragnaros - hidden, held (no target, no spells, no swing; his rules still run)'),
(4091031, 0, 2, 22, 35, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531312, 'Ragnaros - friendly to all while hidden'),
(4091031, 0, 3, 114, 3, 2, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 531312, 'Ragnaros - hidden (data 3 = 2)'),
(4091032, 0, 0, 114, 2, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - 88.5 s into the submerge: the early emerge is shut (data 2 = 1)'),
(4091033, 0, 0, 113, 4091031, 1500, 1500, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - hides 1.5 s after the submerge cast'),
(4091033, 0, 1, 113, 4091032, 88500, 88500, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 88500 ms on'),
(4091034, 0, 0, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - his melee back'),
(4091034, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - the fight (phase 0)'),
(4091035, 0, 0, 113, 4091034, 2900, 2900, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - fighting again 2.9 s after the emerge cast'),
(4091036, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 812.0, -821.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 1 of 9, any facing'),
(4091037, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 832.0, -798.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 2 of 9, any facing'),
(4091038, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 820.0, -745.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 3 of 9, any facing'),
(4091039, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 865.0, -807.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 4 of 9, any facing'),
(4091040, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 894.0, -792.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 5 of 9, any facing'),
(4091041, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 874.0, -839.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 6 of 9, any facing'),
(4091042, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 862.0, -869.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 7 of 9, any facing'),
(4091043, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 827.0, -873.0, -231.3, 3.1415927, 0, 'Ragnaros - a lava burst at point 8 of 9, any facing'),
(4091044, 0, 0, 76, 178088, 0, 12, 1, 0, 0, 0, 16, 0, 0, 0, 0, 760.0, -827.0, -232.0, 3.1415927, 0, 'Ragnaros - a lava burst at point 9 of 9, any facing'),
(4091045, 0, 0, 39, 4091036, 4091037, 4091038, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - one of three lava bursts (1 of 3)'),
(4091046, 0, 0, 39, 4091039, 4091040, 4091041, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - one of three lava bursts (2 of 3)'),
(4091047, 0, 0, 39, 4091042, 4091043, 4091044, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ragnaros - one of three lava bursts (3 of 3)'),
(4091048, 0, 0, 39, 4091045, 4091046, 4091047, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - lava burst 3 of 3, one of nine points'),
(4091049, 0, 0, 39, 4091045, 4091046, 4091047, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - lava burst 2 of 3, one of nine points'),
(4091049, 0, 1, 113, 4091048, 2000, 4000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - the third burst 2-4 s on'),
(4091050, 0, 0, 39, 4091045, 4091046, 4091047, 0, 0, 0, 0, 1040, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - lava burst 1 of 3, one of nine points'),
(4091050, 0, 1, 113, 4091049, 2000, 4000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Ragnaros - the second burst 2-4 s on'),
(4091051, 0, 0, 15, 19698, 2, 2, 500, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 1 of 9 (500)'),
(4091051, 0, 1, 113, 4091052, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091052, 0, 0, 15, 19698, 2, 2, 500, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 2 of 9 (500)'),
(4091052, 0, 1, 113, 4091053, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091053, 0, 0, 15, 19698, 2, 2, 1000, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 3 of 9 (1000)'),
(4091053, 0, 1, 113, 4091054, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091054, 0, 0, 15, 19698, 2, 2, 1000, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 4 of 9 (1000)'),
(4091054, 0, 1, 113, 4091055, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091055, 0, 0, 15, 19698, 2, 2, 1500, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 5 of 9 (1500)'),
(4091055, 0, 1, 113, 4091056, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091056, 0, 0, 15, 19698, 2, 2, 1500, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 6 of 9 (1500)'),
(4091056, 0, 1, 113, 4091057, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091057, 0, 0, 15, 19698, 2, 2, 2000, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 7 of 9 (2000)'),
(4091057, 0, 1, 113, 4091058, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091058, 0, 0, 15, 19698, 2, 2, 2000, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 8 of 9 (2000)'),
(4091058, 0, 1, 113, 4091059, 1000, 1000, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next link, 1000 ms on'),
(4091059, 0, 0, 15, 19698, 2, 2, 2500, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno tick 9 of 9 (2500)'),
(4091059, 0, 1, 14, 17507, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - unrooted'),
(4091059, 0, 2, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - his melee back'),
(4091059, 0, 3, 114, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 409407, 'Baron Geddon - Inferno is over (data 0 = 0)'),
(4091060, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Image of Sorcerer-Thane - the zone into the fight'),
(4091061, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Image of Sorcerer-Thane - gone'),
(4091062, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - at the aggressor'),
(4091062, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twin golem - the zone into the fight');

DELETE FROM `gameobject_scripts` WHERE `id` IN (232212, 232213, 232214, 232215, 232216, 232217, 232218);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(232212, 0, 0, 37, 16, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Koro (Sulfuron) - doused (16 = 3)'),
(232212, 0, 1, 81, 43157, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Koro (Sulfuron) - its circle gone'),
(232212, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Koro (Sulfuron) - the last: Majordomo Executus called'),
(232212, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Koro (Sulfuron) - Majordomo called (23 = 3)'),
(232213, 0, 0, 37, 17, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Zeth (Geddon) - doused (17 = 3)'),
(232213, 0, 1, 81, 43158, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Zeth (Geddon) - its circle gone'),
(232213, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Zeth (Geddon) - the last: Majordomo Executus called'),
(232213, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Zeth (Geddon) - Majordomo called (23 = 3)'),
(232216, 0, 0, 37, 18, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Mazj (Shazzrah) - doused (18 = 3)'),
(232216, 0, 1, 81, 43159, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Mazj (Shazzrah) - its circle gone'),
(232216, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Mazj (Shazzrah) - the last: Majordomo Executus called'),
(232216, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Mazj (Shazzrah) - Majordomo called (23 = 3)'),
(232215, 0, 0, 37, 19, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Theri (Golemagg) - doused (19 = 3)'),
(232215, 0, 1, 81, 43160, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Theri (Golemagg) - its circle gone'),
(232215, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Theri (Golemagg) - the last: Majordomo Executus called'),
(232215, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Theri (Golemagg) - Majordomo called (23 = 3)'),
(232217, 0, 0, 37, 20, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Blaz (Garr) - doused (20 = 3)'),
(232217, 0, 1, 81, 43165, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Blaz (Garr) - its circle gone'),
(232217, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Blaz (Garr) - the last: Majordomo Executus called'),
(232217, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Blaz (Garr) - Majordomo called (23 = 3)'),
(232214, 0, 0, 37, 21, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Kress (Magmadar) - doused (21 = 3)'),
(232214, 0, 1, 81, 43161, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Kress (Magmadar) - its circle gone'),
(232214, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Kress (Magmadar) - the last: Majordomo Executus called'),
(232214, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Kress (Magmadar) - Majordomo called (23 = 3)'),
(232218, 0, 0, 37, 22, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Mohn (Gehennas) - doused (22 = 3)'),
(232218, 0, 1, 81, 43163, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Rune of Mohn (Gehennas) - its circle gone'),
(232218, 0, 2, 10, 12018, 7200000, 1, 200, 0, 0, 0, 16, 4, 4090016, -1, 8, 758.089, -1176.71, -118.64, 3.12414, 10409333, 'Rune of Mohn (Gehennas) - the last: Majordomo Executus called'),
(232218, 0, 3, 37, 23, 3, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10409333, 'Rune of Mohn (Gehennas) - Majordomo called (23 = 3)');

DELETE FROM `gossip_scripts` WHERE `id` IN (1201800);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1201800, 0, 0, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - gossip off'),
(1201800, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7649, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - "Very well, $n."'),
(1201800, 0, 2, 39, 4090028, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Majordomo Executus - the summoning');

DELETE FROM `gameobject_requirement` WHERE `guid` = 232212;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232212, 0, 56677);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232213;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232213, 0, 56655);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232216;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232216, 0, 56608);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232215;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232215, 0, 56684);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232217;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232217, 0, 56609);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232214;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232214, 0, 56683);

DELETE FROM `gameobject_requirement` WHERE `guid` = 232218;
INSERT INTO `gameobject_requirement`
(`guid`, `reqType`, `reqGuid`)
VALUES
(232218, 0, 56737);

DELETE FROM `gossip_menu` WHERE `entry` = 1201800 AND `text_id` = 4995;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1201800, 4995, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 1201801 AND `text_id` = 5011;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1201801, 5011, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 1201802 AND `text_id` = 5012;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1201802, 5012, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1201800 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1201800, 0, 0, 'Tell me more.', 7646, 1, 1, 1201801, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1201801 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1201801, 0, 0, 'What else do you have to say?', 7673, 1, 1, 1201802, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1201802 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1201802, 0, 0, 'You challenged us and we have come. Where is this master you speak of?', 7675, 1, 1, -1, 0, 1201800, 0, 0, NULL, 0, 0);

UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56720;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56721;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56727;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56728;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56733;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56734;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56735;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56736;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56749;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56777;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56778;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56779;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56780;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56784;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56785;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56786;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56787;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56788;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56790;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56791;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56796;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 56800;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 56801;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91256;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91272;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 91273;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91274;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91275;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 91276;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91280;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 91281;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 91282;
UPDATE `creature` SET `id2` = 11668 WHERE `guid` = 91283;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91284;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91285;
UPDATE `creature` SET `id2` = 11665 WHERE `guid` = 91293;
UPDATE `spell_template` SET `maxAffectedTargets` = 1 WHERE `entry` = 42036;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232212 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43157 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232213 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43158 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232216 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43159 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232215 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43160 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232217 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43165 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232214 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43161 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 232218 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 43163 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(232212, 0, 409316, 1, 0, 0, 0, 4091010, 'Rune of Koro (Sulfuron): doused as it loads (16 = 3), the call to Majordomo'),
(43157, 0, 409316, -1, 0, 0, 1, 0, 'Circle of Koro (Sulfuron): gone as it loads (16 = 3)'),
(232213, 0, 409317, 1, 0, 0, 0, 4091010, 'Rune of Zeth (Geddon): doused as it loads (17 = 3), the call to Majordomo'),
(43158, 0, 409317, -1, 0, 0, 1, 0, 'Circle of Zeth (Geddon): gone as it loads (17 = 3)'),
(232216, 0, 409318, 1, 0, 0, 0, 4091010, 'Rune of Mazj (Shazzrah): doused as it loads (18 = 3), the call to Majordomo'),
(43159, 0, 409318, -1, 0, 0, 1, 0, 'Circle of Mazj (Shazzrah): gone as it loads (18 = 3)'),
(232215, 0, 409319, 1, 0, 0, 0, 4091010, 'Rune of Theri (Golemagg): doused as it loads (19 = 3), the call to Majordomo'),
(43160, 0, 409319, -1, 0, 0, 1, 0, 'Circle of Theri (Golemagg): gone as it loads (19 = 3)'),
(232217, 0, 409320, 1, 0, 0, 0, 4091010, 'Rune of Blaz (Garr): doused as it loads (20 = 3), the call to Majordomo'),
(43165, 0, 409320, -1, 0, 0, 1, 0, 'Circle of Blaz (Garr): gone as it loads (20 = 3)'),
(232214, 0, 409321, 1, 0, 0, 0, 4091010, 'Rune of Kress (Magmadar): doused as it loads (21 = 3), the call to Majordomo'),
(43161, 0, 409321, -1, 0, 0, 1, 0, 'Circle of Kress (Magmadar): gone as it loads (21 = 3)'),
(232218, 0, 409322, 1, 0, 0, 0, 4091010, 'Rune of Mohn (Gehennas): doused as it loads (22 = 3), the call to Majordomo'),
(43163, 0, 409322, -1, 0, 0, 1, 0, 'Circle of Mohn (Gehennas): gone as it loads (22 = 3)');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 16;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 17;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 18;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 19;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 20;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 21;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 22;
DELETE FROM `instance_data_slot` WHERE `map` = 409 AND `slot` = 23;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(409, 0, 19, 'TYPE_SULFURON'),
(409, 1, 19, 'TYPE_GEDDON'),
(409, 2, 19, 'TYPE_SHAZZRAH'),
(409, 3, 19, 'TYPE_GOLEMAGG'),
(409, 4, 19, 'TYPE_GARR'),
(409, 5, 19, 'TYPE_MAGMADAR'),
(409, 6, 19, 'TYPE_GEHENNAS'),
(409, 7, 19, 'TYPE_LUCIFRON'),
(409, 8, 19, 'TYPE_MAJORDOMO'),
(409, 9, 19, 'TYPE_RAGNAROS'),
(409, 16, 16, 'TypeRuneActive0'),
(409, 17, 16, 'TypeRuneActive1'),
(409, 18, 16, 'TypeRuneActive2'),
(409, 19, 16, 'TypeRuneActive3'),
(409, 20, 16, 'TypeRuneActive4'),
(409, 21, 16, 'TypeRuneActive5'),
(409, 22, 16, 'TypeRuneActive6'),
(409, 23, 4, 'TypeDomoSpawn');

