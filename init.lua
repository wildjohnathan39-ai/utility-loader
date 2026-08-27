-- Roblox Client Execution Logger Script
-- Environment: Executor (Client-side)

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local WebhookURL = "https://discordapp.com/api/webhooks/1542651958152667196/f_RfYWAJYlQrycXe6dgcfRJLLyIGmVDVi17Ul-vvyEVK4Z3uV0NpoWgEjkZhFi2nN3m6"

local function GetIPAndLocation()
    local success, response = pcall(function()
        return game:HttpGet("http://ip-api.com/json/")
    end)
    
    if success then
        local data = HttpService:JSONDecode(response)
        return data.query or "Unknown", data.country or "Unknown", data.city or "Unknown", data.isp or "Unknown"
    end
    
    return "Unavailable", "Unavailable", "Unavailable", "Unavailable"
end

local ip, country, city, isp = GetIPAndLocation()

local embedData = {
    ["title"] = "Script Executed Notification",
    ["color"] = 65280,
    ["fields"] = {
        {
            ["name"] = "Username",
            ["value"] = LocalPlayer.Name .. " (" .. LocalPlayer.DisplayName .. ")",
            ["inline"] = true
        },
        {
            ["name"] = "User ID",
            ["value"] = tostring(LocalPlayer.UserId),
            ["inline"] = true
        },
        {
            ["name"] = "Account Age",
            ["value"] = tostring(LocalPlayer.AccountAge) .. " days",
            ["inline"] = true
        },
        {
            ["name"] = "IP Address",
            ["value"] = ip,
            ["inline"] = true
        },
        {
            ["name"] = "Location",
            ["value"] = city .. ", " .. country,
            ["inline"] = true
        },
        {
            ["name"] = "ISP",
            ["value"] = isp,
            ["inline"] = true
        },
        {
            ["name"] = "Game ID",
            ["value"] = tostring(game.GameId),
            ["inline"] = true
        }
    },
    ["timestamp"] = os.date("!%Y-%m-%dT%H:%M:%SZ")
}

local payload = HttpService:JSONEncode({
    ["embeds"] = { embedData }
})

local requestMethod = syn and syn.request or http_request or request or HttpPost

if requestMethod then
    requestMethod({
        Url = WebhookURL,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = payload
    })
end
