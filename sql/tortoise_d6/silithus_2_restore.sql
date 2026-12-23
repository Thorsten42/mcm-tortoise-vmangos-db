-- 2026-11-16 Silithus: puts back what silithus_2_as_rows.sql changed for the module's C++ (ai_name and gossip menu of 14536,
-- the wind stone options' scripts, the own rows). The two traps stay.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 14536 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `gossip_menu_id` = 0 WHERE `entry` = 14536 AND `gossip_menu_id` = 5501563;
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 14761 AND `ai_name` IN ('EventAI', 'CreatureEventAI');
UPDATE `creature_template` SET `ai_name` = '', `regeneration` = 3 WHERE `entry` = 14862 AND `ai_name` = 'EventAI' AND `regeneration` = 1;
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 15381 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` IN (15378, 15379, 15380, 15382) AND `ai_name` = 'EventAI';
UPDATE `quest_template` SET `StartScript` = 0 WHERE `entry` = 8519 AND `StartScript` = 8519;
UPDATE `creature_ai_scripts` SET `datalong2` = 2 WHERE `id` = 9026012 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 23279 AND `datalong2` = 16386;
UPDATE `gossip_menu_option` SET `action_script_id` = 654001 WHERE `menu_id` = 6540 AND `id` = 0 AND `action_script_id` = 5501516;
UPDATE `gossip_menu_option` SET `action_script_id` = 654002 WHERE `menu_id` = 6540 AND `id` = 1 AND `action_script_id` = 5501519;
UPDATE `gossip_menu_option` SET `action_script_id` = 654003 WHERE `menu_id` = 6540 AND `id` = 2 AND `action_script_id` = 5501522;
UPDATE `gossip_menu_option` SET `action_script_id` = 654004 WHERE `menu_id` = 6540 AND `id` = 3 AND `action_script_id` = 5501525;
UPDATE `gossip_menu_option` SET `action_script_id` = 654005 WHERE `menu_id` = 6540 AND `id` = 4 AND `action_script_id` = 5501528;
UPDATE `gossip_menu_option` SET `action_script_id` = 654201 WHERE `menu_id` = 6542 AND `id` = 0 AND `action_script_id` = 5501533;
UPDATE `gossip_menu_option` SET `action_script_id` = 654202 WHERE `menu_id` = 6542 AND `id` = 1 AND `action_script_id` = 5501536;
UPDATE `gossip_menu_option` SET `action_script_id` = 654203 WHERE `menu_id` = 6542 AND `id` = 2 AND `action_script_id` = 5501539;
UPDATE `gossip_menu_option` SET `action_script_id` = 654204 WHERE `menu_id` = 6542 AND `id` = 3 AND `action_script_id` = 5501542;
UPDATE `gossip_menu_option` SET `action_script_id` = 654205 WHERE `menu_id` = 6542 AND `id` = 4 AND `action_script_id` = 5501545;
UPDATE `gossip_menu_option` SET `action_script_id` = 654301 WHERE `menu_id` = 6543 AND `id` = 0 AND `action_script_id` = 5501548;
UPDATE `gossip_menu_option` SET `action_script_id` = 654302 WHERE `menu_id` = 6543 AND `id` = 1 AND `action_script_id` = 5501551;
UPDATE `gossip_menu_option` SET `action_script_id` = 654303 WHERE `menu_id` = 6543 AND `id` = 2 AND `action_script_id` = 5501554;
UPDATE `gossip_menu_option` SET `action_script_id` = 654304 WHERE `menu_id` = 6543 AND `id` = 3 AND `action_script_id` = 5501557;
UPDATE `gossip_menu_option` SET `action_script_id` = 654305 WHERE `menu_id` = 6543 AND `id` = 4 AND `action_script_id` = 5501560;
DELETE FROM `generic_scripts` WHERE `id` IN (5501338, 5501339, 5501340, 5501501, 5501502, 5501503, 5501504, 5501505, 5501506, 5501507, 5501508, 5501509, 5501510, 5501511, 5501512, 5501518, 5501521, 5501524, 5501527, 5501532, 5501535, 5501538, 5501541, 5501544, 5501547, 5501550, 5501553, 5501556, 5501559, 5501562, 5501594, 5501595, 5501596, 5501713, 5501714, 5501715, 5501716, 5501717, 5501718, 5501719, 5501720, 5501721, 5501722, 5501723, 5501724, 5501725, 5501726, 5501727, 5501728, 5501729, 5501730, 5501731, 5501732, 5501733, 5501734, 5501735, 5501736, 5501737);
DELETE FROM `creature_ai_events` WHERE `id` IN (5501488, 5501489, 5501490, 5501491, 5501492, 5501493, 5501581, 5501582, 5501583, 5501584, 5501585, 5501586, 5501587, 5501588, 5501589, 5501590, 5501591, 5501592, 5501593, 5501598, 5501599, 5501702, 5501703, 5501704, 5501705, 5501706, 5501707, 5501708, 5501709, 5501710, 5501711, 5501712);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (5501488, 5501489, 5501490, 5501491, 5501492, 5501493, 5501581, 5501582, 5501583, 5501584, 5501585, 5501586, 5501587, 5501588, 5501589, 5501590, 5501591, 5501592, 5501593, 5501598, 5501599, 5501702, 5501703, 5501704, 5501705, 5501706, 5501707, 5501708, 5501709, 5501710, 5501711, 5501712);
DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5501563);
DELETE FROM `gossip_menu` WHERE `entry` IN (5501563);
DELETE FROM `gossip_scripts` WHERE `id` IN (5501516, 5501519, 5501522, 5501525, 5501528, 5501533, 5501536, 5501539, 5501542, 5501545, 5501548, 5501551, 5501554, 5501557, 5501560, 5501564);
DELETE FROM `quest_start_scripts` WHERE `id` IN (8519);
DELETE FROM `conditions` WHERE `condition_entry` IN (5501368, 5501369, 5501370, 5501399, 5501487, 5501513, 5501514, 5501515, 5501517, 5501520, 5501523, 5501526, 5501531, 5501534, 5501537, 5501540, 5501543, 5501546, 5501549, 5501552, 5501555, 5501558, 5501561, 5501565, 5501566, 5501567, 5501568, 5501569, 5501570, 5501571, 5501572, 5501573, 5501574, 5501575, 5501576, 5501577, 5501578, 5501579, 5501580, 5501597, 5501701);
