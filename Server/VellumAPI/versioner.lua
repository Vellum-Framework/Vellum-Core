local function ParseVersion(version)
    if type(version) ~= "string" then
        return nil
    end

    version = version:gsub("^[vV]", "")
    if not version:match("^%d[%d%.]*$") or version:find("%.%.") or version:match("%.$") then
        return nil
    end

    local parts = {}
    for part in version:gmatch("[^%.]+") do
        parts[#parts + 1] = tonumber(part)
    end
    return parts
end

local function IsNewerVersion(latestVersion, currentVersion)
    local latestParts = ParseVersion(latestVersion)
    local currentParts = ParseVersion(currentVersion)
    if not latestParts or not currentParts then
        return nil
    end

    for i = 1, math.max(#latestParts, #currentParts) do
        local latestPart = latestParts[i] or 0
        local currentPart = currentParts[i] or 0
        if latestPart ~= currentPart then
            return latestPart > currentPart
        end
    end

    return false
end

-- Granted no script ever calls this function as Vellum-Core handles version checking automatically through a scripts VFManifest.lua file
---@param currentVersion string The current version of the script
---@param githubLink string The link to the scripts github latest release
---@param modName string The name of the mod
function Vellum.Versioner.CheckForUpdates(currentVersion, githubLink, modName)
    if currentVersion ~= "" and githubLink ~= "" and modName ~= "" then
        HttpRequest(
            githubLink, -- must be releases-latest link
            {
                method = "GET",
                headers = {
                    ["Accept"] = "application/vnd.github+json",
                    ["User-Agent"] = "Vellum-Core", -- Tells github our application name
                },
            },
            function(status, body, headers, err)
                if status < 200 or status >= 300 then
                    if Vellum.Config.DebugMode then
                        Vellum.Print.PrintLog("White", true, true, "Failed to version check mod: " .. tostring(modName) .. " due to Github rate limiting.", "Vellum-Core", "BrightBlue")
                    end
                    return
                end

                local ok, release = pcall(JsonDecode, body)
                if not ok or type(release) ~= "table" or type(release.tag_name) ~= "string" then
                    if Vellum.Config.DebugMode then
                        Vellum.Print.PrintLog("White", true, true, "Version check failed: invalid GitHub release response", "Vellum-Core", "BrightBlue")
                    end
                    return
                end

                local isNewer = IsNewerVersion(release.tag_name, currentVersion)


                if isNewer == nil then
                    if Vellum.Config.DebugMode then
                        Vellum.Print.PrintLog("White", true, true, "Failed to version check mod: " .. modName, "Vellum-Core", "BrightBlue")
                    end
                elseif isNewer then
                    Vellum.Print.PrintLog("Yellow", true, false, "Update available for: " .. tostring(modName) .. " New Version: " .. release.tag_name .. " (installed: " .. currentVersion .. ")", "Vellum-Core", "BrightBlue")
                else
                    Vellum.Print.PrintLog("Green", true, false, "Mod: " .. tostring(modName) .. " is up to date.", "Vellum-Core", "BrightBlue")
                end
            end
        )
    end
end