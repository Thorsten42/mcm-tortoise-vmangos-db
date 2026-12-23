-- target: world
-- migration: 20261223174246_world
-- generated: 2026-12-23T16:42:46Z
-- files: creature_mana_tortoise.sql
-- ==============================================
-- FILE: creature_mana_tortoise.sql
-- ==============================================
-- 11 creature types have mana on TortoiseWoW and none here
-- TortoiseWoW takes a creature's mana from its template whatever the class
-- (`tw_x_creature_template`.`mana_max`). VMaNGOS computes it from the class, and
-- class 1 (warrior) has none: these 11 types of the 1.18.1 world showed no mana
-- bar, cast without a cost, and Mana Burn did nothing to them. The other 832
-- types from entry 45000 up that have mana on TortoiseWoW have it here already.
-- They become class 2, the class with mana whose other stats are closest to the
-- warrior's. The multipliers are recomputed from `creature_classlevelstats` for
-- the creature's level, so that it has TortoiseWoW's mana and the same health,
-- armor and melee damage as before (old multiplier x class 1 value / class 2
-- value). Ranged weapon damage comes out about 3% lower.
-- The same rule as Thorsten42/vmangos (tortoise-1181) commit 7cb1244a2.
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=3.98949, `mana_multiplier`=1.64580, `armor_multiplier`=1.40788, `damage_multiplier`=6.31409 WHERE `entry`=50088 AND `unit_class`=1; -- Echo of Gerastrasz, level 63, 4312 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=12.14209, `mana_multiplier`=4.64174, `armor_multiplier`=0.74852, `damage_multiplier`=10.54242 WHERE `entry`=60742 AND `unit_class`=1; -- Sanctum Dreamer, level 62, 11920 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=40.67994, `mana_multiplier`=9.57672, `armor_multiplier`=0.96404, `damage_multiplier`=16.50928 WHERE `entry`=60745 AND `unit_class`=1; -- Sanctum Wyrmkin, level 63, 25091 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=14.28545, `mana_multiplier`=15.49727, `armor_multiplier`=0.91095, `damage_multiplier`=6.27064 WHERE `entry`=62673 AND `unit_class`=1; -- Mergothid, level 40, 19883 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=4.12510, `mana_multiplier`=19.47040, `armor_multiplier`=1.46023, `damage_multiplier`=6.80266 WHERE `entry`=65117 AND `unit_class`=1; -- Echo of the Lich King, level 62, 50000 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=4.12510, `mana_multiplier`=19.47040, `armor_multiplier`=1.46023, `damage_multiplier`=6.80266 WHERE `entry`=65118 AND `unit_class`=1; -- Echo of Kael'thas Sunstrider, level 62, 50000 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=4.12510, `mana_multiplier`=19.47040, `armor_multiplier`=1.46023, `damage_multiplier`=6.80266 WHERE `entry`=65119 AND `unit_class`=1; -- Echo of Lady Vashj, level 62, 50000 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=27.49999, `mana_multiplier`=15.00000, `armor_multiplier`=6.44931, `damage_multiplier`=4.59226 WHERE `entry`=65137 AND `unit_class`=1; -- Tamaala Bloodhoof, level 60, 36510 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=112.61267, `mana_multiplier`=102.71159, `armor_multiplier`=1.25009, `damage_multiplier`=4.16189 WHERE `entry`=81265 AND `unit_class`=1; -- Antnormi, level 60, 250000 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=4.52286, `mana_multiplier`=1.83709, `armor_multiplier`=1.33721, `damage_multiplier`=1.45123 WHERE `entry`=91922 AND `unit_class`=1; -- Crypt Fearfeaster, level 61, 4567 mana
UPDATE `creature_template` SET `unit_class`=2, `health_multiplier`=1.35135, `mana_multiplier`=0.82169, `armor_multiplier`=1.01827, `damage_multiplier`=0.00978 WHERE `entry`=93116 AND `unit_class`=1; -- Defias Dark Wizard, level 60, 2000 mana

