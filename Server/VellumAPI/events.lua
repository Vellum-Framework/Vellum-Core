function Vellum.Net.CreateListener(modName, eventName, handler)
    local fullEvent = modName .. ":" .. eventName
    Vellum.Net.Handlers[fullEvent] = handler
end

function Vellum.Net.Send(modName, eventName, playerId, payload)
    local fullEvent = modName .. ":" .. eventName
    SendClientEvent(playerId, fullEvent, payload)
end

function OnClientEvent(pID, eventName, payload)
    local handler = Vellum.Net.Handlers[eventName]
    if not handler then return end

    handler(pID, payload)
end