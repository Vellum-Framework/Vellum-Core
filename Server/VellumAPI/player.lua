function OnPlayerSpawn(pid)
    Vellum.Players.PlayerList[pid] = {}
    Vellum.Players.PlayerList[pid].Name = GetPlayerName(pid)
    Vellum.Players.PlayerList[pid].HWID = GetPlayerHwid(pid)
    Vellum.Players.PlayerList[pid].SteamID = GetPlayerSteamId(pid)
    Vellum.Players.PlayerList[pid].PID = pid
    local db = Vellum.Database.GetDBHandle()
    db:Query("SELECT * FROM players WHERE steam_id = @steamid", { steamid = Vellum.Players.PlayerList[pid].SteamID }, function (rows, err)
        if not err then
            if #rows <= 0 then
                db:Query("INSERT INTO players (`steam_id`) VALUES (@steamid)", { steamid = Vellum.Players.PlayerList[pid].SteamID }, function (rows, err)
                    --
                end)
            end
        end
    end)
    Vellum.Net.Send("Vellum-Core:ClientSendNewPlayerConnectionData", pid, Vellum.Players.PlayerList[pid])

    if Vellum.Config.Webhooks.PlayerJoin.Enabled then
        Vellum.Webhooks.SendWebhook(Vellum.Config.Webhooks.PlayerJoin.JoinWebhookURL, "Player Joined")
    end
end

function OnPlayerDisconnect(pid)
    if Vellum.Config.Webhooks.PlayerLeave.Enabled then
        Vellum.Webhooks.SendWebhook(Vellum.Config.Webhooks.PlayerLeave.LeaveWebhookURL, "Player Left")
    end
    Vellum.Players.PlayerList[pid] = nil
end

--- Will return the player list with all the data that Vellum-Core has on the players
---@return table
function Vellum.Players.GetPlayerList()
    return Vellum.Players.PlayerList
end

--- Will return the info of one specific player
---@param pid integer The playerId
---@return table -- Will return the players data
function Vellum.Players.GetPlayerInfo(pid)
    return Vellum.Players.PlayerList[pid]
end

--- Will send a player to a specified region
---@param pid integer The players Player Id
---@param regionName string The name of the region to send the player too, must be defined in the server.toml cluster
function Vellum.Players.SendPlayerToRegion(pid, regionName)
    if regionName == "trosky" then
        local ok, why = SendPlayerToRegion(pid, "trosecko")
    elseif regionName == "Kuttenburg" then
        local ok, why = SendPlayerToRegion(pid, "kutnohorsko")
    elseif regionName == "monestary" then
        local ok, why = SendPlayerToRegion(pid, "klaster")
    end
end

--- Will freeze a player (make them unable to move themselves)
---@param pid integer The players Player ID
---@param toggle boolean True or False toggle
function Vellum.Players.FreezePlayer(pid, toggle)
    if toggle then
        TogglePlayerControllable(pid, false)
    else
        TogglePlayerControllable(pid, true)
    end
end