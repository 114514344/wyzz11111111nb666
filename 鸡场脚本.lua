local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/renlua/Script-Tutorial/refs/heads/main/WareUI.lua"))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")

-- AFK 反挂机
local afkEnabled = true
local lastMoveTime = tick()

-- 检测玩家输入，更新活跃时间
game:GetService("UserInputService").InputBegan:Connect(function()
    lastMoveTime = tick()
end)

-- 定时模拟操作防止被踢
task.spawn(function()
    while task.wait(60) do -- 每60秒检查一次
        if not afkEnabled then continue end
        local player = Players.LocalPlayer
        if not player then continue end
        
        pcall(function()
            -- 模拟鼠标右键点击
            VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(0.5)
            VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            
            -- 模拟轻微移动（W键）
            VirtualUser:KeyDown(Enum.KeyCode.W)
            task.wait(0.2)
            VirtualUser:KeyUp(Enum.KeyCode.W)
        end)
    end
end)

-- Idled事件兜底
Players.LocalPlayer.Idled:Connect(function()
    if not afkEnabled then return end
    pcall(function()
        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)
end)

-- Remote事件引用
local RemoteEvent = ReplicatedStorage:WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remoteevent")
local RemoteFunction = ReplicatedStorage:WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")

-- 统计数据
local saveFolder = "小钦鸡场脚本"
local statsFile = saveFolder .. "/stats.json"

local stats = {
    eggsCollected = 0,
    cashCollected = 0,
    chickensBought = 0,
    mergesDone = 0,
}

-- 加载统计
pcall(function()
    if not isfolder(saveFolder) then makefolder(saveFolder) end
    if isfile(statsFile) then
        local data = game:GetService("HttpService"):JSONDecode(readfile(statsFile))
        if data then
            stats = data
        end
    end
end)

local function saveStats()
    pcall(function()
        if not isfolder(saveFolder) then makefolder(saveFolder) end
        writefile(statsFile, game:GetService("HttpService"):JSONEncode(stats))
    end)
end

-- 鸡蛋收集系统 - 修复bug版本
local collectedEggs = {} -- 记录已收集的鸡蛋，防止重复
local activeEggIds = {} -- 当前场上的鸡蛋ID列表

-- 监听鸡蛋掉落（实时获取新鸡蛋）
RemoteEvent.OnClientEvent:Connect(function(action, eggId, ...)
    if action == "Egg Dropped" and eggId then
        if not collectedEggs[eggId] then
            table.insert(activeEggIds, eggId)
        end
    end
end)

-- 从workspace扫描鸡蛋（兜底方案，防止漏掉）
local function scanEggsFromWorkspace()
    pcall(function()
        local plot = workspace:FindFirstChild("Plots") and workspace.Plots:FindFirstChild(Players.LocalPlayer.Name)
        if plot and plot:FindFirstChild("Chickens") then
            for _, child in ipairs(plot.Chickens:GetChildren()) do
                -- 尝试从鸡蛋实例中获取ID相关信息
                pcall(function()
                    -- 检查是否有egg相关的属性或子对象
                    local eggGui = child:FindFirstChildOfClass("BillboardGui")
                    local eggValue = child:FindFirstChild("Id") or child:FindFirstChild("EggId")
                    if eggValue and eggValue.Value and not collectedEggs[eggValue.Value] then
                        table.insert(activeEggIds, eggValue.Value)
                    end
                end)
            end
        end
    end)
end

-- 收集单个鸡蛋
local function collectEgg(eggId)
    if collectedEggs[eggId] then return false end
    local success = pcall(function()
        RemoteEvent:FireServer("Collect Egg", eggId)
    end)
    if success then
        collectedEggs[eggId] = true
        stats.eggsCollected = stats.eggsCollected + 1
        return true
    end
    return false
end

-- 批量收集鸡蛋
local function collectAllEggs()
    local count = 0
    local eggsToCollect = {}
    
    -- 复制当前待收集列表
    for _, id in ipairs(activeEggIds) do
        if not collectedEggs[id] then
            table.insert(eggsToCollect, id)
        end
    end
    
    -- 清空列表
    activeEggIds = {}
    
    -- 逐个收集
    for _, eggId in ipairs(eggsToCollect) do
        if collectEgg(eggId) then
            count = count + 1
        end
        task.wait(0.02) -- 防止太快
    end
    
    -- 兜底扫描
    if #eggsToCollect == 0 then
        scanEggsFromWorkspace()
    end
    
    return count
end

-- 定期清理已收集记录（防止内存泄漏）
task.spawn(function()
    while true do
        task.wait(60)
        -- 只保留最近的记录
        local newCollected = {}
        local count = 0
        for id, _ in pairs(collectedEggs) do
            if count < 500 then -- 最多保留500条
                newCollected[id] = true
                count = count + 1
            end
        end
        collectedEggs = newCollected
    end
end)

-- 创建窗口
local window = library:new("小钦鸡场脚本")

-- ========== 自动功能页 ==========
local Tab1 = window:Tab("自动功能")

local section1 = Tab1:section("🥚 鸡蛋相关", true)

local autoCollectEggs = false
local collectSpeed = 0.3

section1:Toggle("自动收集鸡蛋", "自动收集场上所有鸡蛋", false, function(s)
    autoCollectEggs = s
    if s then
        task.spawn(function()
            while autoCollectEggs do
                pcall(function()
                    collectAllEggs()
                    saveStats()
                end)
                task.wait(collectSpeed)
            end
        end)
    end
end)

section1:Slider("收集间隔(秒)", "收集鸡蛋的间隔时间", 0.1, 0.1, 3, false, function(v)
    collectSpeed = v
end)

local autoDeposit = false
local depositSpeed = 5

section1:Toggle("自动存放鸡蛋", "自动将鸡蛋存入加工厂", false, function(s)
    autoDeposit = s
    if s then
        task.spawn(function()
            while autoDeposit do
                pcall(function()
                    RemoteFunction:InvokeServer("Deposit Eggs")
                end)
                task.wait(depositSpeed)
            end
        end)
    end
end)

section1:Slider("存放间隔(秒)", "存放鸡蛋的间隔时间", 1, 1, 30, false, function(v)
    depositSpeed = v
end)

local section2 = Tab1:section("💰 金钱相关", true)

local autoCollectCash = false
local cashSpeed = 5

section2:Toggle("自动领取钱", "自动收取加工厂产出的钱", false, function(s)
    autoCollectCash = s
    if s then
        task.spawn(function()
            while autoCollectCash do
                pcall(function()
                    local success, amount = RemoteFunction:InvokeServer("Collect Cash")
                    if success and amount then
                        stats.cashCollected = stats.cashCollected + amount
                    end
                end)
                saveStats()
                task.wait(cashSpeed)
            end
        end)
    end
end)

section2:Slider("领钱间隔(秒)", "领取钱的间隔时间", 1, 1, 30, false, function(v)
    cashSpeed = v
end)

local section3 = Tab1:section("🐤 鸡相关", true)

local autoBuyChickens = false
local buyAmount = 1
local buySpeed = 3

section3:Toggle("自动购买鸡", "自动购买新的鸡", false, function(s)
    autoBuyChickens = s
    if s then
        task.spawn(function()
            while autoBuyChickens do
                pcall(function()
                    local success = RemoteFunction:InvokeServer("Buy Chickens", buyAmount)
                    if success then
                        stats.chickensBought = stats.chickensBought + buyAmount
                    end
                end)
                saveStats()
                task.wait(buySpeed)
            end
        end)
    end
end)

section3:Slider("每次购买数量", "每次购买鸡的数量", 1, 1, 50, false, function(v)
    buyAmount = math.floor(v)
end)

section3:Slider("购买间隔(秒)", "购买鸡的间隔时间", 0.5, 0.5, 10, false, function(v)
    buySpeed = v
end)

local autoMerge = false
local mergeSpeed = 5

section3:Toggle("自动合并鸡", "自动合并同级鸡升级", false, function(s)
    autoMerge = s
    if s then
        task.spawn(function()
            while autoMerge do
                pcall(function()
                    local success = RemoteFunction:InvokeServer("Merge Chickens")
                    if success then
                        stats.mergesDone = stats.mergesDone + 1
                    end
                end)
                saveStats()
                task.wait(mergeSpeed)
            end
        end)
    end
end)

section3:Slider("合并间隔(秒)", "合并鸡的间隔时间", 1, 1, 15, false, function(v)
    mergeSpeed = v
end)

local section4 = Tab1:section("⚡ 其他自动", true)

local autoUpgradeProcess = false
local upgradeSpeed = 10

section4:Toggle("自动升级加工等级", "自动提升鸡蛋加工速度", false, function(s)
    autoUpgradeProcess = s
    if s then
        task.spawn(function()
            while autoUpgradeProcess do
                pcall(function()
                    RemoteFunction:InvokeServer("Upgrade Process Level")
                end)
                task.wait(upgradeSpeed)
            end
        end)
    end
end)

section4:Slider("升级间隔(秒)", "升级加工的间隔时间", 3, 3, 30, false, function(v)
    upgradeSpeed = v
end)

-- ========== 一键功能页 ==========
local Tab2 = window:Tab("一键功能")

local section5 = Tab2:section("🚀 一键操作", true)

section5:Button("一键收集所有鸡蛋", function()
    task.spawn(function()
        scanEggsFromWorkspace() -- 先扫一遍
        local count = collectAllEggs()
        saveStats()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "已收集 " .. count .. " 个鸡蛋！",
            Duration = 3
        })
    end)
end)

section5:Button("一键存放鸡蛋", function()
    pcall(function()
        RemoteFunction:InvokeServer("Deposit Eggs")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "鸡蛋已存放！",
            Duration = 2
        })
    end)
end)

section5:Button("一键领取钱", function()
    pcall(function()
        local success, amount = RemoteFunction:InvokeServer("Collect Cash")
        if success and amount then
            stats.cashCollected = stats.cashCollected + amount
            saveStats()
        end
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "已领取钱！",
            Duration = 2
        })
    end)
end)

section5:Button("一键买鸡 x10", function()
    pcall(function()
        local success = RemoteFunction:InvokeServer("Buy Chickens", 10)
        if success then
            stats.chickensBought = stats.chickensBought + 10
            saveStats()
        end
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "已购买10只鸡！",
            Duration = 2
        })
    end)
end)

section5:Button("一键合并鸡", function()
    pcall(function()
        local success = RemoteFunction:InvokeServer("Merge Chickens")
        if success then
            stats.mergesDone = stats.mergesDone + 1
            saveStats()
        end
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "合并完成！",
            Duration = 2
        })
    end)
end)

section5:Button("一键升级加工", function()
    pcall(function()
        RemoteFunction:InvokeServer("Upgrade Process Level")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "已升级加工等级！",
            Duration = 2
        })
    end)
end)

-- ========== 统计页 ==========
local Tab3 = window:Tab("统计数据")

local section6 = Tab3:section("📊 运行统计", true)

local function formatNumber(n)
    if n >= 1000000 then
        return string.format("%.2fM", n / 1000000)
    elseif n >= 1000 then
        return string.format("%.2fK", n / 1000)
    end
    return tostring(math.floor(n))
end

local eggsLabel = section6:Label("🥚 收集鸡蛋: " .. formatNumber(stats.eggsCollected))
local cashLabel = section6:Label("💰 领取钱: " .. formatNumber(stats.cashCollected))
local chickenLabel = section6:Label("🐤 购买鸡: " .. formatNumber(stats.chickensBought))
local mergeLabel = section6:Label("🔄 合并次数: " .. formatNumber(stats.mergesDone))

-- 实时更新统计标签
task.spawn(function()
    while true do
        task.wait(3)
        pcall(function()
            if eggsLabel and eggsLabel.SetText then
                eggsLabel:SetText("🥚 收集鸡蛋: " .. formatNumber(stats.eggsCollected))
            end
            if cashLabel and cashLabel.SetText then
                cashLabel:SetText("💰 领取钱: " .. formatNumber(stats.cashCollected))
            end
            if chickenLabel and chickenLabel.SetText then
                chickenLabel:SetText("🐤 购买鸡: " .. formatNumber(stats.chickensBought))
            end
            if mergeLabel and mergeLabel.SetText then
                mergeLabel:SetText("🔄 合并次数: " .. formatNumber(stats.mergesDone))
            end
        end)
    end
end)

section6:Button("重置统计数据", function()
    stats = {
        eggsCollected = 0,
        cashCollected = 0,
        chickensBought = 0,
        mergesDone = 0,
    }
    saveStats()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "小钦脚本",
        Text = "统计已重置！",
        Duration = 2
    })
end)

-- ========== 关于页 ==========
local Tab4 = window:Tab("关于")

local section7 = Tab4:section("📢 脚本信息", true)

section7:Label("🐔 小钦鸡场脚本")
section7:Label("版本: v1.0")
section7:Label("基于Remote Spy逆向制作")
section7:Label("手机端完美适配")

local section8 = Tab4:section("👥 交流群", true)

section8:Label("QQ群: 1084932125")

section8:Button("复制QQ群号", function()
    pcall(function()
        if setclipboard then
            setclipboard("1084932125")
        end
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "小钦脚本",
            Text = "QQ群号已复制：1084932125",
            Duration = 3
        })
    end)
end)

local section9 = Tab4:section("⚙️ 设置", true)

section9:Toggle("AFK反挂机", "防止挂机被踢出游戏", true, function(s)
    afkEnabled = s
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "小钦脚本",
        Text = s and "AFK反挂机已开启" or "AFK反挂机已关闭",
        Duration = 2
    })
end)

section9:Button("重新加载脚本", function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "小钦脚本",
        Text = "正在重新加载...",
        Duration = 2
    })
    task.wait(1)
    -- 清空已收集记录后重新加载
    collectedEggs = {}
    activeEggIds = {}
end)

-- 欢迎通知
task.wait(0.5)
pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "小钦鸡场脚本",
        Text = "脚本加载成功！QQ群: 1084932125",
        Duration = 3
    })
end)
