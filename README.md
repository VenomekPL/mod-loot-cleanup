# mod-loot-cleanup

AzerothCore module that removes non-quest **grey (poor)** loot and **white vendor-trash** weapons/armor/food from creature loot tables so trash cannot bypass drop-rate settings.

## Purpose / scope

| Layer | Role |
|-------|------|
| Module SQL (`data/sql/updates/db_world/`) | Deletes unwanted loot template rows |
| `LootCleanup.Enable` in conf | Documented enable flag (SQL applies when the module is installed) |
| Core `Rate.Drop.Item.Poor = 0` | Companion worldserver setting — set outside this module |

This module does **not** change rare/epic drop rates, quest item drops, or vendor inventories.

Deletes only touch rows where `Reference = 0`. In AzerothCore loot templates, `Reference > 0` means `Item` is a pointer key (often equal to the reference table id), not a dropped item. Those ids can collide with real `item_template` entries (world-boss tables 34002–34008 vs white masks / grey NPC-equip junk). Skipping them keeps Azuregos and the emerald dragons linked to their epic tables.

## Configuration

See `conf/lootCleanup.conf.dist`:

| Key | Default | Meaning |
|-----|---------|---------|
| `LootCleanup.Enable` | 1 | Documented master switch for operators |

Realm overlays typically leave this at `.dist` and set `Rate.Drop.Item.Poor = 0` in `worldserver.conf`.

## Install

```bash
cd modules
git submodule add https://github.com/VenomekPL/mod-loot-cleanup.git mod-loot-cleanup
# CMake reconfigure + rebuild; worldserver applies module SQL on start
```

Also set in `worldserver.conf`:

```
Rate.Drop.Item.Poor = 0
```

## License

AGPL-3.0
