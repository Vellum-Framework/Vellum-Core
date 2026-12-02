local VellumCoreConfig = {
    DebugMode = true,

    VersionChecks = true, -- If you want Vellum to version check mods that support it set this to true, if you do not want version checking set this to false. Vellum will version check mods as they are loaded onto the server.

    Webhooks = {
        PlayerJoin = {
            Enabled = true,
            JoinWebhookURL = "https://discordapp.com/api/webhooks/1577434998250668233/59P8FEZ-huoWR44k5MD4nM_BBAA9OMGFwa_saGWJpEfEnJWWa5fSuSTPIuBrcAHcrqzn"
        },
        PlayerLeave = {
            Enabled = true,
            LeaveWebhookURL = "https://discordapp.com/api/webhooks/1577434998250668233/59P8FEZ-huoWR44k5MD4nM_BBAA9OMGFwa_saGWJpEfEnJWWa5fSuSTPIuBrcAHcrqzn"
        }
    }
}

return VellumCoreConfig