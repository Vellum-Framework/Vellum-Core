function Vellum.Net.CreateListener(modName, eventName, handler)
    local fullEvent = modName .. ":" .. eventName
    Vellum.Net.Handlers[fullEvent] = handler
end

function Vellum.Net.Send(modName, eventName, playerId, payload)
    local fullEvent = modName .. ":" .. eventName
    local encodedPayload
    if type(payload) == "table" then
        encodedPayload = JsonEncode(payload)
    else
        encodedPayload = payload
    end
    SendClientEvent(playerId, fullEvent, encodedPayload)
end

function OnClientEvent(pID, eventName, payload)
    local handler = Vellum.Net.Handlers[eventName]
    if not handler then return end

    handler(pID, payload)
end