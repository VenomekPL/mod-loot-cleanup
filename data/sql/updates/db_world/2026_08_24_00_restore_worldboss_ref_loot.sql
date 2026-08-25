-- Restore world-boss reference-loot pointers deleted by grey/white cleanup.
-- Those scripts joined creature_loot_template.Item to item_template.entry.
-- For Reference > 0 rows, Item is only a unique key (often equal to the
-- reference table id). 34002–34008 collide with white masks / grey NPC-equip
-- items, so the epic tables were unlinked while the tables themselves survived.
--
-- 34002 = shared world-drop rares
-- 34003 = leftover green world-drop set (still stock after the gem-sack split)
-- 34004 = Azuregos uniques
-- 34005–34008 = Lethon / Emeriss / Taerar / Ysondre uniques

DELETE FROM `creature_loot_template`
WHERE (`Entry`, `Item`) IN (
  (6109, 34002), (6109, 34003), (6109, 34004),
  (14887, 34002), (14887, 34003), (14887, 34008),
  (14888, 34002), (14888, 34003), (14888, 34005),
  (14889, 34002), (14889, 34003), (14889, 34006),
  (14890, 34002), (14890, 34003), (14890, 34007),
  (15114, 34003)
);

INSERT INTO `creature_loot_template`
(`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
VALUES
(6109, 34002, 34002, 100, 0, 1, 0, 3, 3, 'Azuregos - (ReferenceTable)'),
(6109, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Azuregos - (ReferenceTable)'),
(6109, 34004, 34004, 100, 0, 1, 0, 2, 2, 'Azuregos - (ReferenceTable)'),
(14887, 34002, 34002, 100, 0, 1, 0, 2, 2, 'Ysondre - (ReferenceTable)'),
(14887, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Ysondre - (ReferenceTable)'),
(14887, 34008, 34008, 100, 0, 1, 0, 2, 2, 'Ysondre - (ReferenceTable)'),
(14888, 34002, 34002, 100, 0, 1, 0, 2, 2, 'Lethon - (ReferenceTable)'),
(14888, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Lethon - (ReferenceTable)'),
(14888, 34005, 34005, 100, 0, 1, 0, 2, 2, 'Lethon - (ReferenceTable)'),
(14889, 34002, 34002, 100, 0, 1, 0, 2, 2, 'Emeriss - (ReferenceTable)'),
(14889, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Emeriss - (ReferenceTable)'),
(14889, 34006, 34006, 100, 0, 1, 0, 2, 2, 'Emeriss - (ReferenceTable)'),
(14890, 34002, 34002, 100, 0, 1, 0, 2, 2, 'Taerar - (ReferenceTable)'),
(14890, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Taerar - (ReferenceTable)'),
(14890, 34007, 34007, 100, 0, 1, 0, 2, 2, 'Taerar - (ReferenceTable)'),
(15114, 34003, 34003, 100, 0, 1, 0, 1, 1, 'Gahz\'ranka - (ReferenceTable)');
