local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Yusuf'un Özel Menüsü",
   LoadingTitle = "Yusuf Sunar...",
   LoadingSubtitle = "by Yusuf",
   ConfigurationSaving = { Enabled = false },
   KeySystem = true, 
   KeySettings = {
      Title = "Yusuf'un Menüsü - Giriş",
      Subtitle = "Lütfen Anahtarı Giriniz",
      Note = "ANAHTAR: YUSUFUN RÜYASI", 
      FileName = "YusufKey",
      SaveKey = false, 
      GrabKeyFromSite = false,
      Key = {"YUSUFUN RÜYASI"} 
   }
})

-- 1. SEKME: Karakter & Hareket
local Tab = Window:CreateTab("Karakter & Hareket", 4483362458)
Tab:CreateSlider({
   Name = "Yürüme Hızı",
   Range = {16, 300},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
      if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

local Flying = false
Tab:CreateToggle({
   Name = "Uçma (Fly)",
   CurrentValue = false,
   Callback = function(Value)
      Flying = Value
      local lp = game.Players.LocalPlayer
      local char = lp.Character or lp.CharacterAdded:Wait()
      local root = char:WaitForChild("HumanoidRootPart")
      if Flying then
         local bv = Instance.new("BodyVelocity", root)
         bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
         bv.Velocity = Vector3.new(0,0,0)
         bv.Name = "YusufFly"
         local bg = Instance.new("BodyGyro", root)
         bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
         bg.P = 10000
         bg.Name = "YusufGyro"
         task.spawn(function()
            while Flying do
               if char.Humanoid.MoveDirection.Magnitude > 0 then
                  bv.Velocity = game.Workspace.CurrentCamera.CFrame.LookVector * 100
               else
                  bv.Velocity = Vector3.new(0, 0, 0)
               end
               bg.CFrame = game.Workspace.CurrentCamera.CFrame
               task.wait()
            end
            if root:FindFirstChild("YusufFly") then root.YusufFly:Destroy() end
            if root:FindFirstChild("YusufGyro") then root.YusufGyro:Destroy() end
         end)
      else
         if root:FindFirstChild("YusufFly") then root.YusufFly:Destroy() end
         if root:FindFirstChild("YusufGyro") then root.YusufGyro:Destroy() end
      end
   end,
})

-- 2. SEKME: Gelişmiş Hileler (Full Paket)
local AdvTab = Window:CreateTab("Gelişmiş Hileler", 4483362458)

AdvTab:CreateToggle({
   Name = "ESP (Oyuncuları Gör)",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer and player.Character then
               local highlight = Instance.new("Highlight", player.Character)
               highlight.Name = "YusufESP"
               highlight.FillColor = Color3.fromRGB(255, 0, 0)
            end
         end
      else
         for _, player in pairs(game.Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("YusufESP") then
               player.Character.YusufESP:Destroy()
            end
         end
      end
   end,
})

local Noclip = false
AdvTab:CreateToggle({
   Name = "Noclip (Duvar Geçme)",
   CurrentValue = false,
   Callback = function(Value)
      Noclip = Value
      game:GetService("RunService").Stepped:Connect(function()
         if Noclip and game.Players.LocalPlayer.Character then
            for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
               if v:IsA("BasePart") then v.CanCollide = false end
            end
         end
      end)
   end,
})

AdvTab:CreateToggle({
   Name = "Görünmezlik (Invis)",
   CurrentValue = false,
   Callback = function(Value)
      local char = game.Players.LocalPlayer.Character
      if char then
         for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("Decal") then
               v.Transparency = Value and 1 or 0
               if v.Name == "HumanoidRootPart" then v.Transparency = 1 end
            end
         end
      end
   end,
})

-- 3. SEKME: Aimbot
local AimTab = Window:CreateTab("Aimbot", 4483362458)
local AimbotEnabled = false
AimTab:CreateToggle({
   Name = "Aimbot (Yakına Kilitlen)",
   CurrentValue = false,
   Callback = function(Value)
      AimbotEnabled = Value
      task.spawn(function()
         while AimbotEnabled do
            local nearest = nil
            local dist = math.huge
            for _, p in pairs(game.Players:GetPlayers()) do
               if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                  local d = (p.Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                  if d < dist then dist = d nearest = p end
               end
            end
            if nearest then
               game.Workspace.CurrentCamera.CFrame = CFrame.new(game.Workspace.CurrentCamera.CFrame.Position, nearest.Character.HumanoidRootPart.Position)
            end
            task.wait()
         end
      end)
   end,
})

-- 4. SEKME: Sohbet Spammer
local ChatTab = Window:CreateTab("Sohbet Spammer", 4483362458)
local SpamText = "MADE BY YUSUF"
local IsSpamming = false

ChatTab:CreateToggle({
   Name = "Spam Başlat/Durdur",
   CurrentValue = false,
   Callback = function(Value)
      IsSpamming = Value
      task.spawn(function()
         while IsSpamming do
            if game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.TextChatService then
               game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(SpamText)
            else
               game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayAtWindow:FireServer(SpamText, "All")
            end
            task.wait(3)
         end
      end)
   end,
})

ChatTab:CreateButton({
   Name = "Mod 1: MADE BY YUSUF",
   Callback = function()
      SpamText = "MADE BY YUSUF"
   end,
})

ChatTab:CreateInput({
   Name = "Mod 2: Özel Mesaj Yaz",
   PlaceholderText = "Buraya yaz...",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      SpamText = Text
   end,
})

Rayfield:Init()
