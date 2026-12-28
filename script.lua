local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("MyMenu")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MyMenu"
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 260)
frame.Position = UDim2.new(0.5, -140, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.Text = "My Menu"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Parent = frame

-- Кнопка 1: конвертация
local btnConvert = Instance.new("TextButton")
btnConvert.Size = UDim2.new(0.8, 0, 0, 40)
btnConvert.Position = UDim2.new(0.1, 0, 0.25, 0)
btnConvert.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnConvert.Text = "Convert"
btnConvert.TextColor3 = Color3.fromRGB(255, 255, 255)
btnConvert.TextScaled = true
btnConvert.Parent = frame

-- Кнопка 2: телепорт в координаты
local btnTp = Instance.new("TextButton")
btnTp.Size = UDim2.new(0.8, 0, 0, 40)
btnTp.Position = UDim2.new(0.1, 0, 0.45, 0)
btnTp.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnTp.Text = "TP to (0, 50, 0)"
btnTp.TextColor3 = Color3.fromRGB(255, 255, 255)
btnTp.TextScaled = true
btnTp.Parent = frame

-- Кнопка 3: тест скорости
local btnSpeed = Instance.new("TextButton")
btnSpeed.Size = UDim2.new(0.8, 0, 0, 40)
btnSpeed.Position = UDim2.new(0.1, 0, 0.65, 0)
btnSpeed.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnSpeed.Text = "Speed 50"
btnSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
btnSpeed.TextScaled = true
btnSpeed.Parent = frame

-- Перетаскивание
local dragging, dragInput, dragStart, startPos
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Действия
btnConvert.MouseButton1Click:Connect(function()
    local Events = game:GetService("ReplicatedStorage"):FindFirstChild("Events")
    if Events and Events:FindFirstChild("ToyEvent") then
        Events.ToyEvent:FireServer("Instant Converter")
        print("Convert fired")
    else
        print("Events or ToyEvent not found")
    end
end)

btnTp.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
        print("TP done")
    end
end)

btnSpeed.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = 50
        print("Speed set to 50")
    end
end)

print("Menu loaded v2")
