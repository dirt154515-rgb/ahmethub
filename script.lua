-- GITHUB'DA DURACAK OLAN ASIL KOB (Aç-Kapat Özellikli)
local player = game.Players.LocalPlayer
local Lighting = game:GetService("Lighting")

-- Varsayılan (Eski) Hava Ayarlarını Kaydet (Geri çekmek için)
local eskiAmbient = Lighting.Ambient
local eskiOutdoor = Lighting.OutdoorAmbient
local eskiFogColor = Lighting.FogColor
local eskiFogEnd = Lighting.FogEnd

-- 1. EKRANIN ÜSTÜNDEKİ "A" BUTONU
local screen = Instance.new("ScreenGui", player.PlayerGui)
screen.Name = "HackerSistemi"

local aBtn = Instance.new("TextButton", screen)
aBtn.Text = "A"
aBtn.Size = UDim2.new(0, 40, 0, 40)
aBtn.Position = UDim2.new(0.5, -20, 0, 5)
aBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
aBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
aBtn.Font = Enum.Font.SourceSansBold

-- 2. ANA PANEL
local frame = Instance.new("Frame", screen)
frame.Size = UDim2.new(0, 250, 0, 250)
frame.Position = UDim2.new(0.5, -125, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
frame.Visible = false

-- 3. BUTONLAR: AÇ VE GERİ ÇEK
local function createButton(text, pos, color)
    local btn = Instance.new("TextButton", frame)
    btn.Text = text
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    return btn
end

local acBtn = createButton("KIRMIZI HAVAYI AC", UDim2.new(0.05, 0, 0.2, 0), Color3.fromRGB(200, 0, 0))
local kapatBtn = createButton("HAVAYI GERI CEK", UDim2.new(0.05, 0, 0.45, 0), Color3.fromRGB(50, 50, 50))
local premiumBtn = createButton("BELES PREMIUM", UDim2.new(0.05, 0, 0.7, 0), Color3.fromRGB(0, 120, 0))

-- 4. ÇALIŞTIRMA MANTIĞI
aBtn.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)

-- Havayı Kırmızı Yap
acBtn.MouseButton1Click:Connect(function()
    Lighting.Ambient = Color3.fromRGB(255, 0, 0)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 0, 0)
    Lighting.FogColor = Color3.fromRGB(255, 0, 0)
    Lighting.FogEnd = 300
    acBtn.Text = "AKTIF!"
end)

-- Havayı Geri Çek (Eski Haline Getir)
kapatBtn.MouseButton1Click:Connect(function()
    Lighting.Ambient = eskiAmbient
    Lighting.OutdoorAmbient = eskiOutdoor
    Lighting.FogColor = eskiFogColor
    Lighting.FogEnd = eskiFogEnd
    acBtn.Text = "KIRMIZI HAVAYI AC"
    kapatBtn.Text = "GERI CEKILDI!"
    task.wait(1)
    kapatBtn.
