
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старое окно
local old = playerGui:FindFirstChild("MyMenu")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MyMenu"
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 150)
frame.Position = UDim2.new(0.5, -125, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.Text = "My Script Menu"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.8, 0, 0, 35)
btn.Position = UDim2.new(0.1, 0, 0.35, 0)
btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btn.Text = "Print Position"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Parent = frame

btn.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        print("Pos:", char.HumanoidRootPart.Position)
    end
end)
