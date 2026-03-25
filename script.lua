print("Madi Hub Loading...")

local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

repeat task.wait() until plr and plr.Character and plr:FindFirstChild("PlayerGui")

local settings = {
    autoCollect = false,
    autoSell = false,
    autoUpgrade = false,
    autoRebirth = false,
    tsunamiImmune = false,
    fly = false,
    speedBoost = false,
    speedValue = 60,
    collectRange = 35,
    targetZone = "Celestial",
    dupeEnabled = false,
}

local zones = {
    ["Common"] = CFrame.new(0, 5, 100),
    ["Uncommon"] = CFrame.new(0, 5, 300),
    ["Rare"] = CFrame.new(0, 5, 500),
    ["Epic"] = CFrame.new(0, 5, 800),
    ["Legendary"] = CFrame.new(0, 5, 1100),
    ["Mythical"] = CFrame.new(0, 5, 1400),
    ["Cosmic"] = CFrame.new(0, 5, 1800),
    ["Secret"] = CFrame.new(0, 5, 2200),
    ["Celestial"] = CFrame.new(0, 5, 2600),
}

local gui = Instance.new("ScreenGui")
gui.Name = "MadiHub"
gui.Parent = plr.PlayerGui
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 520)
main.Position = UDim2.new(0.5, -170, 0.5, -260)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
main.BackgroundTransparency = 0.1
main.BorderSizePixel = 0
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
title.Text = "MADI HUB | TSUNAMI"
title.TextColor3 = Color3.fromRGB(255, 80, 120)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = main

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -55)
scroll.Position = UDim2.new(0, 5, 0, 50)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 6)
layout.Parent = scroll

local function addBtn(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 50)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 15
    btn.Font = Enum.Font.Gotham
    btn.Parent = scroll
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function addSlider(label, minV, maxV, defaultV, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 70)
    frame.BackgroundTransparency = 1
    frame.Parent = scroll
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 25)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. ": " .. defaultV
    lbl.TextColor3 = Color3.fromRGB(200,200,200)
    lbl.TextSize = 14
    lbl.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(55,55,70)
    btn.Text = tostring(defaultV)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 16
    btn.Parent = frame
    
    local vals = {}
    for v = minV, maxV, (maxV-minV)/8 do vals[#vals+1] = math.floor(v) end
    local idx = 1
    for i,v in ipairs(vals) do if v >= defaultV then idx = i; break end end
    
    btn.MouseButton1Click:Connect(function()
        idx = idx % #vals + 1
        local val = vals[idx]
        btn.Text = tostring(val)
        lbl.Text = label .. ": " .. val
        callback(val)
    end)
end

local function addDropdown(label, options, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 70)
    frame.BackgroundTransparency = 1
    frame.Parent = scroll
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 25)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. ": " .. default
    lbl.TextColor3 = Color3.fromRGB(200,200,200)
    lbl.TextSize = 14
    lbl.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(55,55,70)
    btn.Text = default
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 16
    btn.Parent = frame
    
    local idx = 1
    for i, opt in ipairs(options) do if opt == default then idx = i; break end end
    
    btn.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        local val = options[idx]
        btn.Text = val
        lbl.Text = label .. ": " .. val
        callback(val)
    end)
end

local function refreshUI()
    for _, c in pairs(scroll:GetChildren()) do
        if c:IsA("TextButton") or c:IsA("Frame") then c:Destroy() end
    end
    
    addBtn("AUTO COLLECT: " .. (settings.autoCollect and "ON" or "OFF"), function()
        settings.autoCollect = not settings.autoCollect
        refreshUI()
    end)
    
    addBtn("AUTO SELL: " .. (settings.autoSell and "ON" or "OFF"), function()
        settings.autoSell = not settings.autoSell
        refreshUI()
    end)
    
    addBtn("AUTO UPGRADE: " .. (settings.autoUpgrade and "ON" or "OFF"), function()
        settings.autoUpgrade = not settings.autoUpgrade
        refreshUI()
    end)
    
    addBtn("AUTO REBIRTH: " .. (settings.autoRebirth and "ON" or "OFF"), function()
        settings.autoRebirth = not settings.autoRebirth
        refreshUI()
    end)
    
    addBtn("TSUNAMI IMMUNE: " .. (settings.tsunamiImmune and "ON" or "OFF"), function()
        settings.tsunamiImmune = not settings.tsunamiImmune
        refreshUI()
    end)
    
    addBtn("FLY: " .. (settings.fly and "ON" or "OFF"), function()
        settings.fly = not settings.fly
        if not settings.fly and plr.Character and plr.Character:FindFirstChild("Humanoid") then
            plr.Character.Humanoid.PlatformStand = false
        end
        refreshUI()
    end)
    
    addBtn("SPEED BOOST: " .. (settings.speedBoost and "ON" or "OFF"), function()
        settings.speedBoost = not settings.speedBoost
        if not settings.speedBoost and plr.Character and plr.Character:FindFirstChild("Humanoid") then
            plr.Character.Humanoid.WalkSpeed = 16
        end
        refreshUI()
    end)
    
    addSlider("SPEED VALUE", 30, 200, settings.speedValue, function(v)
        settings.speedValue = v
        if settings.speedBoost and plr.Character and plr.Character:FindFirstChild("Humanoid") then
            plr.Character.Humanoid.WalkSpeed = v
        end
    end)
    
    addSlider("COLLECT RANGE", 10, 100, settings.collectRange, function(v)
        settings.collectRange = v
    end)
    
    addDropdown("TELEPORT ZONE", {"Common","Uncommon","Rare","Epic","Legendary","Mythical","Cosmic","Secret","Celestial"}, settings.targetZone, function(v)
        settings.targetZone = v
    end)
    
    addBtn("TELEPORT NOW", function()
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            plr.Character.HumanoidRootPart.CFrame = zones[settings.targetZone]
        end
    end)
    
    addBtn("DUPLICATE BRAINROTS", function()
        settings.dupeEnabled = true
        task.wait(0.5)
        settings.dupeEnabled = false
    end)
    
    local canvasHeight = (#scroll:GetChildren() + 2) * 75
    scroll.CanvasSize = UDim2.new(0, 0, 0, canvasHeight)
end

refreshUI()

-- Animation on load
local splash = Instance.new("Frame")
splash.Size = UDim2.new(0, 200, 0, 100)
splash.Position = UDim2.new(0.5, -100, 0.5, -50)
splash.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
splash.BackgroundTransparency = 1
splash.BorderSizePixel = 0
splash.Parent = gui

local splashText = Instance.new("TextLabel")
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "MADI HUB"
splashText.TextColor3 = Color3.fromRGB(255, 100, 150)
splashText.TextSize = 28
splashText.Font = Enum.Font.GothamBold
splashText.Parent = splash

splash:TweenSize(UDim2.new(0, 300, 0, 120), "Out", "Sine", 0.5, true)
TweenService:Create(splashText, TweenInfo.new(0.5), {TextColor3 = Color3.fromRGB(255, 200, 100)}):Play()
task.wait(1)
TweenService:Create(splash, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
TweenService:Create(splashText, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
task.wait(0.3)
splash:Destroy()

-- Core functions
local function collectBrainrots()
    if not settings.autoCollect then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (string.lower(v.Name):find("brainrot") or v:FindFirstChild("Brainrot")) then
            local dist = (v.Position - hrp.Position).Magnitude
            if dist <= settings.collectRange then
                firetouchinterest(hrp, v, 0)
                firetouchinterest(hrp, v, 1)
            end
        end
    end
end

local function autoSell()
    if not settings.autoSell then return end
    for _, v in pairs(plr.PlayerGui:GetDescendants()) do
        if v:IsA("TextButton") and (v.Text:lower():find("sell") or v.Text:lower():find("vender")) then
            v:Fire()
        end
    end
end

local function autoUpgrade()
    if not settings.autoUpgrade then return end
    for _, v in pairs(plr.PlayerGui:GetDescendants()) do
        if v:IsA("TextButton") and (v.Text:lower():find("speed") or v.Text:lower():find("upgrade")) then
            v:Fire()
        end
    end
end

local function autoRebirth()
    if not settings.autoRebirth then return end
    for _, v in pairs(plr.PlayerGui:GetDescendants()) do
        if v:IsA("TextButton") and v.Text:lower():find("rebirth") then
            v:Fire()
        end
    end
end

local function tsunamiImmunity()
    if not settings.tsunamiImmune then return end
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and (v.Name:lower():find("tsunami") or v.Name:lower():find("wave")) then
            v.CanCollide = false
            v.Transparency = 1
        end
    end
end

local flyActive = false
local flyBodyVelocity = nil
local flyConnection = nil

local function startFly()
    if flyActive then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    if not hrp or not humanoid then return end
    
    humanoid.PlatformStand = true
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(1,1,1) * 1e6
    flyBodyVelocity.Parent = hrp
    
    local keys = {W=false, A=false, S=false, D=false, Space=false}
    flyConnection = RunService.RenderStepped:Connect(function()
        if not settings.fly or not hrp.Parent then
            if flyConnection then flyConnection:Disconnect() end
            if flyBodyVelocity then flyBodyVelocity:Destroy() end
            if humanoid then humanoid.PlatformStand = false end
            flyActive = false
            return
        end
        local vel = Vector3.new(0,0,0)
        local speed = 80
        if keys.W then vel = vel + hrp.CFrame.LookVector * speed end
        if keys.S then vel = vel - hrp.CFrame.LookVector * speed end
        if keys.D then vel = vel + hrp.CFrame.RightVector * speed end
        if keys.A then vel = vel - hrp.CFrame.RightVector * speed end
        if keys.Space then vel = vel + Vector3.new(0, speed, 0) end
        flyBodyVelocity.Velocity = vel
    end)
    
    local inputBegan = UserInputService.InputBegan:Connect(function(i, gp)
        if gp then return end
        if i.KeyCode == Enum.KeyCode.W then keys.W = true
        elseif i.KeyCode == Enum.KeyCode.A then keys.A = true
        elseif i.KeyCode == Enum.KeyCode.S then keys.S = true
        elseif i.KeyCode == Enum.KeyCode.D then keys.D = true
        elseif i.KeyCode == Enum.KeyCode.Space then keys.Space = true
        end
    end)
    local inputEnded = UserInputService.InputEnded:Connect(function(i)
        if i.KeyCode == Enum.KeyCode.W then keys.W = false
        elseif i.KeyCode == Enum.KeyCode.A then keys.A = false
        elseif i.KeyCode == Enum.KeyCode.S then keys.S = false
        elseif i.KeyCode == Enum.KeyCode.D then keys.D = false
        elseif i.KeyCode == Enum.KeyCode.Space then keys.Space = false
        end
    end)
    
    flyConnection.OnDisconnect = function()
        inputBegan:Disconnect()
        inputEnded:Disconnect()
        if flyBodyVelocity then flyBodyVelocity:Destroy() end
        if humanoid then humanoid.PlatformStand = false end
        flyActive = false
    end
    flyActive = true
end

local function stopFly()
    if flyConnection then flyConnection:Disconnect() end
    if flyBodyVelocity then flyBodyVelocity:Destroy() end
    local char = plr.Character
    local humanoid = char and char:FindFirstChild("Humanoid")
    if humanoid then humanoid.PlatformStand = false end
    flyActive = false
end

local function speedBoost()
    if not settings.speedBoost then return end
    local humanoid = plr.Character and plr.Character:FindFirstChild("Humanoid")
    if humanoid then humanoid.WalkSpeed = settings.speedValue end
end

local function duplicateBrainrots()
    if not settings.dupeEnabled then return end
    for _, v in pairs(plr.Backpack:GetChildren()) do
        if v:IsA("Tool") and string.lower(v.Name):find("brainrot") then
            v:Clone().Parent = plr.Backpack
        end
    end
    for _, v in pairs(plr.Character:GetChildren()) do
        if v:IsA("Tool") and string.lower(v.Name):find("brainrot") then
            v:Clone().Parent = plr.Backpack
        end
    end
end

local lastCollect = 0
local lastAction = 0

RunService.RenderStepped:Connect(function()
    local now = tick()
    if settings.autoCollect and now - lastCollect >= 0.2 then
        collectBrainrots()
        lastCollect = now
    end
    if now - lastAction >= 1 then
        if settings.autoSell then autoSell() end
        if settings.autoUpgrade then autoUpgrade() end
        if settings.autoRebirth then autoRebirth() end
        if settings.tsunamiImmune then tsunamiImmunity() end
        if settings.speedBoost then speedBoost() end
        if settings.dupeEnabled then duplicateBrainrots() end
        lastAction = now
    end
end)

task.spawn(function()
    while true do
        if settings.fly and not flyActive then startFly()
        elseif not settings.fly and flyActive then stopFly()
        end
        task.wait(0.5)
    end
end)

local dragging = false
local dragStart, startPos
title.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = i.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("Madi Hub Ready")
