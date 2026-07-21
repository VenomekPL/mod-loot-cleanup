# mod-loot-cleanup

Removes non-quest grey (poor) loot and white vendor-trash weapons/armor/food from creature loot tables so trash cannot bypass drop-rate settings.

## Install

```bash
cd modules
git submodule add https://github.com/VenomekPL/mod-loot-cleanup.git mod-loot-cleanup
```

Also set in `worldserver.conf`:

```
Rate.Drop.Item.Poor = 0
```

## License

AGPL-3.0
