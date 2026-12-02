local ResourceList = require("gamemodes.Vellum-Framework.manifest")

local LoadedMods = {}
LoadedMods["Vellum-Core"] = true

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
        if Vellum.Config.DebugMode then
            Log("Vellum-Core failed to load mod: " .. modName)
        end
        os.exit(1)
    end

    local ok, result = pcall(chunk, modInstance)
    if not ok then
        if Vellum.Config.DebugMode then
            Log("Vellum-Core failed to load mod: " .. modName)
        end
        os.exit(1)
    end

    if Vellum.Config.DebugMode then
        Log("Vellum-Core successfully loaded mod: " .. modName)
    end

    LoadedMods[modName] = true
    return true, modInstance
end

for key, value in ipairs(ResourceList) do

    if value.Enabled then
        if Vellum.Config.DebugMode then
            Log("Vellum-Core attempting to load mod: " .. value.ResourceName)
        end

        -- Checking VellumManifest
        local VellumManifest = nil
        local VellumManifestPath = "gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Vellum-Manifest"
        local vellumOfficialMod = false

        local ok, res = pcall(require, VellumManifestPath)
        if not ok then
            if Vellum.Config.DebugMode then
                Log("Vellum-Core has failed to detect mod: " .. value.ResourceName ..  " in the ExternalScripts folder. Vellum-Core will now check if this script is an official Vellum Script.")
            end

            -- Check if dependency is a official Vellum Script
            VellumManifestPath = "gamemodes/Vellum-Framework/" .. value.ResourceName .. "/Vellum-Manifest"
            local success, result = pcall(require, VellumManifestPath)
            if success then
                if Vellum.Config.DebugMode then
                    Log("Vellum-Core has detected mod: " .. value.ResourceName .. " as an official Vellum mod.")
                end
                VellumManifest = result
                vellumOfficialMod = true
            else
                if Vellum.Config.DebugMode then
                    Log("Vellum-Core has failed to detected mod: " .. value.ResourceName .. " as an official Vellum mod. The mod is not in ExternalScripts folder and is not a official Vellum mod. Loading mod has failed.")
                end
                VellumManifest = nil
            end
        elseif ok then
            if Vellum.Config.DebugMode then
                Log("Vellum-Core has detected mod: " .. value.ResourceName .. " in the ExternalScripts folder.")
            end
            VellumManifest = res
        end

        -- Ensure the dependencies are loaded
        local dependenciesMet = true
        if VellumManifest ~= nil and #VellumManifest.Dependencies > 0 then
            for key, dependency in pairs(VellumManifest.Dependencies) do
                if not LoadedMods[dependency] then
                    dependenciesMet = false
                    if Vellum.Config.DebugMode then
                        Log("Vellum-Core failed to load dependency: " .. dependency .. " for mod: " .. value.ResourceName)
                    end
                    os.exit(1)
                end
            end
        end


        -- Loading the actual mod
        if dependenciesMet == true and VellumManifest ~= nil then
            if Vellum.Config.DebugMode then
                Log("Vellum-Core is Loading Isolated Script: " .. value.ResourceName)
            end
            if not vellumOfficialMod then
                LoadIsolatedScript(value.ResourceName, "gamemodes/Vellum-Framework/ExternalScripts/" .. value.ResourceName .. "/Server/main.lua")
            else
                LoadIsolatedScript(value.ResourceName, "gamemodes/Vellum-Framework/" .. value.ResourceName .. "/Server/main.lua")
            end
        end
    end
end
