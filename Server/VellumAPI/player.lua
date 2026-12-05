function OnPlayerSpawn(pid)
    Vellum.Players.PlayerList[pid] = {}
    Vellum.Players.PlayerList[pid].Name = GetPlayerName(pid)
    Vellum.Players.PlayerList[pid].HWID = GetPlayerHwid(pid)
    Vellum.Players.PlayerList[pid].SteamID = GetPlayerSteamId(pid)
    Vellum.Net.Send("Vellum-Core", "ClientSendNewPlayerConnectionData", pid, Vellum.Players.PlayerList[pid])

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
