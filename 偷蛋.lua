-- 小钦脚本 QQ群1084932125
-- 秒互动 / 跑步机自动练 / 反AFK

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/renlua/Script-Tutorial/refs/heads/main/WareUI.lua"))()
local window = library:new("小钦脚本")

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local Tab = window:Tab("功能", "rbxassetid://0")

--======================  工具  ======================--
local Networking
pcall(function()
    Networking = ReplicatedStorage:WaitForChild("Packages"):WaitForChild("Networking", 10)
end)

local function getRemote(name)
    if not Networking then return nil end
    local ok, r = pcall(function() return Networking:FindFirstChild(name) end)
    return ok and r or nil
end

local function getHumanoid()
    local c = LocalPlayer.Character
    return c and c:FindFirstChildOfClass("Humanoid") or nil
end

--======================  秒互动  ======================--
local instantOn = false
local function makeInstant(p)
    if p and p:IsA("ProximityPrompt") then
        pcall(function() p.HoldDuration = 0 end)
    end
end

local sec1 = Tab:section("秒互动", true)
sec1:Toggle("秒互动", "Inst", false, function(v)
    instantOn = v
    if v then
        for _, p in ipairs(workspace:GetDescendants()) do
            if p:IsA("ProximityPrompt") then makeInstant(p) end
        end
    end
end)

ProximityPromptService.PromptShown:Connect(function(p)
    if instantOn then makeInstant(p) end
end)

--======================  跑步机自动练  ======================--
local treadOn = false
local treadLoop = nil
local speedGained = 0
local lastSpeedPower = 0

-- 读 SpeedPower
local function getSpeedPower()
    local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    if leaderstats then
        local sp = leaderstats:FindFirstChild("SpeedPower")
        if sp then return sp.Value end
    end
    -- 从 ProfileMirror 读 (备选)
    return 0
end

local function tryWearStill()
    local r = getRemote("RF/Treadmill/AskWearStill")
    if not r then return false end
    local ok, res = pcall(function() return r:InvokeServer() end)
    return ok and res == true
end

local sec2 = Tab:section("跑步机自动练", true)
local treadStatus = sec2:Label("状态: 未开启")
local treadGained = sec2:Label("本次收益: 0")
local treadSP = sec2:Label("当前SpeedPower: 0")

sec2:Toggle("自动练 (站上跑步机再开)", "Tread", false, function(v)
    treadOn = v
    if v then
        speedGained = 0
        lastSpeedPower = getSpeedPower()
        treadStatus.Text = "状态: 检测中..."

        if not treadLoop then
            treadLoop = true
            task.spawn(function()
                while treadLoop do
                    if treadOn then
                        local ok = tryWearStill()
                        if ok then
                            treadStatus.Text = "状态: 正在练 ✓"
                        else
                            treadStatus.Text = "状态: 不在跑步机上"
                        end
                        -- 更新显示
                        local cur = getSpeedPower()
                        if cur > lastSpeedPower and lastSpeedPower > 0 then
                            speedGained = speedGained + (cur - lastSpeedPower)
                        end
                        lastSpeedPower = cur
                        treadSP.Text = "当前SpeedPower: " .. tostring(cur)
                        treadGained.Text = "本次收益: " .. tostring(speedGained)
                    end
                    task.wait(3)
                end
                treadLoop = nil
            end)
        end
    else
        treadStatus.Text = "状态: 已关闭"
    end
end)

-- 监听 SpeedGained 事件
local speedGainConn = nil
pcall(function()
    local ev = getRemote("RE/Treadmill/SpeedGained")
    if ev and ev:IsA("RemoteEvent") then
        speedGainConn = ev.OnClientEvent:Connect(function(amount, source)
            if treadOn and amount then
                speedGained = speedGained + amount
                treadGained.Text = "本次收益: " .. tostring(speedGained)
            end
        end)
    end
end)

--======================  反AFK  ======================--
local afkConn = nil

local sec3 = Tab:section("反AFK", true)
sec3:Toggle("反AFK (防挂机踢)", "AFK", false, function(v)
    if v then
        if not afkConn then
            afkConn = LocalPlayer.Idled:Connect(function()
                pcall(function()
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new())
                end)
            end)
        end
    else
        if afkConn then afkConn:Disconnect() afkConn = nil end
    end
end)

--======================  信息  ======================--
local sec4 = Tab:section("小钦脚本", true)
sec4:Label("QQ群: 1084932125")
