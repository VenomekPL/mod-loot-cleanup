#include "ScriptMgr.h"
#include "Config.h"
#include "Log.h"

class LootCleanup_World : public WorldScript
{
public:
    LootCleanup_World() : WorldScript("LootCleanup_World") { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        // SQL-only module: world updates live under data/sql/. Conf flag is informational.
        bool enabled = sConfigMgr->GetOption<bool>("LootCleanup.Enable", true);
        if (enabled)
            LOG_INFO("server.loading", "LootCleanup: module present (SQL updates via module data/sql)");
    }
};

void AddLootCleanupScripts()
{
    new LootCleanup_World();
}
