-- Remove white-quality vendor trash from loot tables:
--   * weapons and armor (equippable junk)
--   * food and drink (consumable subclass 5)
-- Keeps white trade goods (cloth, ore, leather, etc.), reagents, recipes, quest items.
-- Quest-required loot rows are preserved. Grey removal is separate (2026_07_07_02_00).
-- After apply: reload all loot (in-game GM) or restart worldserver.

-- Reference > 0 means Item is a loot-pointer key, not a dropped item id.
DELETE clt FROM creature_loot_template clt
INNER JOIN item_template it ON clt.Item = it.entry
WHERE it.Quality = 1
  AND clt.QuestRequired = 0
  AND clt.Reference = 0
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE glt FROM gameobject_loot_template glt
INNER JOIN item_template it ON glt.Item = it.entry
WHERE it.Quality = 1
  AND glt.QuestRequired = 0
  AND glt.Reference = 0
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE rlt FROM reference_loot_template rlt
INNER JOIN item_template it ON rlt.Item = it.entry
WHERE it.Quality = 1
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE slt FROM skinning_loot_template slt
INNER JOIN item_template it ON slt.Item = it.entry
WHERE it.Quality = 1
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE plt FROM pickpocketing_loot_template plt
INNER JOIN item_template it ON plt.Item = it.entry
WHERE it.Quality = 1
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE ilt FROM item_loot_template ilt
INNER JOIN item_template it ON ilt.Item = it.entry
WHERE it.Quality = 1
  AND ilt.Reference = 0
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE dlt FROM disenchant_loot_template dlt
INNER JOIN item_template it ON dlt.Item = it.entry
WHERE it.Quality = 1
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE flt FROM fishing_loot_template flt
INNER JOIN item_template it ON flt.Item = it.entry
WHERE it.Quality = 1
  AND flt.Reference = 0
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

DELETE plt FROM player_loot_template plt
INNER JOIN item_template it ON plt.Item = it.entry
WHERE it.Quality = 1
  AND (
    it.Class IN (2, 4)
    OR (it.Class = 0 AND it.SubClass = 5)
  );

-- Mob world-drop branches that only roll white armor (equal-chance groups, Chance = 0).
DELETE FROM reference_loot_template
WHERE Reference > 0
  AND Comment LIKE 'Vanilla Whites%';
