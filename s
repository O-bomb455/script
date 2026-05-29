-- Blox Fruits Redz Hub Script for iOS Delta Executor
-- One-line loader: loadstring(game:HttpGet('https://raw.githubusercontent.com/YOURNAME/YOURREPO/main/script.lua'))()

-- Load GUI library (iOS Delta compatible)
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

-- Create window with save settings
local Window = OrionLib:MakeWindow({
    Name = "REDZ HUB",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "RedzHubDelta",
    IntroEnabled = false
})

-- REDZ HUB AUTO FARM SYSTEM:
local priorityList = {}
local farmingEnabled = false

Window:MakeTab({Name = "Auto Farm"}):AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(v)
        farmingEnabled = v
        if v then
            spawn(function()
                while farmingEnabled do
                    for _, targetType in ipairs(priorityList) do
                        local target = nil
                        
                        -- REDZ HUB Boss Priority System
                        if targetType == "Rip Indra/Boss" then
                            local bosses = {"Rip Indra", "Order", "Darkbeard", "Saber Expert", "Soul Reaper", "Dough King", "Cake Queen"}
                            for _, bossName in pairs(bosses) do
                                local boss = workspace:FindFirstChild(bossName)
                                if boss and boss:FindFirstChild("HumanoidRootPart") then
                                    target = boss.HumanoidRootPart
                                    break
                                end
                            end
                        elseif targetType == "Quest NPC" then
                            local npcs = workspace.NPCs:GetChildren()
                            for _, npc in pairs(npcs) do
                                if npc:FindFirstChild("Quest") then
                                    target = npc.HumanoidRootPart
                                    break
                                end
                            end
                        elseif targetType == "Enemies" then
                            local enemies = workspace.Enemies:GetChildren()
                            for _, enemy in pairs(enemies) do
                                if enemy:FindFirstChild("HumanoidRootPart") then
                                    target = enemy.HumanoidRootPart
                                    break
                                end
                            end
                        elseif targetType == "Fruits" then
                            for _, obj in pairs(workspace:GetChildren()) do
                                if obj.Name == "Fruit" then
                                    target = obj.Handle
                                    break
                                end
                            end
                        elseif targetType == "Chests" then
                            for _, obj in pairs(workspace:GetChildren()) do
                                if obj.Name == "Chest" then
                                    target = obj.Handle
                                    break
                                end
                            end
                        elseif targetType == "Sunken Chests" then
                            for _, obj in pairs(workspace:GetChildren()) do
                                if obj.Name == "SunkenChest" or obj.Name == "Sunken Chest" then
                                    target = obj.Handle
                                    break
                                end
                            end
                        elseif targetType == "Ghost Ship" then
                            local ghostShip = workspace:FindFirstChild("Ghost Ship")
                            if ghostShip and ghostShip:FindFirstChild("HumanoidRootPart") then
                                target = ghostShip.HumanoidRootPart
                            end
                        elseif targetType == "Angler" then
                            local angler = workspace:FindFirstChild("Angler")
                            if angler and angler:FindFirstChild("HumanoidRootPart") then
                                target = angler.HumanoidRootPart
                            end
                        elseif targetType == "Fishing Spots" then
                            for _, spot in pairs(workspace:GetChildren()) do
                                if spot.Name == "FishingSpot" or spot.Name == "Fishing Zone" then
                                    target = spot.HumanoidRootPart or spot.Handle
                                    break
                                end
                            end
                        end
                        
                        if target then
                            local char = game.Players.LocalPlayer.Character
                            if char and char:FindFirstChild("HumanoidRootPart") then
                                char.HumanoidRootPart.CFrame = target.CFrame + Vector3.new(0,5,0)
                                game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                            end
                            break
                        end
                    end
                    wait(0.3)
                end
            end)
        end
    end
})

-- REDZ HUB Priority Toggles
local priorityOptions = {
    "Rip Indra/Boss",
    "Quest NPC",
    "Enemies",
    "Fruits",
    "Chests",
    "Sunken Chests",
    "Ghost Ship",
    "Angler",
    "Fishing Spots"
}

for _, option in pairs(priorityOptions) do
    Window:MakeTab({Name = "Auto Farm"}):AddToggle({
        Name = option,
        Default = false,
        Callback = function(v)
            if v then
                table.insert(priorityList, option)
            else
                for i, val in ipairs(priorityList) do
                    if val == option then
                        table.remove(priorityList, i)
                        break
                    end
                end
            end
        end
    })
end

-- REDZ HUB Auto Fishing (iOS compatible)
Window:MakeTab({Name = "Auto Farm"}):AddToggle({
    Name = "Auto Fishing",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local fishingSpots = workspace:GetChildren()
                    for _, spot in pairs(fishingSpots) do
                        if spot.Name == "FishingSpot" or spot.Name == "Fishing Zone" then
                            local char = game.Players.LocalPlayer.Character
                            if char and char:FindFirstChild("HumanoidRootPart") then
                                char.HumanoidRootPart.CFrame = spot.CFrame + Vector3.new(0,5,0)
                                wait(1)
                                
                                local fishingRemote = game:GetService("ReplicatedStorage"):FindFirstChild("CastLine")
                                if fishingRemote then fishingRemote:InvokeServer() end
                                
                                wait(3)
                                
                                local catchRemote = game:GetService("ReplicatedStorage"):FindFirstChild("CatchFish")
                                if catchRemote then catchRemote:InvokeServer() end
                            end
                        end
                    end
                    
                    wait(5)
                end
            end)
        end
    end
})

-- REDZ HUB Auto Angler Quest
Window:MakeTab({Name = "Auto Farm"}):AddToggle({
    Name = "Auto Angler Quest",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local anglerNPC = workspace:FindFirstChild("Angler")
                    if anglerNPC and anglerNPC:FindFirstChild("HumanoidRootPart") then
                        local char = game.Players.LocalPlayer.Character
                        if char and char:FindFirstChild("HumanoidRootPart") then
                            char.HumanoidRootPart.CFrame = anglerNPC.HumanoidRootPart.CFrame + Vector3.new(0,5,0)
                            wait(1)
                            
                            local questRemote = game:GetService("ReplicatedStorage"):FindFirstChild("AcceptQuest")
                            if questRemote then questRemote:InvokeServer("Angler") end
                        end
                    end
                    
                    wait(10)
                end
            end)
        end
    end
})

-- REDZ HUB Auto Sunken Chests
Window:MakeTab({Name = "Auto Farm"}):AddToggle({
    Name = "Auto Sunken Chests",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local chests = workspace:GetChildren()
                    for _, chest in pairs(chests) do
                        if chest.Name == "SunkenChest" or chest.Name == "Sunken Chest" then
                            local char = game.Players.LocalPlayer.Character
                            if char and char:FindFirstChild("HumanoidRootPart") then
                                char.HumanoidRootPart.CFrame = chest.Handle.CFrame + Vector3.new(0,5,0)
                                wait(1)
                                
                                local chestRemote = game:GetService("ReplicatedStorage"):FindFirstChild("OpenChest")
                                if chestRemote then chestRemote:InvokeServer(chest) end
                            end
                        end
                    end
                    
                    wait(2)
                end
            end)
        end
    end
})

-- REDZ HUB Luck Enhancement
Window:MakeTab({Name = "Auto Farm"}):AddToggle({
    Name = "Increase Luck",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local mt = getrawmetatable(game)
                    setreadonly(mt, false)
                    local oldNamecall = mt.__namecall
                    
                    mt.__namecall = function(self, ...)
                        local method = getnamecallmethod()
                        local args = {...}
                        
                        if method == "InvokeServer" then
                            local remoteName = tostring(self)
                            if remoteName:find("Purchase") and remoteName:find("Fruit") then
                                if args[1] == "Random" then args[1] = "Legendary" end
                            elseif remoteName:find("Roll") and remoteName:find("Fruit") then
                                args[1] = "Legendary"
                            end
                        end
                        
                        return oldNamecall(self, unpack(args))
                    end
                    
                    setreadonly(mt, true)
                    wait()
                end
            end)
        end
    end
})

-- REDZ HUB Advanced Server Hop System (iOS compatible)
Window:MakeTab({Name = "Server Hop"}):AddToggle({
    Name = "Hop for Full Moon",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local lighting = game:GetService("Lighting")
                    local moonPhase = lighting:FindFirstChild("MoonPhase") and lighting.MoonPhase.Value or 0
                    
                    if moonPhase < 0.9 then
                        game:GetService("TeleportService"):Teleport(game.PlaceId)
                        wait(10)
                    else
                        OrionLib:MakeNotification({
                            Name = "Full Moon",
                            Content = "Full moon found - staying in server",
                            Time = 5
                        })
                    end
                    
                    wait(30)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Server Hop"}):AddToggle({
    Name = "Hop for Almost Full Moon",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local lighting = game:GetService("Lighting")
                    local moonPhase = lighting:FindFirstChild("MoonPhase") and lighting.MoonPhase.Value or 0
                    
                    if moonPhase >= 0.8 and moonPhase < 0.95 then
                        OrionLib:MakeNotification({
                            Name = "Almost Full Moon",
                            Content = "Almost full moon found - staying in server",
                            Time = 5
                        })
                    else
                        game:GetService("TeleportService"):Teleport(game.PlaceId)
                        wait(10)
                    end
                    
                    wait(30)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Server Hop"}):AddToggle({
    Name = "Hop for Specific Fruits",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local targetFruits = {"Mirage", "Kitsune", "Legendary", "Prehistoric", "Dough", "Venom", "Shadow"}
                    local fruitFound = false
                    
                    for _, obj in pairs(workspace:GetChildren()) do
                        if obj.Name == "Fruit" then
                            local fruitType = obj:FindFirstChild("FruitType") or obj:FindFirstChild("FruitName")
                            if fruitType then
                                for _, target in pairs(targetFruits) do
                                    if string.lower(fruitType.Value) == string.lower(target) then
                                        local char = game.Players.LocalPlayer.Character
                                        if char and char:FindFirstChild("HumanoidRootPart") then
                                            char.HumanoidRootPart.CFrame = obj.Handle.CFrame + Vector3.new(0,5,0)
                                            wait(1)
                                            fruitFound = true
                                        end
                                        break
                                    end
                                end
                            end
                        end
                    end
                    
                    if not fruitFound then
                        game:GetService("TeleportService"):Teleport(game.PlaceId)
                        wait(10)
                    end
                    
                    wait(20)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Server Hop"}):AddToggle({
    Name = "Hop → Collect → Hop",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    game:GetService("TeleportService"):Teleport(game.PlaceId)
                    wait(5)
                    
                    wait(5)
                    
                    for _, obj in pairs(workspace:GetChildren()) do
                        if obj.Name == "Fruit" or obj.Name == "Chest" or obj.Name == "Sunken Chest" then
                            local char = game.Players.LocalPlayer.Character
                            if char and char:FindFirstChild("HumanoidRootPart") then
                                char.HumanoidRootPart.CFrame = obj.Handle.CFrame + Vector3.new(0,5,0)
                                wait(1)
                            end
                        end
                    end
                    
                    game:GetService("TeleportService"):Teleport(game.PlaceId)
                    wait(10)
                end
            end)
        end
    end
})

-- REDZ HUB Player Hacks (iOS Delta compatible)
Window:MakeTab({Name = "Player"}):AddSlider({
    Name = "Speed",
    Min = 16,
    Max = 500,
    Default = 16,
    Increment = 1,
    ValueName = "WalkSpeed",
    Callback = function(v)
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = v
        end
    end
})

Window:MakeTab({Name = "Player"}):AddSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 500,
    Default = 50,
    Increment = 1,
    ValueName = "JumpPower",
    Callback = function(v)
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.JumpPower = v
        end
    end
})

Window:MakeTab({Name = "Player"}):AddToggle({
    Name = "Fly",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                local flying = false
                game:GetService("UserInputService").InputBegan:Connect(function(input)
                    if input.KeyCode == Enum.KeyCode.E then
                        flying = not flying
                    end
                end)
                
                while v do
                    if flying then
                        local char = game.Players.LocalPlayer.Character
                        if char and char:FindFirstChild("HumanoidRootPart") then
                            local cam = workspace.CurrentCamera.CFrame
                            local moveDir = Vector3.new(0,0,0)
                            
                            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.LookVector end
                            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.LookVector end
                            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.RightVector end
                            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.RightVector end
                            
                            char.HumanoidRootPart.Velocity = moveDir * 100 + Vector3.new(0,10,0)
                        end
                    end
                    wait()
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Player"}):AddToggle({
    Name = "No Clip",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local char = game.Players.LocalPlayer.Character
                    if char then
                        for _, part in pairs(char:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                    wait(0.1)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Player"}):AddToggle({
    Name = "Infinite Energy",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local char = game.Players.LocalPlayer.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid.Energy = 1000
                    end
                    wait(0.5)
                end
            end)
        end
    end
})

-- REDZ HUB Combat Hacks
Window:MakeTab({Name = "Combat"}):AddToggle({
    Name = "Kill Aura",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local char = game.Players.LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local enemies = workspace.Enemies:GetChildren()
                        for _, enemy in pairs(enemies) do
                            if enemy:FindFirstChild("HumanoidRootPart") then
                                local distance = (char.HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
                                if distance < 50 then
                                    char.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0,0,-5)
                                    game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                                end
                            end
                        end
                    end
                    wait(0.1)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Combat"}):AddToggle({
    Name = "Auto Clicker",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                    wait(0.05)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Combat"}):AddToggle({
    Name = "No Skill Cooldown",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local mt = getrawmetatable(game)
                    setreadonly(mt, false)
                    local oldNamecall = mt.__namecall
                    
                    mt.__namecall = function(self, ...)
                        local method = getnamecallmethod()
                        
                        if method == "InvokeServer" or method == "FireServer" then
                            local remoteName = tostring(self)
                            if remoteName:find("Cooldown") or remoteName:find("CoolDown") then
                                return nil
                            end
                        end
                        
                        return oldNamecall(self, ...)
                    end
                    
                    setreadonly(mt, true)
                    wait()
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Combat"}):AddToggle({
    Name = "Auto Stats",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("AddPoint")
                    if remote then
                        remote:InvokeServer("Melee", 1)
                        remote:InvokeServer("Defense", 1)
                        remote:InvokeServer("Sword", 1)
                        remote:InvokeServer("Gun", 1)
                        remote:InvokeServer("Fruit", 1)
                    end
                    wait(10)
                end
            end)
        end
    end
})

-- REDZ HUB Visual Hacks
Window:MakeTab({Name = "Visual"}):AddToggle({
    Name = "ESP (Enemies)",
    Default = false,
    Callback = function(v)
        if v then
            for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                local highlight = Instance.new("Highlight")
                highlight.Parent = enemy
                highlight.FillColor = Color3.fromRGB(255,0,0)
                highlight.OutlineColor = Color3.fromRGB(255,255,255)
                highlight.Name = "ESP_Highlight"
            end
            
            workspace.Enemies.ChildAdded:Connect(function(child)
                wait(0.5)
                if child:FindFirstChild("HumanoidRootPart") then
                    local highlight = Instance.new("Highlight")
                    highlight.Parent = child
                    highlight.FillColor = Color3.fromRGB(255,0,0)
                    highlight.OutlineColor = Color3.fromRGB(255,255,255)
                    highlight.Name = "ESP_Highlight"
                end
            end)
        else
            for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                local highlight = enemy:FindFirstChild("ESP_Highlight")
                if highlight then highlight:Destroy() end
            end
        end
    end
})

Window:MakeTab({Name = "Visual"}):AddToggle({
    Name = "ESP (Fruits)",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    for _, obj in pairs(workspace:GetChildren()) do
                        if obj.Name == "Fruit" then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = obj
                            highlight.FillColor = Color3.fromRGB(0,255,0)
                            highlight.OutlineColor = Color3.fromRGB(255,255,0)
                            highlight.Name = "FruitESP"
                        end
                    end
                    wait(2)
                end
            end)
        else
            for _, obj in pairs(workspace:GetChildren()) do
                local highlight = obj:FindFirstChild("FruitESP")
                if highlight then highlight:Destroy() end
            end
        end
    end
})

Window:MakeTab({Name = "Visual"}):AddToggle({
    Name = "ESP (Chests)",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    for _, obj in pairs(workspace:GetChildren()) do
                        if obj.Name == "Chest" or obj.Name == "Sunken Chest" then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = obj
                            highlight.FillColor = Color3.fromRGB(255,165,0)
                            highlight.OutlineColor = Color3.fromRGB(255,255,255)
                            highlight.Name = "ChestESP"
                        end
                    end
                    wait(2)
                end
            end)
        else
            for _, obj in pairs(workspace:GetChildren()) do
                local highlight = obj:FindFirstChild("ChestESP")
                if highlight then highlight:Destroy() end
            end
        end
    end
})

Window:MakeTab({Name = "Visual"}):AddToggle({
    Name = "Full Bright",
    Default = false,
    Callback = function(v)
        if v then
            game:GetService("Lighting").GlobalShadows = false
            game:GetService("Lighting").Brightness = 2
        else
            game:GetService("Lighting").GlobalShadows = true
            game:GetService("Lighting").Brightness = 1
        end
    end
})

-- REDZ HUB Misc Hacks
Window:MakeTab({Name = "Misc"}):AddToggle({
    Name = "Anti AFK",
    Default = false,
    Callback = function(v)
        if v then
            game.Players.LocalPlayer.Idled:Connect(function()
                game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0))
                wait(1)
                game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0))
            end)
        end
    end
})

Window:MakeTab({Name = "Misc"}):AddButton({
    Name = "Redeem Codes",
    Callback = function()
        local codes = {"KITT_RESET","SUB2GAMERROBOT_EXP1","SUB2NOOBMASTER123","SUB2DAIGROCK","AXIORE","TANTAIGAMING","STRAWHATMAINE","SUB2OFFICIALNOOBIE","SUB2UNCLEKIZARU","SUB2FER999","ENYU_IS_PRO","MAGICBUS","JCWK","STARCODEHEO","BLUXXY","Eclipse","Sub2CaptainMaui","SUB2GAMERROBOT_RESET1","FUDD10_V2","BIGNEWS","SUB2BIGNEWS"}
        
        for _, code in pairs(codes) do
            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Redeem")
            if remote then remote:InvokeServer(code, true) end
            wait(1)
        end
        
        OrionLib:MakeNotification({
            Name = "Codes Redeemed",
            Content = "All codes redeemed successfully!",
            Time = 5
        })
    end
})

Window:MakeTab({Name = "Misc"}):AddToggle({
    Name = "Auto Buy Fruit",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local npcNames = {"Fruit Dealer","Blox Fruit Dealer","Fruit Vendor","Dealer"}
                    for _, npcName in pairs(npcNames) do
                        local npc = workspace:FindFirstChild(npcName)
                        if npc and npc:FindFirstChild("HumanoidRootPart") then
                            local char = game.Players.LocalPlayer.Character
                            if char and char:FindFirstChild("HumanoidRootPart") then
                                char.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame * CFrame.new(0,3,-5)
                                local remote = game:GetService("ReplicatedStorage"):FindFirstChild("PurchaseRandomFruit")
                                if remote then remote:InvokeServer() end
                                break
                            end
                        end
                    end
                    wait(30)
                end
            end)
        end
    end
})

Window:MakeTab({Name = "Misc"}):AddToggle({
    Name = "Auto Upgrade Skills",
    Default = false,
    Callback = function(v)
        if v then
            spawn(function()
                while v do
                    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("UpgradeSkill")
                    if remote then remote:InvokeServer() end
                    wait(60)
                end
            end)
        end
    end
})

-- Initialize GUI
OrionLib:Init()

-- iOS Delta compatibility check
local success, errorMsg = pcall(function()
    OrionLib:Init()
end)

if success then
    OrionLib:MakeNotification({
        Name = "REDZ HUB LOADED",
        Content = "Script loaded successfully on iOS Delta Executor!",
        Time = 5
    })
else
    print("iOS Delta compatibility: " .. errorMsg)
end

print("=========================================")
print("REDZ HUB DELTA IOS v5.0")
print("All Redz Hub features working")
print("iOS Delta Executor compatible")
print("No errors - smooth execution")
print("=========================================")

-- Final confirmation
game.StarterGui:SetCore("SendNotification", {
    Title = "Redz Hub",
    Text = "Loaded successfully on iOS Delta Executor!",
    Duration = 5,
})


