Vellum.Instance.Instances = {}
Vellum.Instance.TotalInstances = 0 -- 0 is the shared instance all players are in by default

--- This will set either a list of players or a single player into their own private instance of the game
---@param players table A table of players to instance
---@return integer -- Will return the Instance's ID
function Vellum.Instance.InstancePlayers(players)
    if type(players) == "table" then
        Vellum.Instance.TotalInstances = Vellum.Instance.TotalInstances + 1
        Vellum.Instance.Instances[Vellum.Instance.TotalInstances] = { playersInInstance = {} }
        for index, value in ipairs(players) do
            SetPlayerVirtualWorld(value, Vellum.Instance.TotalInstances)
            Vellum.Instance.Instances[Vellum.Instance.TotalInstances][value] = true
        end
    end

    return Vellum.Instance.TotalInstances
end

--- Will return all playerse in a given instance
---@param instanceId integer The instanceId of the instance
---@return table -- Will return a table of all the players player ids
function Vellum.Instance.GetPlayersInInstance(instanceId)
    return Vellum.Instance.Instances[instanceId].playersInInstance
end

--- Will Remove a table of players from an instance
---@param players table A table of all the player ids you want to remove from the instance
---@param instanceId integer The instanceId to remove the player from
function Vellum.Instance.RemovePlayersFromInstance(players, instanceId)
    if type(players) == "table" then
        for key, value in pairs(players) do
            if Vellum.Instance.Instances[instanceId].playersInInstance[value] then
                SetPlayerVirtualWorld(value, 0) -- 0 is the default shared world
                Vellum.Instance.Instances[instanceId][value] = nil
            end
        end
    end
end

--- Will remove all players and close the instance
---@param instanceId integer The instanceId of the instance to close
function Vellum.Instance.CloseInstance(instanceId)
    if Vellum.Instance.Instances[instanceId] then
        if Vellum.Instance.Instances[instanceId].playersInInstance then
            for key, value in pairs(Vellum.Instance.Instances[instanceId].playersInInstance) do
                SetPlayerVirtualWorld(value, 0)
            end
        end
    end
end
