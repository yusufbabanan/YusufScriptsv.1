local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- ### ANA PENCERE ###
local Window = Rayfield:CreateWindow({
   Name = "Yusuf Ultimate V300 - JAIL UPDATE",
   LoadingTitle = "YUSUFTAN SEVDİKLERİNE",
   LoadingSubtitle = "Sistemler Hazırlanıyor...",
   ConfigurationSaving = { Enabled = false },
   KeySystem = true,
   KeySettings = {
      Title = "GİRİŞ: YUSUFSANAL",
      Subtitle = "Key: YUSUFSANAL",
      Note = "Sadece girişte anahtar istenir.",
      Key = {"YUSUFSANAL"} 
   }
})

-- DEĞİŞKENLER
local SpeedActive = false
local SpeedValue = 50
local Noclip = false
local InfJump = false
local ESPActive = false
local LaggerActive = false
local SelectedPlayer = nil

-- ### SEKME: HAREKET ###
local Tab1 = Window:CreateTab("HAREKET", 4483362458)

Tab1:CreateToggle({
   Name = "Hız Hilesi (50)",
   CurrentValue = false,
   Callback = function(Value) SpeedActive = Value end,
})

Tab1:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Callback = function(Value) InfJump = Value end,
})

Tab1:CreateToggle({
   Name = "Noclip (Duvar Geçme)",
   CurrentValue = false,
   Callback = function(Value) Noclip = Value end,
})

-- ### SEKME: DEV SİSTEMLER & JAIL ###
local TabGod = Window:CreateTab("ANA SİSTEMLER", 4483362458)

TabGod:CreateButton({
   Name = "Infinite Yield (Admin Komutları)",
   Callback = function()
       loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
       Rayfield:Notify({Title = "ADMİN AKTİF", Content = "Infinite Yield Açıldı!", Duration = 5})
   end,
})

TabGod:CreateToggle({
   Name = "Server Lagger",
   CurrentValue = false,
   Callback = function(Value)
       LaggerActive = Value
       if LaggerActive then
           task.spawn(function()
               while LaggerActive do
                   for i = 1, 500 do
                       pcall(function()
                           local p = Instance.new("RemoteEvent", game.ReplicatedStorage)
                           p:Destroy()
                       end)
                   end
                   task.wait(0.1)
               end
           end)
       end
   end,
})

-- JAIL KISMI
local function GetPlayerList()
    local players = {}
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= game.Players.LocalPlayer then table.insert(players, v.Name) end
    end
    return players
end

local Dropdown = TabGod:CreateDropdown({
   Name = "Hapis İçin Oyuncu Seç",
   Options = GetPlayerList(),
   CurrentOption = "",
   Callback = function(Option) SelectedPlayer = Option[1] end,
})

TabGod:CreateButton({
   Name = "Listeyi Yenile",
   Callback = function() Dropdown:Refresh(GetPlayerList()) end,
})

TabGod:CreateButton({
   Name = "SEÇİLENİ HAPSE AT (JAIL)",
   Callback = function()
       if SelectedPlayer then
           local target = game.Players:FindFirstChild(SelectedPlayer)
           if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
               local pos = target.Character.HumanoidRootPart.Position
               local cage = Instance.new("Part", workspace)
               cage.Name = "YusufJailBox"
               cage.Size = Vector3.new(12, 12, 12)
               cage.CFrame = CFrame.new(pos)
               cage.Transparency = 0.6
               cage.BrickColor = BrickColor.new("Bright red")
               cage.Material = Enum.Material.ForceField
               cage.Anchored = true
               cage.CanCollide = true
               Rayfield:Notify({Title = "HAPİS", Content = SelectedPlayer .. " hapsedildi!", Duration = 3})
           end
       end
   end,
})

TabGod:CreateButton({
   Name = "Tüm Hapisleri Boşalt",
   Callback = function()
       for _, v in pairs(workspace:GetChildren()) do
           if v.Name == "YusufJailBox" then v:Destroy() end
       end
   end,
})

-- ### SEKME: GÖRSEL (ESP) ###
local TabVisual = Window:CreateTab("GÖRSEL", 4483362458)

TabVisual:CreateToggle({
   Name = "ESP (Oyuncuları Gör)",
   CurrentValue = false,
   Callback = function(Value)
       ESPActive = Value
       if not ESPActive then
           for _, p in pairs(game.Players:GetPlayers()) do
               if p.Character and p.Character:FindFirstChild("YusufHighlight") then
                   p.Character.YusufHighlight:Destroy()
               end
           end
       end
   end,
})

-- ### DÖNGÜLER ###
game:GetService("UserInputService").JumpRequest:Connect(function()
    if InfJump then game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end
end)

game:GetService("RunService").Stepped:Connect(function()
    if SpeedActive and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = SpeedValue
    end
    if Noclip and game.Players.LocalPlayer.Character then
        for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
    if ESPActive then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= game.Players.LocalPlayer and p.Character and not p.Character:FindFirstChild("YusufHighlight") then
                local hl = Instance.new("Highlight", p.Character)
                hl.Name = "YusufHighlight"
                hl.FillColor = Color3.fromRGB(255, 0, 0)
            end
        end
    end
end)

Rayfield:Notify({Title = "YUSUF V300", Content = "Jail Sistemi ve Max Power Aktif!", Duration = 5})
