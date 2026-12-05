--- Will create an event listener that the Server will listen for and when called will run a function
---@param modName string The name of your script/mod
---@param eventName string The name of the event you want to listen for
---@param handler function A function to run when the event is called
function Vellum.Net.CreateListener(modName, eventName, handler)
    local fullEvent = modName .. ":" .. eventName
    Vellum.Net.Handlers[fullEvent] = handler
end

--- Will send an event to the client
---@param modName string The name of your mod
---@param eventName string The name of the event you want to send
---@param playerId integer The playerId to send the event too
---@param payload table Can be a table or a string. This is what you want to send to the Client Event, can be a function or simply data.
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