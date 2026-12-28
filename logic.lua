-- Координаты красной пушки (из старых скриптов, нужно проверить)
M.redCannonPos = Vector3.new(-240, 17, 345)

-- Маршрут: красная пушка -> парашют -> поле сосны
local pineConn = nil
function M.pineRoute(on)
    if pineConn then pineConn:Disconnect(); pineConn = nil end
    if not on then return end

    -- 1. Телепорт к красной пушке
    notify("Pine Route", "TP to Red Cannon...")
    M.tp(M.redCannonPos.X, M.redCannonPos.Y, M.redCannonPos.Z)

    task.wait(1.5)

    -- 2. Попытка выстрелить из пушки (событие не подтверждено)
    local E = RS:FindFirstChild("Events")
    local fired = false
    if E then
        for _, v in ipairs(E:GetChildren()) do
            local n = v.Name:lower()
            if n:find("cannon") or n:find("launch") or n:find("shoot") then
                v:FireServer()
                fired = true
                notify("Pine Route", "Fired: " .. v.Name)
                break
            end
        end
    end
    if not fired then
        notify("Pine Route", "Cannon event not found. Press E manually.")
    end

    -- 3. Эмуляция парашюта (двойной прыжок)
    task.wait(0.3)
    local h = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if h then
        h:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait(0.1)
        h:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    -- 4. Ждём планирования и приземления
    task.wait(5)
    notify("Pine Route", "Landed. Check if at Pine Tree Forest.")
end
