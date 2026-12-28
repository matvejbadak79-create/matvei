local plr = game.Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local sg = game:GetService("StarterGui")

local M = {}
local function notify(t, d)
    sg:SetCore("SendNotification", {Title = t, Text = d, Duration = 6})
end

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

-- Авто-копка (заглушка с уведомлением, пока нет события)
function M.autoDig(on)
    if on then
        notify("Auto Dig", "Event not confirmed. Need to find RemoteEvent.")
        print("Auto Dig: event not confirmed")
    end
end

-- Маршрут: красная пушка -> парашют -> Pine Tree Forest
local pineConn = nil
function M.pineRoute(on)
    if pineConn then pineConn:Disconnect(); pineConn = nil end
    if not on then return end

    local cfg = _G.MyConfig
    notify("Pine Route", "TP to Red Cannon...")
    M.tp(cfg.redCannonPos.X, cfg.redCannonPos.Y, cfg.redCannonPos.Z)

    task.wait(1.5)

    -- Попытка выстрела: ищем ProximityPrompt рядом
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local fired = false
    if hrp then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") then
                local parent = obj.Parent
                if parent and parent:IsA("BasePart") then
                    if (parent.Position - hrp.Position).Magnitude < 15 then
                        obj:FireServer()
                        fired = true
                        notify("Cannon", "Prompt fired: " .. parent.Name)
                        break
                    end
                end
            end
        end
    end
    if not fired then
        notify("Cannon", "Prompt not found. Press E manually.")
    end

    -- Парашют (двойной прыжок)
    task.wait(0.3)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if h then
        h:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait(0.1)
        h:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    -- Через 5 секунд — приземление/телепорт на Pine Tree Forest
    task.wait(5)
    M.tp(cfg.pinePos.X, cfg.pinePos.Y, cfg.pinePos.Z)
    notify("Pine Route", "Arrived at Pine Tree Forest.")
end

_G.MyLogic = M
print("Logic loaded v3")
