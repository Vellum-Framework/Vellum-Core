local ResourceList = require("gamemodes.Vellum-Framework.manifest")

local LoadedMods = {}

for key, value in ipairs(ResourceList) do

    -- Checking VellumManifest
    local VellumManifest = nil
    local VellumManifestPath = "gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Vellum-Manifest"
    if value.FailHard then
        VellumManifest = require("gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Vellum-Manifest")
    else
        local ok, result = pcall(require, VellumManifestPath)
        if not ok then
            Log("Vellum-Core failed to load client side mod: " .. value.ResourceName)
        else
            VellumManifest = result
        end
    end

    -- Loading The Actual Mod

    -- Ensure the dependencies are loaded
    local dependenciesMet = true
    if VellumManifest ~= nil and #VellumManifest.Dependencies > 0 then
        for key, dependency in pairs(VellumManifest.Dependencies) do
            if not LoadedMods[dependency] then
                dependenciesMet = false
                Log("Vellum-Core failed to load dependency: " .. dependency .. " for mod: " .. value.ResourceName)

                if value.FailHard then
                    os.exit(1)
                else
                    break
                end
            end
        end
    end


    if dependenciesMet == true and VellumManifest ~= nil then
        if VellumManifest.ModType == "client" or VellumManifest.ModType == "Both" then
            local resourcePath = "gamemodes.Vellum-Framework.ExternalScripts." .. value.ResourceName .. ".Client.main"
            local ok, result = pcall(require, resourcePath)

            if value.FailHard then
                if ok then
                    LoadedMods[value.ResourceName] = true
                    Log("Vellum-Core loaded client side mod: " .. value.ResourceName)
                else
                    Log("Vellum-Core failed to load client side mod: " .. value.ResourceName)
                    os.exit(1)
                end
            else
                if ok then
                    LoadedMods[value.ResourceName] = true
                    Log("Vellum-Core loaded client side mod: " .. value.ResourceName)
                else
                    Log("Vellum-Core failed to load client side mod: " .. value.ResourceName)
                end
            end
        end
    end
end