local ResourceList = require("gamemodes.Vellum-Framework.manifest")

local LoadedMods = {}

local function LoadIsolatedScript(modName, filePath)
    local modInstance = {
        name = modName,
        state = {},
        events = {},
        timers = {}
    }

    local env = {
        Mod = modInstance,
        Vellum = Vellum
    }

    setmetatable(env, {
        __index= _G,
        __newindex = function(t, k, v)
            rawset(t, k, v)
        end
    })
    env._ENV = env

    local chunk, err = loadfile(filePath, "t", env)
    if not chunk then
        os.exit(1)
    end

    local ok, result = pcall(chunk, modInstance)
    if not ok then
        os.exit(1)
    end

    return true, modInstance
end

for key, value in ipairs(ResourceList) do

    if value.Enabled then
        -- Checking VellumManifest
        local VellumManifest = nil
        local VellumManifestPath = "gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Vellum-Manifest"
        VellumManifest = require(VellumManifestPath)

        -- Ensure the dependencies are loaded
        local dependenciesMet = true
        if VellumManifest ~= nil and #VellumManifest.Dependencies > 0 then
            for key, dependency in pairs(VellumManifest.Dependencies) do
                if not LoadedMods[dependency] then
                    dependenciesMet = false
                    Log("Vellum-Core failed to load dependency: " .. dependency .. " for mod: " .. value.ResourceName)
                    os.exit(1)
                end
            end
        end


        -- Loading the actual mod
        if dependenciesMet == true and VellumManifest ~= nil then
            if VellumManifest.ModType == "Server" or VellumManifest.ModType == "Both" then
                LoadIsolatedScript(value.ResourceName, "gamemodes/Vellum-Framework/ExternalScripts/" .. value.ResourceName .. "/Server/main.lua")
            end

        end
    end
end
