local plr = game.Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local old = pg:FindFirstChild("MyMenu")
if old then old:Destroy() end

local cfg = _G.MyConfig or {speed=60, farmRadius=30, tpX=0, tpY=50, tpZ=0, autoConvertThreshold=0.8}
_G.MyConfig = cfg

local gui = Instance.new("ScreenGui")
gui.Name = "MyMenu"
gui.ResetOnSpawn = false
gui.Parent = pg

-- Общая панель (в неё входит и окно, и полоска)
local root = Instance.new("Frame")
root.Size = UDim2.new(0, 480, 0, 340)
root.Position = UDim2.new(0.5, -240, 0.5, -170)
root.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
root.BorderSizePixel = 0
root.Parent = gui
Instance.new("UICorner", root).CornerRadius = UDim.new(0, 8)

-- Верхняя панель (всегда видна)
local hdr = Instance.new("Frame")
hdr.Size = UDim2.new(1, 0, 0, 32)
hdr.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
hdr.BorderSizePixel = 0
hdr.Parent = root
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)

local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.new(0.7, 0, 1, 0)
ttl.Position = UDim2.new(0.03, 0, 0, 0)
ttl.BackgroundTransparency = 1
ttl.Text = "My Script v1.2"
ttl.Font = Enum.Font.GothamMedium
ttl.TextSize = 13
ttl.TextColor3 = Color3.fromRGB(230, 235, 245)
ttl.TextXAlignment = Enum.TextXAlignment.Left
ttl.Parent = hdr

-- Кнопка сворачивания
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 24, 0, 24)
minimizeBtn.Position = UDim2.new(1, -58, 0, 4)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 54, 64)
minimizeBtn.Text = "–"
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 15
minimizeBtn.TextColor3 = Color3.fromRGB(220, 225, 235)
minimizeBtn.Parent = hdr
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 5)

-- Кнопка закрытия (полностью)
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(50, 54, 64)
closeBtn.Text = "×"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 15
closeBtn.TextColor3 = Color3.fromRGB(220, 225, 235)
closeBtn.Parent = hdr
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Контейнер для всего, что скрывается при сворачивании
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -32)
body.Position = UDim2.new(0, 0, 0, 32)
body.BackgroundTransparency = 1
body.Parent = root

local side = Instance.new("Frame")
side.Size = UDim2.new(0, 120, 1, 0)
side.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
side.BorderSizePixel = 0
side.Parent = body

local cont = Instance.new("Frame")
cont.Size = UDim2.new(1, -120, 1, 0)
cont.Position = UDim2.new(0, 120, 0, 0)
cont.BackgroundTransparency = 1
cont.Parent = body

-- Состояние сворачивания
local minimized = false
local function setMinimized(v)
    minimized = v
    body.Visible = not v
    root.Size = v and UDim2.new(0, 160, 0, 32) or UDim2.new(0, 480, 0, 340)
    root.Position = v and UDim2.new(0, 20, 0, 20) or UDim2.new(0.5, -240, 0.5, -170)
    ttl.Text = v and "My Script (▸)" or "My Script v1.2"
end

minimizeBtn.MouseButton1Click:Connect(function()
    setMinimized(not minimized)
end)

-- Перетаскивание за заголовок
local drag, di, ds, sp
hdr.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = true; ds = i.Position; sp = root.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drag = false end end)
    end
end)
hdr.InputChanged:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end
end)
game:GetService("UserInputService").InputChanged:Connect(function(i)
    if drag and i == di then
        local d = i.Position - ds
        root.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
end)

-- Вкладки
local tabs = {"Movement", "Farm", "Combat", "Config"}
local btns, pages, active = {}, {}, nil

for i, n in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -10, 0, 28)
    b.Position = UDim2.new(0, 5, 0, 6 + (i - 1) * 32)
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

-- Элементы управления
local function toggle(parent, y, text, cb)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -8, 0, 32)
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
    b.Size = UDim2.new(0, 52, 0, 22)
    b.Position = UDim2.new(1, -58, 0, 5)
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

-- Поле ввода числа + подпись
local function numberInput(parent, y, label, key, minV, maxV)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -8, 0, 32)
    f.Position = UDim2.new(0, 4, 0, y)
    f.BackgroundColor3 = Color3.fromRGB(30, 33, 40)
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.45, 0, 1, 0)
    l.Position = UDim2.new(0, 10, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = label
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextColor3 = Color3.fromRGB(210, 216, 228)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 90, 0, 22)
    box.Position = UDim2.new(1, -96, 0, 5)
    box.BackgroundColor3 = Color3.fromRGB(50, 54, 64)
    box.Text = tostring(cfg[key] or minV)
    box.Font = Enum.Font.Gotham
    box.TextSize = 12
    box.TextColor3 = Color3.fromRGB(230, 235, 245)
    box.Parent = f
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)

    box.FocusLost:Connect(function()
        local v = tonumber(box.Text)
        if v then
            v = math.clamp(v, minV, maxV)
            cfg[key] = v
            box.Text = tostring(v)
        else
            box.Text = tostring(cfg[key] or minV)
        end
    end)
end

-- Movement
local mov = pages["Movement"]
toggle(mov, 4, "Speed Boost", function(on) _G.MyLogic.speed(on) end)
numberInput(mov, 40, "Speed value", "speed", 16, 120)
toggle(mov, 76, "Teleport on/off", function(on)
    if on then _G.MyLogic.tp(cfg.tpX, cfg.tpY, cfg.tpZ) end
end)
numberInput(mov, 112, "TP X", "tpX", -1000, 1000)
numberInput(mov, 148, "TP Y", "tpY", 0, 1000)
numberInput(mov, 184, "TP Z", "tpZ", -1000, 1000)

-- Farm
local frm = pages["Farm"]
toggle(frm, 4, "Auto Collect", function(on) _G.MyLogic.autoCollect(on) end)
numberInput(frm, 40, "Farm radius", "farmRadius", 5, 200)
toggle(frm, 76, "Convert", function(on) if on then _G.MyLogic.convert() end end)
numberInput(frm, 112, "Convert threshold", "autoConvertThreshold", 0.1, 1.0)
toggle(frm, 148, "Auto Planters", function(on) if on then _G.MyLogic.autoPlanters() end end)

-- Combat
local cmb = pages["Combat"]
toggle(cmb, 4, "Auto Boss", function(on) _G.MyLogic.autoBoss(on) end)
toggle(cmb, 40, "Auto Quest", function(on) if on then _G.MyLogic.autoQuest() end end)

-- Config
local cfgPage = pages["Config"]
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -8, 0, 80)
info.Position = UDim2.new(0, 4, 0, 4)
info.BackgroundTransparency = 1
info.Text = "Settings are stored in _G.MyConfig.\nChanges apply immediately.\nClose × = destroy, – = minimize."
info.Font = Enum.Font.Gotham
info.TextSize = 11
info.TextColor3 = Color3.fromRGB(160, 170, 185)
info.TextXAlignment = Enum.TextXAlignment.Left
info.Parent = cfgPage

setTab("Movement")
print("UI loaded v1.2")
