-- Because the way KCD2 MP is made you have to manually import client scripts in the server.toml this goes against my ideal for this framework
-- There is also not a whole lot handled in the client side in KCD2 MP most is done through the server side.
-- As a result I can just simply write a basic translation layer for the client side that the server side can call into and handle the rest of the logic there. This will allow me to keep the client side code to a minimum and not have to worry about importing scripts in the server.toml file.
-- So other devs have access to the client side code from the server side and can call it as needed.
-- This keeps the simplicity that I am trying to create with this framework and allows for a more modular approach to development.

Vellum = Vellum or {}
Vellum.Net = Vellum.Net or {}
Vellum.Net.Handlers = Vellum.Net.Handlers or {}


-- #### Client Side Events ####
function Vellum.Net.CreateListener(modName, eventName, handler)
    local fullEvent = modName .. ":" .. eventName
    Vellum.Net.Handlers[fullEvent] = handler
end

function Vellum.Net.Send(modName, eventName, payload)
    local fullEvent = modName .. ":" .. eventName
        local encodedPayload
    if type(payload) == "table" then
        encodedPayload = JsonEncode(payload)
    else
        encodedPayload = payload
    end

    SendServerEvent(fullEvent, encodedPayload)
end

function OnServerEvent(eventName, payload)
    local handler = Vellum.Net.Handlers[eventName]
    if not handler then return end
    handler(payload)
end

-- #### End Client Side Events ####
Vellum.Net.CreateListener("Vellum-Core", "ShowNotification", function(text)
    ShowNotification(text)
end)

Vellum.Net.CreateListener("Vellum-Core", "ClientSendNewPlayerConnectionData", function(payload)
    Vellum.Net.Send("Vellum-Core", "NewPlayerConnected", payload)
end)