local plr = game.Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local M = {}
local sg = game:GetService("StarterGui")
local function notify(t, d)
    sg:SetCore("SendNotification", {Title = t, Text = d, Duration = 6})
end

-- Список полей (названия для меню)
M.fields = {
    "Sunflower", "Dandelion", "Mushroom", "Blue Flower", "Clover",
    "Strawberry", "Spider", "Bamboo", "Pineapple", "Stump",
    "Cactus", "Pumpkin", "Pine Tree Forest", "Rose", "Ant",
    "Hub", "Mountain Top", "Coconut", "Pepper"
}

-- Координаты полей (приблизительные, нужно уточнить в игре)
M.fieldPos = {
    ["Sunflower"] = Vector3.new(0, 0, 0),
    ["Dandelion"] = Vector3.new(0, 0, 0),
    ["Pine Tree Forest"] = Vector3.new(0, 0, 0),
    -- остальные поля нужно заполнить вручную
}

function M.convert()
    local E = RS:FindFirstChild("Events")
    if E and E:FindFirstChild("ToyEvent") then
        E.ToyEvent:FireServer("Instant Converter")
        print("Convert fired")
        return true
    end
    print("ToyEvent not found")
    return false
end

local origSpeed = 16
function M.speed(on)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if not h then return end
    if on then origSpeed = h.WalkSpeed; h.WalkSpeed = _G.MyConfig.speed
    else h.WalkSpeed = origSpeed end
end

function M.tp(x, y, z)
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        c.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
    end
end

-- Авто-спринклер (подтверждённое событие)
local sprinklerConn = nil
function M.autoSprinkler(on)
    if sprinklerConn then sprinklerConn:Disconnect(); sprinklerConn = nil end
    if not on then return end
    sprinklerConn = RunService.Heartbeat:Connect(function()
        local E = RS:FindFirstChild("Events")
        if E and E:FindFirstChild("PlayerActivesCommand") then
            E.PlayerActivesCommand:FireServer({Name = "Sprinkler Builder"})
        end
    end)
end

-- Авто-копка (заглушка: событие не подтверждено)
function M.autoDig(on)
    if on then
        notify("Auto Dig", "Event not confirmed. Need to find RemoteEvent in game.")
        print("Auto Dig: event not confirmed")
    end
end

-- Маршрут: пушка -> парашют -> Pine Tree Forest
local pineConn = nil
function M.pineRoute(on)
    if pineConn then pineConn:Disconnect(); pineConn = nil end
    if not on then return end

    -- 1. Телепорт к пушке (координаты нужно уточнить)
    notify("Pine Route", "Teleporting to cannon...")
    M.tp(0, 0, 0) -- заменить на реальные координаты пушки

    task.wait(1)

    -- 2. Выстрел из пушки (событие не подтверждено)
    local E = RS:FindFirstChild("Events")
    local fired = false
    if E then
        for _, v in ipairs(E:GetChildren()) do
            if v.Name:lower():find("cannon") then
                v:FireServer()
                fired = true
                break
            end
        end
    end
    if not fired then
        notify("Pine Route", "Cannon event not found. Jump manually.")
    end

    -- 3. Парашют (двойной прыжок)
    task.wait(0.5)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if h then
        h:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait(0.1)
        h:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    -- 4. Через 3 секунды — телепорт на Pine Tree Forest (координаты уточнить)
    task.wait(3)
    M.tp(0, 0, 0) -- заменить на реальные координаты Pine Tree Forest
    notify("Pine Route", "Arrived at Pine Tree Forest (coords need update)")
end

_G.MyLogic = M
print("Logic loaded v2")
