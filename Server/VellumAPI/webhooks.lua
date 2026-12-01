function Vellum.Webhooks.SendWebhook(webhookURL, webhookString)
    HttpRequest(webhookURL, {
        method = "POST",
        headers = { ["Content-Type"] = "application/json" },
        body = JsonEncode({ content = webhookString }),
    }, function(status, body, headers, err)
        if status < 200 or status >= 300 then Log("webhook: " .. tostring(err or status)) end
    end)
end