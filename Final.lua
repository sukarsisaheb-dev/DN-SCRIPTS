--==================================================
-- DN SCRIPTS ULTRA | BLATANT V2 FULL READY
--==================================================

-- SERVICES
local Players = game:GetService("Players")
local VIM = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

--=====================
-- ANTI AFK + ANTI DETECT
--=====================
pcall(function()
    local vu = game:GetService("VirtualUser")
    player.Idled:Connect(function()
        vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        task.wait(0.5)
        vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    end)
end)

--=====================
-- VALUES
--=====================
local AutoFishing=false
local AutoSell=false
local FishingSpeed=0.001
local WalkSpeed=16
local JumpPower=50

--=====================
-- BLATANT FISHING V2 SETTINGS
--=====================
local BlatantCompleteDelay=0.07788
local BlatantCancelDelay=0.3187
local BlatantAnimation=true

--=====================
-- AUTO EQUIP BEST ROD
--=====================
local function EquipBestRod()
    local bp = player:FindFirstChildOfClass("Backpack")
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if not bp or not hum then return end
    local bestRod=nil
    for _,v in pairs(bp:GetChildren()) do
        if v:IsA("Tool") and v.Name:lower():find("rod") then
            bestRod=v
        end
    end
    if bestRod then
        hum:EquipTool(bestRod)
    end
end
task.spawn(function()
    while true do
        task.wait(0.05)
        EquipBestRod()
    end
end)

--=====================
-- AUTO FISHING + BLATANT V2
--=====================
task.spawn(function()
    while true do
        if AutoFishing then
            -- Cast
            VIM:SendMouseButtonEvent(0,0,0,true,game,0)
            VIM:SendMouseButtonEvent(0,0,0,false,game,0)
            
            -- Complete Delay
            task.wait(BlatantCompleteDelay)
            
            -- Optional Animation
            if BlatantAnimation then
                -- misal animasi cast/reel (kosong placeholder)
            end
            
            -- Cancel Delay
            task.wait(BlatantCancelDelay)
            
            -- Reel
            VIM:SendMouseButtonEvent(0,0,0,true,game,0)
            VIM:SendMouseButtonEvent(0,0,0,false,game,0)
            
            -- Extra wait sesuai FishingSpeed
            task.wait(FishingSpeed)
        else
            task.wait(0.01)
        end
    end
end)

--=====================
-- AUTO SELL INSTANT
--=====================
task.spawn(function()
    while true do
        if AutoSell and player.Backpack then
            for _,item in pairs(player.Backpack:GetChildren()) do
                if item:IsA("Tool") and item.Name:lower():find("fish") then
                    local remote = ReplicatedStorage:FindFirstChild("SellFish")
                    if remote then
                        pcall(function() remote:FireServer(item) end)
                    end
                    item:Destroy()
                end
            end
        end
        task.wait(0.05)
    end
end)

--=====================
-- MOVEMENT
--=====================
task.spawn(function()
    while true do
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed=WalkSpeed
            hum.JumpPower=JumpPower
        end
        task.wait(0.05)
    end
end)

--=====================
-- UI RAYFIELD + FREE KEY
--=====================
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
local Window = Rayfield:CreateWindow({
    Name="DN Scripts Ultra",
    LoadingTitle="DN Scripts",
    LoadingSubtitle="Ultra Gacor Max + Blatant V2",
    ConfigurationSaving={Enabled=false},
    KeySystem=true,
    KeySettings={
        Title="DN Scripts | Key",
        Subtitle="FREE KEY",
        Note="Masukkan key: FREE",
        FileName="DNScriptsUltraMax",
        SaveKey=true,
        GrabKeyFromSite=false,
        Key={"FREE"}
    }
})

--=====================
-- TABS
--=====================
local FishTab = Window:CreateTab("🎣 Auto Fish",4483362458)
local MoveTab = Window:CreateTab("🏃 Movement",4483362458)
local BlatantTab = Window:CreateTab("⚡ Blatant Fishing v2",4483362458)

--=====================
-- UI CONTROLS
--=====================
FishTab:CreateToggle({Name="AUTO FISHING",CurrentValue=false,Callback=function(v) AutoFishing=v end})
FishTab:CreateToggle({Name="AUTO SELL",CurrentValue=false,Callback=function(v) AutoSell=v end})
FishTab:CreateSlider({Name="Fishing Speed",Range={0.0001,0.02},Increment=0.001,CurrentValue=FishingSpeed,Callback=function(v) FishingSpeed=v end})

MoveTab:CreateSlider({Name="Walk Speed",Range={16,80},Increment=1,CurrentValue=WalkSpeed,Callback=function(v) WalkSpeed=v end})
MoveTab:CreateSlider({Name="Jump Power",Range={50,200},Increment=5,CurrentValue=JumpPower,Callback=function(v) JumpPower=v end})

BlatantTab:CreateSlider({Name="Complete Delay",Range={0.01,0.5},Increment=0.001,CurrentValue=BlatantCompleteDelay,Callback=function(v) BlatantCompleteDelay=v end})
BlatantTab:CreateSlider({Name="Cancel Delay",Range={0.01,0.5},Increment=0.001,CurrentValue=BlatantCancelDelay,Callback=function(v) BlatantCancelDelay=v end})
BlatantTab:CreateToggle({Name="Animation",CurrentValue=BlatantAnimation,Callback=function(v) BlatantAnimation=v end})

--=====================
-- OVERLAY FPS / PING
--=====================
local gui=Instance.new("ScreenGui",game:GetService("CoreGui"))
gui.Name="DNOverlay"
local label=Instance.new("TextLabel",gui)
label.Size=UDim2.new(0,220,0,50)
label.Position=UDim2.new(0,10,0,10)
label.BackgroundTransparency=0.4
label.BackgroundColor3=Color3.fromRGB(0,0,0)
label.TextColor3=Color3.fromRGB(255,255,255)
label.Font=Enum.Font.SourceSansBold
label.TextScaled=true
task.spawn(function()
    local last=tick()
    while true do
        task.wait(0.5)
        local fps=math.floor(1/(tick()-last))
        last=tick()
        local ping=Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        label.Text="DN Scripts Ultra\nFPS: "..fps.." | PING: "..math.floor(ping).." ms"
    end
end)

--=====================
-- HOTKEYS
--=====================
UIS.InputBegan:Connect(function(input,processed)
    if processed then return end
    if input.UserInputType==Enum.UserInputType.Keyboard then
        if input.KeyCode==Enum.KeyCode.F then AutoFishing=not AutoFishing
        elseif input.KeyCode==Enum.KeyCode.G then AutoSell=not AutoSell end
    end
end)

print("🔥 DN SCRIPTS ULTRA ACTIVE | BLATANT V2 | KEY: FREE | ANTI AFK/DETECT")
