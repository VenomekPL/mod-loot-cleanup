-- Remove non-quest grey (poor quality) items from loot tables.
-- Mob grey stays off via Rate.Drop.Item.Poor = 0; this removes table rows so 100%-chance greys cannot bypass the rate.
-- Does NOT touch fishing junk reference 11799 (intentional failed-catch loot).

-- Reference > 0 means Item is a loot-pointer key, not a dropped item id
-- (e.g. 34002/34005–34008 collide with white/grey masks and NPC-equip junk).
DELETE clt FROM creature_loot_template clt
INNER JOIN item_template it ON clt.Item = it.entry
WHERE it.Quality = 0 AND clt.QuestRequired = 0 AND clt.Reference = 0;

DELETE glt FROM gameobject_loot_template glt
INNER JOIN item_template it ON glt.Item = it.entry
WHERE it.Quality = 0 AND glt.QuestRequired = 0 AND glt.Reference = 0;

DELETE rlt FROM reference_loot_template rlt
INNER JOIN item_template it ON rlt.Item = it.entry
WHERE it.Quality = 0;

DELETE slt FROM skinning_loot_template slt
INNER JOIN item_template it ON slt.Item = it.entry
WHERE it.Quality = 0;

DELETE plt FROM pickpocketing_loot_template plt
INNER JOIN item_template it ON plt.Item = it.entry
WHERE it.Quality = 0;

DELETE ilt FROM item_loot_template ilt
INNER JOIN item_template it ON ilt.Item = it.entry
WHERE it.Quality = 0;

DELETE dlt FROM disenchant_loot_template dlt
INNER JOIN item_template it ON dlt.Item = it.entry
WHERE it.Quality = 0;

-- Remove mob world-drop branches that only exist to roll grey armor (Brocade/Rawhide/Linked Chain sets, etc.).
-- These bypass Rate.Drop.Item.Poor when using equal-chance groups (Chance = 0).
DELETE FROM reference_loot_template
WHERE Comment LIKE 'Vanilla Greys%' AND Reference > 0;
