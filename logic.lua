local plr = game.Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local M = {}

-- Хелпер: найти Events
local function getEvents()
    return RS:FindFirstChild("Events")
end

-- 1. Convert
function M.convert()
    local E = getEvents()
    if E and E:FindFirstChild("ToyEvent") then
        E.ToyEvent:FireServer("Instant Converter")
        print("Convert fired")
        return true
    end
    print("ToyEvent not found")
    return false
end

-- 2. Speed Boost
local origSpeed = 16
function M.speed(on)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if not h then return end
    if on then
        origSpeed = h.WalkSpeed
        h.WalkSpeed = _G.MyConfig.speed
    else
        h.WalkSpeed = origSpeed
    end
end

-- 3. Teleport
function M.tp(x, y, z)
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        c.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
    end
end

-- 4. Auto Collect (ищет токены и идёт к ним)
local collectConn = nil
function M.autoCollect(on)
    if collectConn then collectConn:Disconnect(); collectConn = nil end
    if not on then return end

    collectConn = RunService.Heartbeat:Connect(function()
        local c = plr.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        local h = c and c:FindFirstChild("Humanoid")
        if not hrp or not h then return end

        local best, bestDist = nil, _G.MyConfig.farmRadius
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Name:lower():find("token") then
                local d = (obj.Position - hrp.Position).Magnitude
                if d < bestDist then
                    best = obj
                    bestDist = d
                end
            end
        end
        if best then
            h:MoveTo(best.Position)
        end
    end)
end

-- 5. Auto Quest (если найдём событие)
function M.autoQuest(on)
    local E = getEvents()
    if not E then return print("No Events") end
    local ev = E:FindFirstChild("CompleteQuestFromPool")
    if not ev then return print("Quest event not found") end
    if on then
        ev:FireServer()
        print("Quest fired")
    end
end

-- 6. Auto Boss (поиск босса по имени и атака)
local bossConn = nil
local bosses = {"Windy Bee", "Vicious Bee", "Coconut Crab", "Mondo Chick", "King Beetle"}
function M.autoBoss(on)
    if bossConn then bossConn:Disconnect(); bossConn = nil end
    if not on then return end

    bossConn = RunService.Heartbeat:Connect(function()
        local c = plr.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        local h = c and c:FindFirstChild("Humanoid")
        if not hrp or not h then return end

        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") then
                for _, n in ipairs(bosses) do
                    if obj.Name:lower():find(n:lower()) then
                        h:MoveTo(obj:GetPivot().Position)
                        return
                    end
                end
            end
        end
    end)
end

-- 7. Auto Planters (попытка найти плантеры и нажать)
function M.autoPlanters(on)
    local E = getEvents()
    if not E then return print("No Events") end
    local ev = E:FindFirstChild("PlayerActivesCommand")
    if not ev then return print("Planters event not found") end
    if on then
        ev:FireServer({Name = "Planters"})
        print("Planters fired")
    end
end

_G.MyLogic = M
print("Logic loaded")
