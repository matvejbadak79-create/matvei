local base = "https://raw.githubusercontent.com/matvejbadak79-create/matvei/refs/heads/main/"
local sg = game:GetService("StarterGui")

local function notify(t, d)
    sg:SetCore("SendNotification", {Title = t, Text = d, Duration = 6})
end

local ok1, err1 = pcall(function()
    loadstring(game:HttpGet(base .. "config.lua?t=" .. os.time()))()
end)
notify("Config", tostring(ok1) .. " " .. tostring(err1))

local ok2, err2 = pcall(function()
    loadstring(game:HttpGet(base .. "logic.lua?t=" .. os.time()))()
end)
notify("Logic", tostring(ok2) .. " " .. tostring(err2))

local ok3, err3 = pcall(function()
    loadstring(game:HttpGet(base .. "ui.lua?t=" .. os.time()))()
end)
notify("UI", tostring(ok3) .. " " .. tostring(err3))
