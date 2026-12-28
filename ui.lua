local plr = game.Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local old = pg:FindFirstChild("MyMenu")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MyMenu"
gui.ResetOnSpawn = false
gui.Parent = pg

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 420, 0, 260)
main.Position = UDim2.new(0.5, -210, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)

local hdr = Instance.new("Frame")
hdr.Size = UDim2.new(1, 0, 0, 32)
hdr.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
hdr.BorderSizePixel = 0
hdr.Parent = main
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)

local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.new(0.7, 0, 1, 0)
ttl.Position = UDim2.new(0.03, 0, 0, 0)
ttl.BackgroundTransparency = 1
ttl.Text = "My Script v1.0"
ttl.Font = Enum.Font.GothamMedium
ttl.TextSize = 13
ttl.TextColor3 = Color3.fromRGB(230, 235, 245)
ttl.TextXAlignment = Enum.TextXAlignment.Left
ttl.Parent = hdr

local cl = Instance.new("TextButton")
cl.Size = UDim2.new(0, 24, 0, 24)
cl.Position = UDim2.new(1, -30, 0, 4)
cl.BackgroundColor3 = Color3.fromRGB(50, 54, 64)
cl.Text = "×"
cl.Font = Enum.Font.GothamBold
cl.TextSize = 15
cl.TextColor3 = Color3.fromRGB(220, 225, 235)
cl.Parent = hdr
Instance.new("UICorner", cl).CornerRadius = UDim.new(0, 5)
cl.MouseButton1Click:Connect(function() gui:Destroy() end)

local side = Instance.new("Frame")
side.Size = UDim2.new(0, 110, 1, -32)
side.Position = UDim2.new(0, 0, 0, 32)
side.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
side.BorderSizePixel = 0
side.Parent = main

local cont = Instance.new("Frame")
cont.Size = UDim2.new(1, -110, 1, -32)
cont.Position = UDim2.new(0, 110, 0, 32)
cont.BackgroundTransparency = 1
cont.Parent = main

local drag, di, ds, sp
hdr.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = true; ds = i.Position; sp = main.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drag = false end end)
    end
end)
hdr.InputChanged:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
end)
game:GetService("UserInputService").InputChanged:Connect(function(i)
    if drag and i == di then
        local d = i.Position - ds
        main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
end)

local tabs = {"Movement", "Farm", "Config"}
local btns, pages, active = {}, {}, nil

for i, n in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -10, 0, 30)
    b.Position = UDim2.new(0, 5, 0, 6 + (i - 1) * 34)
    b.BackgroundColor3 = Color3.fromRGB(36, 39, 48)
    b.Text = "  " .. n
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.TextColor3 = Color3.fromRGB(200, 206, 218)
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Parent = side
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    btns[n] = b

    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, -16, 1, -16)
    p.Position = UDim2.new(0, 8, 0, 8)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = cont
    pages[n] = p
end

local function setTab(n)
    if active == n then return end
    if active then
        btns[active].BackgroundColor3 = Color3.fromRGB(36, 39, 48)
        pages[active].Visible = false
    end
    active = n
    btns[n].BackgroundColor3 = Color3.fromRGB(60, 110, 170)
    pages[n].Visible = true
end

for n, b in pairs(btns) do b.MouseButton1Click:Connect(function() setTab(n) end) end

local function toggle(parent, y, text, cb)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -8, 0, 36)
    f.Position = UDim2.new(0, 4, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(30, 33, 40)
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.7, 0, 1, 0)
    l.Position = UDim2.new(0, 10, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextColor3 = Color3.fromRGB(210, 216, 228)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 56, 0, 24)
    b.Position = UDim2.new(1, -62, 0, 6)
    b.BackgroundColor3 = Color3.fromRGB(50, 54, 64)
    b.Text = "OFF"
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 11
    b.TextColor3 = Color3.fromRGB(220, 225, 235)
    b.Parent = f
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

    local s = false
    b.MouseButton1Click:Connect(function()
        s = not s
        b.Text = s and "ON" or "OFF"
        b.BackgroundColor3 = s and Color3.fromRGB(40, 140, 90) or Color3.fromRGB(50, 54, 64)
        cb(s)
    end)
end

local function button(parent, y, text, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 34)
    b.Position = UDim2.new(0, 4, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(42, 46, 56)
    b.Text = text
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.TextColor3 = Color3.fromRGB(220, 225, 235)
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    b.MouseButton1Click:Connect(cb)
end

local mov = pages["Movement"]
local orig = 16
toggle(mov, 4, "Speed Boost", function(on)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if not h then return end
    if on then orig = h.WalkSpeed; h.WalkSpeed = 60 else h.WalkSpeed = orig end
end)
button(mov, 44, "Teleport (0,50,0)", function()
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then c.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0) end
end)
button(mov, 82, "Print Position", function()
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then print("Pos:", c.HumanoidRootPart.Position) end
end)

local frm = pages["Farm"]
toggle(frm, 4, "Convert", function(on)
    if on then
        local E = game:GetService("ReplicatedStorage"):FindFirstChild("Events")
        if E and E:FindFirstChild("ToyEvent") then E.ToyEvent:FireServer("Instant Converter"); print("Convert fired")
        else print("ToyEvent not found") end
    end
end)

local cfg = pages["Config"]
local st = Instance.new("TextLabel")
st.Size = UDim2.new(1, -8, 0, 24)
st.Position = UDim2.new(0, 4, 0, 4)
st.BackgroundTransparency = 1
st.Text = "My Script v1.0"
st.Font = Enum.Font.Gotham
st.TextSize = 11
st.TextColor3 = Color3.fromRGB(160, 170, 185)
st.TextXAlignment = Enum.TextXAlignment.Left
st.Parent = cfg

setTab("Movement")
print("UI loaded")
