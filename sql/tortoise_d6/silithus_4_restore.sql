-- 2026-11-16 Silithus: puts back what silithus_4_as_rows.sql changed for the module's C++ (ai_name of 15612, 15613, 15615,
-- 15616 and 15620, Krug's gossip menu, the CompleteScript of quest 8743, the RequiredCondition of quest 8732, the own
-- rows).

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15612 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `gossip_menu_id` = 0 WHERE `entry` = 15612 AND `gossip_menu_id` = 5501810;
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15613 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15615 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15616 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15620 AND `ai_name` = 'EventAI';
UPDATE `quest_template` SET `CompleteScript` = 0 WHERE `entry` = 8743 AND `CompleteScript` = 8743;
UPDATE `quest_template` SET `RequiredCondition` = 0 WHERE `entry` = 8732 AND `RequiredCondition` = 5501891;
DELETE FROM `generic_scripts` WHERE `id` IN (5501813, 5501814, 5501815, 5501816, 5501817, 5501818, 5501819, 5501820);
DELETE FROM `creature_ai_events` WHERE `id` IN (5501821, 5501822, 5501823, 5501824, 5501825, 5501826, 5501827, 5501828, 5501829, 5501830, 5501831, 5501832, 5501833, 5501834, 5501835, 5501836, 5501837, 5501838, 5501839, 5501840, 5501841, 5501842, 5501843, 5501844, 5501845, 5501846, 5501847, 5501848, 5501849, 5501850, 5501851, 5501852, 5501853);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (5501821, 5501822, 5501823, 5501824, 5501825, 5501826, 5501827, 5501828, 5501829, 5501830, 5501831, 5501832, 5501833, 5501834, 5501835, 5501836, 5501837, 5501838, 5501839, 5501840, 5501841, 5501842, 5501843, 5501844, 5501845, 5501846, 5501847, 5501848, 5501849, 5501850, 5501851, 5501852, 5501853);
DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5501810, 5501811);
DELETE FROM `gossip_menu` WHERE `entry` IN (5501810, 5501811);
DELETE FROM `gossip_scripts` WHERE `id` IN (5501812);
DELETE FROM `quest_end_scripts` WHERE `id` IN (8743);
DELETE FROM `broadcast_text` WHERE `entry` IN (5501801, 5501802, 5501803, 5501804, 5501805, 5501806, 5501807, 5501808, 5501809);
DELETE FROM `conditions` WHERE `condition_entry` IN (5501854, 5501855, 5501856, 5501857, 5501858, 5501859, 5501860, 5501861, 5501862, 5501863, 5501864, 5501865, 5501866, 5501867, 5501868, 5501869, 5501870, 5501871, 5501872, 5501873, 5501874, 5501875, 5501876, 5501877, 5501878, 5501879, 5501880, 5501881, 5501882, 5501883, 5501884, 5501885, 5501886, 5501887, 5501888, 5501889, 5501890, 5501891);
