local ResourceList = require("gamemodes.Vellum-Framework.manifest")

local LoadedMods = {}
LoadedMods["Vellum-Core"] = true
if Vellum.Config.VersionChecks and Vellum.CoreManifest.VersionChecking.Enabled then
    local vellumCoreManifest = nil
    local ok, res = pcall(require, "gamemodes.vellum-Framework.Vellum-Core.Vellum-Manifest")
    if not ok then
        if Vellum.Config.DebugMode then
            Vellum.Print.PrintLog("White", true, true, "Failed to load Vellum-Core: Vellum-Manifest.lua file. No version check possible for Vellum-Core itself.", "Vellum-Core", "BrightBlue")
        end
    else
        vellumCoreManifest = res
    end
    Vellum.Versioner.CheckForUpdates(vellumCoreManifest.VersionChecking.Version, vellumCoreManifest.VersionChecking.GithubLatestReleaseLink, "Vellum-Core")
end

local function LoadIsolatedScript(modName, filePath, manifest)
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
            Vellum.Print.PrintLog("White", true, true, "Failed to load mod: " .. modName, "Vellum-Core", "BrightBlue")
        end
        os.exit(1)
    end

    local ok, result = pcall(chunk, modInstance)
    if not ok then
        if Vellum.Config.DebugMode then
            Vellum.Print.PrintLog("White", true, true, "Failed to load mod: " .. modName, "Vellum-Core", "BrightBlue")
        end
        os.exit(1)
    end

    if Vellum.Config.DebugMode then
        Vellum.Print.PrintLog("White", true, false, "Successfully loaded mod: " .. modName, "Vellum-Core", "BrightBlue")
    end

    LoadedMods[modName] = true

    if Vellum.Config.VersionChecks and manifest.VersionChecking.Enabled then
        Vellum.Versioner.CheckForUpdates(manifest.VersionChecking.Version, manifest.VersionChecking.GithubLatestReleaseLink, manifest.ModName)
    end

    return true, modInstance
end

for key, value in ipairs(ResourceList) do

    if value.Enabled then
        if Vellum.Config.DebugMode then
            Vellum.Print.PrintLog("White", true, false, "Attempting to load mod: " .. value.ResourceName, "Vellum-Core", "BrightBlue")
        end

        -- Checking resourceManifest
        local resourceManifest = nil
        local resourceManifestPath = "gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Vellum-Manifest"
        local vellumOfficialMod = false

        local ok, res = pcall(require, resourceManifestPath)
        if not ok then
            if Vellum.Config.DebugMode then
                Vellum.Print.PrintLog("White", true, true, "Failed to detect mod: " .. value.ResourceName ..  " in the ExternalScripts folder. Will now check if this script is an official Vellum Script.", "Vellum-Core", "BrightBlue")
            end

            -- Check if dependency is a official Vellum Script
            resourceManifestPath = "gamemodes/Vellum-Framework/" .. value.ResourceName .. "/Vellum-Manifest"
            local success, result = pcall(require, resourceManifestPath)
            if success then
                if Vellum.Config.DebugMode then
                    Vellum.Print.PrintLog("White", true, false, "Detected mod: " .. value.ResourceName .. " as an official Vellum mod.", "Vellum-Core", "BrightBlue")
                end
                resourceManifest = result
                vellumOfficialMod = true
            else
                if Vellum.Config.DebugMode then
                    Vellum.Print.PrintLog("White", true, true, "Failed to detected mod: " .. value.ResourceName .. " as an official Vellum mod. The mod is not in ExternalScripts folder and is not a official Vellum mod. Loading mod has failed.", "Vellum-Core", "BrightBlue")
                end
                resourceManifest = nil
            end
        elseif ok then
            if Vellum.Config.DebugMode then
                Vellum.Print.PrintLog("White", true, false, "Detected mod: " .. value.ResourceName .. " in the ExternalScripts folder.", "Vellum-Core", "BrightBlue")
            end
            resourceManifest = res
        end

        -- Ensure the dependencies are loaded
        local dependenciesMet = true
        if resourceManifest ~= nil and #resourceManifest.Dependencies > 0 then
            for key, dependency in pairs(resourceManifest.Dependencies) do
                if not LoadedMods[dependency] then
                    dependenciesMet = false
                    if Vellum.Config.DebugMode then
                        Vellum.Print.PrintLog("White", true, true, "Failed to load dependency: " .. dependency .. " for mod: " .. value.ResourceName, "Vellum-Core", "BrightBlue")
                    end
                    os.exit(1)
                end
            end
        end


        -- Loading the actual mod
        if dependenciesMet == true and resourceManifest ~= nil then
            if Vellum.Config.DebugMode then
                Vellum.Print.PrintLog("White", true, false, "Loading Isolated Script: " .. value.ResourceName, "Vellum-Core", "BrightBlue")
            end
            if not vellumOfficialMod then
                LoadIsolatedScript(value.ResourceName, "gamemodes/Vellum-Framework/ExternalScripts/" .. value.ResourceName .. "/Server/main.lua", resourceManifest)
            else
                LoadIsolatedScript(value.ResourceName, "gamemodes/Vellum-Framework/" .. value.ResourceName .. "/Server/main.lua", resourceManifest)
            end
        end
    end
end
