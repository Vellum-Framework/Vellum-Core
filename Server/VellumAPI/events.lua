Vellum = Vellum or {}
Vellum.Net = Vellum.Net or {}
Vellum.Net.Handlers = Vellum.Net.Handlers or {}

function Vellum.Net.CreateListener(modName, eventName, handler)
    local fullEvent = modName .. ":" .. eventName
    Vellum.Net.Handlers[fullEvent] = handler
end

function Vellum.Net.Send(modName, eventName, playerId, payload)
    local fullEvent = modName .. ":" .. eventName
    local encoded = payload ~= nil and json.encode(payload) or "{}"

    SendClientEvent(playerId, fullEvent, encoded)
end

function OnClientEvent(pID, eventName, payload)
    local handler = Vellum.Net.Handlers[eventName]
    if not handler then return end

    local data = {}
    if payload and payload ~= "" then
        local ok, decoded = pcall(json.decode, payload)
        if ok then
            data = decoded
        end
    end

    handler(pID, data)
end