-- [[ AHMETHUB × GEMINI v4.0 - ICE HUB ULTIMATE EDITION ]] --
local LP = game:GetService("Players").LocalPlayer
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

-- Eski menüleri temizle
if LP.PlayerGui:FindFirstChild("AhmetHubV4") then 
    LP.PlayerGui.AhmetHubV4:Destroy() 
end

local sg = Instance.new("ScreenGui")
sg.Name = "AhmetHubV4"
sg.Parent = LP.PlayerGui
sg.ResetOnSpawn = false

-- --- 1. INTRO SPLASH EKRANI ---
local splashFrame = Instance.new("Frame")
splashFrame.Size = UDim2.new(1, 0, 1, 0)
splashFrame.BackgroundColor3 = Color3.fromRGB(5, 8, 15)
splashFrame.BackgroundTransparency = 0
splashFrame.Parent = sg

local splashText = Instance.new("TextLabel")
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "AHMETHUB × GEMINI (ICE EDITION)"
splashText.TextColor3 = Color3.fromRGB(0, 220, 255)
splashText.TextSize = 0
splashText.Font = Enum.Font.GothamBold
splashText.Parent = splashFrame

TweenService:Create(splashText, TweenInfo.new(1.2, Enum.EasingStyle.QuartOut), {TextSize = 32}):Play()
task.wait(1.8)
TweenService:Create(splashFrame, TweenInfo.new(0.8), {BackgroundTransparency = 1}):Play()
TweenService:Create(splashText, TweenInfo.new(0.8), {TextTransparency = 1}):Play()
task.wait(0.8)
splashFrame:Destroy()

-- --- 2. ANA PANEL ---
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 280, 0, 440)
main.Position = UDim2.new(0.5, -140, 0.3, -220)
main.BackgroundColor3 = Color3.fromRGB(12, 14, 20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Thickness = 2.5
stroke.Color = Color3.fromRGB(0, 200, 255)
stroke.Parent = main

-- RGB Döngüsü
task.spawn(function()
    while task.wait(0.03) do
        stroke.Color = Color3.fromHSV(tick() % 4 / 4, 0.8, 1)
    end
end)

-- BAŞLIK
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Text = "AHMETHUB × GEMINI v4.0"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.BackgroundTransparency = 1
title.Parent = main

-- KAYDIRILABİLİR LİSTE (SCROLLING FRAME)
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 1, -55)
scroll.Position = UDim2.new(0, 10, 0, 45)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 4.5, 0)
scroll.ScrollBarThickness = 3
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Parent = scroll
layout.Padding = UDim.new(0, 6)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function addCategory(name)
    local cat = Instance.new("TextLabel")
    cat.Size = UDim2.new(0.95, 0, 0, 25)
    cat.BackgroundTransparency = 1
    cat.Text = "--- " .. name .. " ---"
    cat.TextColor3 = Color3.fromRGB(0, 220, 255)
    cat.Font = Enum.Font.GothamBold
    cat.TextSize = 12
    cat.Parent = scroll
end

local function addBtn(name, color, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.95, 0, 0, 36)
    btn.BackgroundColor3 = color
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = scroll
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    
    btn.MouseButton1Click:Connect(func)
end

-- ==================== ÖZELLİKLER (ICE HUB MODLARI) ====================

-- 1. HAREKET MODLARI
addCategory("HAREKET MODLARI")

local flying = false
local flySpeed = 60
addBtn("Uçma Modu (Fly): AÇ/KAPAT", Color3.fromRGB(130, 0, 220), function()
    flying = not flying
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    if flying then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "GeminiFly"
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = root
        
        task.spawn(function()
            while flying and root:FindFirstChild("GeminiFly") do
                bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * flySpeed
                task.wait()
            end
            if bv then bv:Destroy() end
        end)
    else
        if root:FindFirstChild("GeminiFly") then
            root.GeminiFly:Destroy()
        end
    end
end)

local noclip = false
addBtn("Duvarlardan Geçme (Noclip)", Color3.fromRGB(80, 80, 80), function()
    noclip = not noclip
    RunService.Stepped:Connect(function()
        if noclip and LP.Character then
            for _, v in pairs(LP.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end)
end)

addBtn("Süper Hız (Speed 120)", Color3.fromRGB(0, 140, 255), function()
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid.WalkSpeed = 120
    end
end)

addBtn("Süper Zıplama (Jump 150)", Color3.fromRGB(0, 200, 100), function()
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid.JumpPower = 150
        LP.Character.Humanoid.UseJumpPower = true
    end
end)

-- 2. BROOKHAVEN IŞINLANMA (TELEPORT)
addCategory("IŞINLANMA (TELEPORT)")

local function tpTo(cframe)
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame = cframe
    end
end

addBtn("Işınlan: Spawn (Merkez)", Color3.fromRGB(40, 120, 180), function()
    tpTo(CFrame.new(-25, 18, 25))
end)

addBtn("Işınlan: Banka", Color3.fromRGB(40, 120, 180), function()
    tpTo(CFrame.new(-20, 18, 160))
end)

addBtn("Işınlan: Polis Karakolu", Color3.fromRGB(40, 120, 180), function()
    tpTo(CFrame.new(-120, 18, 100))
end)

addBtn("Işınlan: Gizli Sığınak (Bunker)", Color3.fromRGB(40, 120, 180), function()
    tpTo(CFrame.new(60, -30, 200))
end)

-- 3. GÖRSEL & ESP
addCategory("GÖRSEL & ESP")

local espActive = false
addBtn("Oyuncu Görme (ESP Highlight)", Color3.fromRGB(0, 180, 220), function()
    espActive = not espActive
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= LP and player.Character then
            if espActive then
                if not player.Character:FindFirstChild("IceESP") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "IceESP"
                    hl.FillColor = Color3.fromRGB(0, 255, 255)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.Parent = player.Character
                end
            else
                if player.Character:FindFirstChild("IceESP") then
                    player.Character.IceESP:Destroy()
                end
            end
        end
    end
end)

addBtn("Gece Görüşü (FullBright)", Color3.fromRGB(200, 180, 0), function()
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
end)

-- 4. AVATAR & DÜZENLEME
addCategory("AVATAR MODLARI")

addBtn("Karakter Boyutu: Dev (Big)", Color3.fromRGB(180, 60, 60), function()
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        local hum = LP.Character.Humanoid
        if hum:FindFirstChild("BodyHeightScale") then hum.BodyHeightScale.Value = 2 end
        if hum:FindFirstChild("BodyWidthScale") then hum.BodyWidthScale.Value = 2 end
    end
end)

addBtn("Karakter Boyutu: Cüce (Tiny)", Color3.fromRGB(180, 60, 60), function()
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        local hum = LP.Character.Humanoid
        if hum:FindFirstChild("BodyHeightScale") then hum.BodyHeightScale.Value = 0.5 end
        if hum:FindFirstChild("BodyWidthScale") then hum.BodyWidthScale.Value = 0.5 end
    end
end)

-- 5. SİSTEM & KAPANMA
addCategory("SİSTEM")

addBtn("Sıfırla / Normale Dön", Color3.fromRGB(80, 80, 80), function()
    flying = false
    noclip = false
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        if LP.Character.HumanoidRootPart:FindFirstChild("GeminiFly") then
            LP.Character.HumanoidRootPart.GeminiFly:Destroy()
        end
    end
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid.WalkSpeed = 16
        LP.Character.Humanoid.JumpPower = 50
    end
end)

addBtn("Menüyü Kapat", Color3.fromRGB(200, 40, 40), function()
    sg:Destroy()
end)

