-- YUSUF PRO V1 - TAMAMEN ÖZEL TASARIM
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Container = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

-- Menüyü Oluştur ve Ekrana Koy
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "YusufHileMenu"

-- Ana Panel Tasarımı
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30) -- Koyu Gri/Siyah
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 400, 0, 300)
MainFrame.Active = true
MainFrame.Draggable = true -- Menüyü tutup sürükleyebilirsin!

-- Başlık Kısmı
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(200, 0, 0) -- Kırmızı Başlık
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "YUSUF ULTIMATE V1"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20

-- Buton Alanı
Container.Name = "Container"
Container.Parent = MainFrame
Container.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Container.Position = UDim2.new(0, 10, 0, 50)
Container.Size = UDim2.new(0, 380, 0, 240)
Container.CanvasSize = UDim2.new(0, 0, 2, 0)
Container.ScrollBarThickness = 5

UIListLayout.Parent = Container
UIListLayout.Padding = UDim.new(0, 5)

-- BUTON OLUŞTURMA FONKSİYONU (İşini kolaylaştırır)
local function CreateButton(name, callback)
    local Button = Instance.new("TextButton")
    Button.Parent = Container
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Button.Font = Enum.Font.Gotham
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 16
    
    -- Yuvarlak Köşeler
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = Button

    Button.MouseButton1Click:Connect(callback)
end

-- ÖZELLİKLERİ EKLEYELİM
CreateButton("Hız Hilesi (Speed)", function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
end)

CreateButton("Sons
