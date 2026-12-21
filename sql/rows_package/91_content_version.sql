-- 91: the version of this rows package. mod-tortoise-db-scripts reads it at start-up (kContentVersion in McmTwTranslate.cpp) and
-- reports a mismatch; `numbering_version` is the id numbering the rows are written in (mcm_import_state, 90_state.sql of the module).
-- Raise `version` when a change of the package needs a module that understands it, and the module's constant with it.
CREATE TABLE IF NOT EXISTS `mcm_content_version` (`package` varchar(32) NOT NULL, `version` int(10) unsigned NOT NULL, `numbering_version` int(10) unsigned NOT NULL, PRIMARY KEY (`package`)) ENGINE=InnoDB DEFAULT CHARSET=utf8;
REPLACE INTO `mcm_content_version` (`package`,`version`,`numbering_version`) VALUES ('rows',1,1);
