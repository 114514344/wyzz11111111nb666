--[[
=====================================================================
  经营餐厅 · 加速版
  作者: 小钦 (XiaoQin)
  UI 库: WareUI
  加群: 1084932125

  说明: 本脚本仅供学习研究 Roblox 客户端交互机制使用。

  功能:
    - 自动安排座位: 自动引导顾客入座 (传送 + 触发交互)
    - 自动点单: 顾客入座点单后, 服务员自动过去接单 (传送 + 触发交互)
    - 自动洗碗: 自动收脏盘 (DirtyDishTake) + 放入洗碗机 (DishDeposit)
    - 自动领钱: 自动领收银台钱 (RegisterCollect) + 领小费罐 (TipJarClaim)
    - 厨师加速: 给厨师 NPC 提速 (移动方向助推, 实际生效)
    - 员工加速: 给员工/服务员 NPC 提速 (移动方向助推, 实际生效)
    - 疯狂加速: 全局 NPC 极速 + 自身极速
    - 电脑快捷键 M 显示/隐藏界面
=====================================================================
]]

-- ============================================================
-- 0. 内嵌 WareUI (离线版, 无需联网加载)
-- ============================================================
local library = (function()
repeat
	task.wait()
until game:IsLoaded()
local library = {}
local ToggleUI = false
library.currentTab = nil
library.flags = {}
local services = setmetatable({}, {
	__index = function(t, k)
		return game.GetService(game, k)
	end,
})
local mouse = services.Players.LocalPlayer:GetMouse()
function Tween(obj, t, data)
	services.TweenService
		:Create(obj, TweenInfo.new(t[1], Enum.EasingStyle[t[2]], Enum.EasingDirection[t[3]]), data)
		:Play()
	return true
end
function Ripple(obj)
	spawn(function()
		if obj.ClipsDescendants ~= true then
			obj.ClipsDescendants = true
		end
		local Ripple = Instance.new("ImageLabel")
		Ripple.Name = "Ripple"
		Ripple.Parent = obj
		Ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Ripple.BackgroundTransparency = 1.000
		Ripple.ZIndex = 8
		Ripple.Image = "rbxassetid://2708891598"
		Ripple.ImageTransparency = 0.800
		Ripple.ScaleType = Enum.ScaleType.Fit
		Ripple.ImageColor3 = Color3.fromRGB(255, 255, 255)
		Ripple.Position = UDim2.new(
			(mouse.X - Ripple.AbsolutePosition.X) / obj.AbsoluteSize.X,
			0,
			(mouse.Y - Ripple.AbsolutePosition.Y) / obj.AbsoluteSize.Y,
			0
		)
		Tween(
			Ripple,
			{ 0.3, "Linear", "InOut" },
			{ Position = UDim2.new(-5.5, 0, -5.5, 0), Size = UDim2.new(12, 0, 12, 0) }
		)
		wait(0.15)
		Tween(Ripple, { 0.3, "Linear", "InOut" }, { ImageTransparency = 1 })
		wait(0.3)
		Ripple:Destroy()
	end)
end
local toggled = false
local switchingTabs = false
function switchTab(new)
	if switchingTabs then
		return
	end
	local old = library.currentTab
	if old == nil then
		new[2].Visible = true
		library.currentTab = new
		services.TweenService:Create(new[1], TweenInfo.new(0.1), { ImageTransparency = 0 }):Play()
		services.TweenService:Create(new[1].TabText, TweenInfo.new(0.1), { TextTransparency = 0 }):Play()
		return
	end
	if old[1] == new[1] then
		return
	end
	switchingTabs = true
	library.currentTab = new
	services.TweenService:Create(old[1], TweenInfo.new(0.1), { ImageTransparency = 0.2 }):Play()
	services.TweenService:Create(new[1], TweenInfo.new(0.1), { ImageTransparency = 0 }):Play()
	services.TweenService:Create(old[1].TabText, TweenInfo.new(0.1), { TextTransparency = 0.2 }):Play()
	services.TweenService:Create(new[1].TabText, TweenInfo.new(0.1), { TextTransparency = 0 }):Play()
	old[2].Visible = false
	new[2].Visible = true
	task.wait(0.1)
	switchingTabs = false
end
function drag(frame, hold)
	if not hold then
		hold = frame
	end
	local dragging
	local dragInput
	local dragStart
	local startPos
	local function update(input)
		local delta = input.Position - dragStart
		frame.Position =
			UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
	hold.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)
	services.UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			update(input)
		end
	end)
end
function library.new(library, name, theme)
	for _, v in next, services.CoreGui:GetChildren() do
		if v.Name == "REN" then
			v:Destroy()
		end
	end
	if theme == "dark" then
		MainColor = Color3.fromRGB(28, 33, 55)
		Background = Color3.fromRGB(28, 33, 55)
		zyColor = Color3.fromRGB(37, 43, 71)
		beijingColor = Color3.fromRGB(255, 247, 247)
	else
		MainColor = Color3.fromRGB(28, 33, 55)
		Background = Color3.fromRGB(28, 33, 55)
		zyColor = Color3.fromRGB(37, 43, 71)
		beijingColor = Color3.fromRGB(255, 247, 247)
	end
	local dogent = Instance.new("ScreenGui")
	local Main = Instance.new("Frame")
	local TabMain = Instance.new("Frame")
	local MainC = Instance.new("UICorner")
	local SB = Instance.new("Frame")
	local SBC = Instance.new("UICorner")
	local Side = Instance.new("Frame")
	local SideG = Instance.new("UIGradient")
	local TabBtns = Instance.new("ScrollingFrame")
	local TabBtnsL = Instance.new("UIListLayout")
	local ScriptTitle = Instance.new("TextLabel")
	local SBG = Instance.new("UIGradient")
	local Open = Instance.new("TextButton")
	local UIG = Instance.new("UIGradient")
	local DropShadowHolder = Instance.new("Frame")
	local DropShadow = Instance.new("ImageLabel")
	local UICornerMain = Instance.new("UICorner")
	local UIGradient = Instance.new("UIGradient")
	local UIGradientTitle = Instance.new("UIGradient")
	if syn and syn.protect_gui then
		syn.protect_gui(dogent)
	end
	dogent.Name = "REN"
	dogent.Parent = services.CoreGui
	function UiDestroy()
		dogent:Destroy()
	end
	function ToggleUILib()
		if not ToggleUI then
			dogent.Enabled = false
			ToggleUI = true
		else
			ToggleUI = false
			dogent.Enabled = true
		end
	end
	Main.Name = "Main"
	Main.Parent = dogent
	Main.AnchorPoint = Vector2.new(0.5, 0.5)
	Main.BackgroundColor3 = Background
	Main.BorderColor3 = MainColor
	Main.Position = UDim2.new(0.5, 0, 0.5, 0)
	Main.Size = UDim2.new(0, 572, 0, 353)
	Main.ZIndex = 1
	Main.Active = true
	Main.Draggable = true
	services.UserInputService.InputEnded:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.LeftControl then
			if Main.Visible == true then
				Main.Visible = false
			else
				Main.Visible = true
			end
		end
	end)
	drag(Main)
	UICornerMain.Parent = Main
	UICornerMain.CornerRadius = UDim.new(0, 3)
	DropShadowHolder.Name = "DropShadowHolder"
	DropShadowHolder.Parent = Main
	DropShadowHolder.BackgroundTransparency = 1.000
	DropShadowHolder.BorderSizePixel = 0
	DropShadowHolder.Size = UDim2.new(1, 0, 1, 0)
	DropShadowHolder.BorderColor3 = Color3.fromRGB(255, 255, 255)
	DropShadowHolder.ZIndex = 0
	DropShadow.Name = "DropShadow"
	DropShadow.Parent = DropShadowHolder
	DropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
	DropShadow.BackgroundTransparency = 1.000
	DropShadow.BorderSizePixel = 0
	DropShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
	DropShadow.Size = UDim2.new(1, 43, 1, 43)
	DropShadow.ZIndex = 0
	DropShadow.Image = "rbxassetid://6015897843"
	DropShadow.ImageColor3 = Color3.fromRGB(255, 255, 255)
	DropShadow.ImageTransparency = 0.500
	DropShadow.ScaleType = Enum.ScaleType.Slice
	DropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.10, Color3.fromRGB(255, 127, 0)),
		ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.30, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 255)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(139, 0, 255)),
		ColorSequenceKeypoint.new(0.70, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(255, 127, 0)),
		ColorSequenceKeypoint.new(0.90, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 255, 0)),
	})
	UIGradient.Parent = DropShadow
	local TweenService = game:GetService("TweenService")
	local tweeninfo = TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)
	local tween = TweenService:Create(UIGradient, tweeninfo, { Rotation = 360 })
	tween:Play()
	function toggleui()
		toggled = not toggled
		spawn(function()
			if toggled then
				wait(0.3)
			end
		end)
		Tween(Main, { 0.3, "Sine", "InOut" }, { Size = UDim2.new(0, 609, 0, (toggled and 505 or 0)) })
	end
	TabMain.Name = "TabMain"
	TabMain.Parent = Main
	TabMain.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabMain.BackgroundTransparency = 1.000
	TabMain.Position = UDim2.new(0.217000037, 0, 0, 3)
	TabMain.Size = UDim2.new(0, 448, 0, 353)
	MainC.CornerRadius = UDim.new(0, 5.5)
	MainC.Name = "MainC"
	MainC.Parent = Frame
	SB.Name = "SB"
	SB.Parent = Main
	SB.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SB.BorderColor3 = MainColor
	SB.Size = UDim2.new(0, 8, 0, 353)
	SBC.CornerRadius = UDim.new(0, 6)
	SBC.Name = "SBC"
	SBC.Parent = SB
	Side.Name = "Side"
	Side.Parent = SB
	Side.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Side.BorderColor3 = Color3.fromRGB(255, 255, 255)
	Side.BorderSizePixel = 0
	Side.ClipsDescendants = true
	Side.Position = UDim2.new(1, 0, 0, 0)
	Side.Size = UDim2.new(0, 110, 0, 353)
	SideG.Color =
		ColorSequence.new({ ColorSequenceKeypoint.new(0.00, zyColor), ColorSequenceKeypoint.new(1.00, zyColor) })
	SideG.Rotation = 90
	SideG.Name = "SideG"
	SideG.Parent = Side
	TabBtns.Name = "TabBtns"
	TabBtns.Parent = Side
	TabBtns.Active = true
	TabBtns.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabBtns.BackgroundTransparency = 1.000
	TabBtns.BorderSizePixel = 0
	TabBtns.Position = UDim2.new(0, 0, 0.0973535776, 0)
	TabBtns.Size = UDim2.new(0, 110, 0, 318)
	TabBtns.CanvasSize = UDim2.new(0, 0, 1, 0)
	TabBtns.ScrollBarThickness = 0
	TabBtnsL.Name = "TabBtnsL"
	TabBtnsL.Parent = TabBtns
	TabBtnsL.SortOrder = Enum.SortOrder.LayoutOrder
	TabBtnsL.Padding = UDim.new(0, 12)
	ScriptTitle.Name = "ScriptTitle"
	ScriptTitle.Parent = Side
	ScriptTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScriptTitle.BackgroundTransparency = 1.000
	ScriptTitle.Position = UDim2.new(0, 0, 0.00953488424, 0)
	ScriptTitle.Size = UDim2.new(0, 102, 0, 20)
	ScriptTitle.Font = Enum.Font.GothamSemibold
	ScriptTitle.Text = name
	ScriptTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	ScriptTitle.TextSize = 14.000
	ScriptTitle.TextScaled = true
	ScriptTitle.TextXAlignment = Enum.TextXAlignment.Left
	UIGradientTitle.Parent = ScriptTitle
	local function NPLHKB_fake_script()
		local script = Instance.new("LocalScript", ScriptTitle)
		local button = script.Parent
		local gradient = button.UIGradient
		local ts = game:GetService("TweenService")
		local ti = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
		local offset = { Offset = Vector2.new(1, 0) }
		local create = ts:Create(gradient, ti, offset)
		local startingPos = Vector2.new(-1, 0)
		local list = {}
		local s, kpt = ColorSequence.new, ColorSequenceKeypoint.new
		local counter = 0
		local status = "down"
		gradient.Offset = startingPos
		local function rainbowColors()
			local sat, val = 255, 255
			for i = 1, 10 do
				local hue = i * 17
				table.insert(list, Color3.fromHSV(hue / 255, sat / 255, val / 255))
			end
		end
		rainbowColors()
		gradient.Color = s({ kpt(0, list[#list]), kpt(0.5, list[#list - 1]), kpt(1, list[#list - 2]) })
		counter = #list
		local function animate()
			create:Play()
			create.Completed:Wait()
			gradient.Offset = startingPos
			gradient.Rotation = 180
			if counter == #list - 1 and status == "down" then
				gradient.Color =
					s({ kpt(0, gradient.Color.Keypoints[1].Value), kpt(0.5, list[#list]), kpt(1, list[1]) })
				counter = 1
				status = "up"
			elseif counter == #list and status == "down" then
				gradient.Color = s({ kpt(0, gradient.Color.Keypoints[1].Value), kpt(0.5, list[1]), kpt(1, list[2]) })
				counter = 2
				status = "up"
			elseif counter <= #list - 2 and status == "down" then
				gradient.Color = s({
					kpt(0, gradient.Color.Keypoints[1].Value),
					kpt(0.5, list[counter + 1]),
					kpt(1, list[counter + 2]),
				})
				counter = counter + 2
				status = "up"
			end
			create:Play()
			create.Completed:Wait()
			gradient.Offset = startingPos
			gradient.Rotation = 0
			if counter == #list - 1 and status == "up" then
				gradient.Color =
					s({ kpt(0, list[1]), kpt(0.5, list[#list]), kpt(1, gradient.Color.Keypoints[3].Value) })
				counter = 1
				status = "down"
			elseif counter == #list and status == "up" then
				gradient.Color = s({ kpt(0, list[2]), kpt(0.5, list[1]), kpt(1, gradient.Color.Keypoints[3].Value) })
				counter = 2
				status = "down"
			elseif counter <= #list - 2 and status == "up" then
				gradient.Color = s({
					kpt(0, list[counter + 2]),
					kpt(0.5, list[counter + 1]),
					kpt(1, gradient.Color.Keypoints[3].Value),
				})
				counter = counter + 2
				status = "down"
			end
			animate()
		end
		animate()
	end
	coroutine.wrap(NPLHKB_fake_script)()
	SBG.Color =
		ColorSequence.new({ ColorSequenceKeypoint.new(0.00, zyColor), ColorSequenceKeypoint.new(1.00, zyColor) })
	SBG.Rotation = 90
	SBG.Name = "SBG"
	SBG.Parent = SB
	TabBtnsL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		TabBtns.CanvasSize = UDim2.new(0, 0, 0, TabBtnsL.AbsoluteContentSize.Y + 18)
	end)
	Open.Name = "Open"
	Open.Parent = dogent
	Open.BackgroundColor3 = Color3.fromRGB(28, 33, 55)
	Open.BackgroundTransparency = 0
	Open.Position = UDim2.new(0.00829315186, 0, 0.31107837, 0)
	Open.Size = UDim2.new(0, 61, 0, 32)
	Open.Font = Enum.Font.SourceSans
	Open.Text = "隐藏/打开"
	Open.TextColor3 = Color3.fromRGB(255, 255, 255)
	Open.TextTransparency = 0
	Open.TextSize = 14.000
	Open.Active = true
	Open.Draggable = true
	Open.MouseButton1Click:Connect(function()
		Main.Visible = not Main.Visible
	end)
	UIG.Parent = Open
	local window = {}
	function window.Tab(window, name, icon)
		local Tab = Instance.new("ScrollingFrame")
		local TabIco = Instance.new("ImageLabel")
		local TabText = Instance.new("TextLabel")
		local TabBtn = Instance.new("TextButton")
		local TabL = Instance.new("UIListLayout")
		Tab.Name = "Tab"
		Tab.Parent = TabMain
		Tab.Active = true
		Tab.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Tab.BackgroundTransparency = 1.000
		Tab.Size = UDim2.new(1, 0, 1, 0)
		Tab.ScrollBarThickness = 2
		Tab.Visible = false
		TabIco.Name = "TabIco"
		TabIco.Parent = TabBtns
		TabIco.BackgroundTransparency = 1.000
		TabIco.BorderSizePixel = 0
		TabIco.Size = UDim2.new(0, 24, 0, 24)
		TabIco.Image = ("rbxassetid://%s"):format((icon or 4370341699))
		TabIco.ImageTransparency = 0.2
		TabText.Name = "TabText"
		TabText.Parent = TabIco
		TabText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TabText.BackgroundTransparency = 1.000
		TabText.Position = UDim2.new(1.41666663, 0, 0, 0)
		TabText.Size = UDim2.new(0, 76, 0, 24)
		TabText.Font = Enum.Font.GothamSemibold
		TabText.Text = name
		TabText.TextColor3 = Color3.fromRGB(255, 255, 255)
		TabText.TextSize = 14.000
		TabText.TextXAlignment = Enum.TextXAlignment.Left
		TabText.TextTransparency = 0.2
		TabBtn.Name = "TabBtn"
		TabBtn.Parent = TabIco
		TabBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TabBtn.BackgroundTransparency = 1.000
		TabBtn.BorderSizePixel = 0
		TabBtn.Size = UDim2.new(0, 110, 0, 24)
		TabBtn.AutoButtonColor = false
		TabBtn.Font = Enum.Font.SourceSans
		TabBtn.Text = ""
		TabBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
		TabBtn.TextSize = 14.000
		TabL.Name = "TabL"
		TabL.Parent = Tab
		TabL.SortOrder = Enum.SortOrder.LayoutOrder
		TabL.Padding = UDim.new(0, 4)
		TabBtn.MouseButton1Click:Connect(function()
			spawn(function()
				Ripple(TabBtn)
			end)
			switchTab({ TabIco, Tab })
		end)
		if library.currentTab == nil then
			switchTab({ TabIco, Tab })
		end
		TabL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			Tab.CanvasSize = UDim2.new(0, 0, 0, TabL.AbsoluteContentSize.Y + 8)
		end)
		local tab = {}
		function tab.section(tab, name, TabVal)
			local Section = Instance.new("Frame")
			local SectionC = Instance.new("UICorner")
			local SectionText = Instance.new("TextLabel")
			local SectionOpen = Instance.new("ImageLabel")
			local SectionOpened = Instance.new("ImageLabel")
			local SectionToggle = Instance.new("ImageButton")
			local Objs = Instance.new("Frame")
			local ObjsL = Instance.new("UIListLayout")
			Section.Name = "Section"
			Section.Parent = Tab
			Section.BackgroundColor3 = zyColor
			Section.BackgroundTransparency = 1.000
			Section.BorderSizePixel = 0
			Section.ClipsDescendants = true
			Section.Size = UDim2.new(0.981000006, 0, 0, 36)
			SectionC.CornerRadius = UDim.new(0, 6)
			SectionC.Name = "SectionC"
			SectionC.Parent = Section
			SectionText.Name = "SectionText"
			SectionText.Parent = Section
			SectionText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SectionText.BackgroundTransparency = 1.000
			SectionText.Position = UDim2.new(0.0887396261, 0, 0, 0)
			SectionText.Size = UDim2.new(0, 401, 0, 36)
			SectionText.Font = Enum.Font.GothamSemibold
			SectionText.Text = name
			SectionText.TextColor3 = Color3.fromRGB(255, 255, 255)
			SectionText.TextSize = 16.000
			SectionText.TextXAlignment = Enum.TextXAlignment.Left
			SectionOpen.Name = "SectionOpen"
			SectionOpen.Parent = SectionText
			SectionOpen.BackgroundTransparency = 1
			SectionOpen.BorderSizePixel = 0
			SectionOpen.Position = UDim2.new(0, -33, 0, 5)
			SectionOpen.Size = UDim2.new(0, 26, 0, 26)
			SectionOpen.Image = "http://www.roblox.com/asset/?id=6031302934"
			SectionOpened.Name = "SectionOpened"
			SectionOpened.Parent = SectionOpen
			SectionOpened.BackgroundTransparency = 1.000
			SectionOpened.BorderSizePixel = 0
			SectionOpened.Size = UDim2.new(0, 26, 0, 26)
			SectionOpened.Image = "http://www.roblox.com/asset/?id=6031302932"
			SectionOpened.ImageTransparency = 1.000
			SectionToggle.Name = "SectionToggle"
			SectionToggle.Parent = SectionOpen
			SectionToggle.BackgroundTransparency = 1
			SectionToggle.BorderSizePixel = 0
			SectionToggle.Size = UDim2.new(0, 26, 0, 26)
			Objs.Name = "Objs"
			Objs.Parent = Section
			Objs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Objs.BackgroundTransparency = 1
			Objs.BorderSizePixel = 0
			Objs.Position = UDim2.new(0, 6, 0, 36)
			Objs.Size = UDim2.new(0.986347735, 0, 0, 0)
			ObjsL.Name = "ObjsL"
			ObjsL.Parent = Objs
			ObjsL.SortOrder = Enum.SortOrder.LayoutOrder
			ObjsL.Padding = UDim.new(0, 8)
			local open = TabVal
			if TabVal ~= false then
				Section.Size = UDim2.new(0.981000006, 0, 0, open and 36 + ObjsL.AbsoluteContentSize.Y + 8 or 36)
				SectionOpened.ImageTransparency = (open and 0 or 1)
				SectionOpen.ImageTransparency = (open and 1 or 0)
			end
			SectionToggle.MouseButton1Click:Connect(function()
				open = not open
				Section.Size = UDim2.new(0.981000006, 0, 0, open and 36 + ObjsL.AbsoluteContentSize.Y + 8 or 36)
				SectionOpened.ImageTransparency = (open and 0 or 1)
				SectionOpen.ImageTransparency = (open and 1 or 0)
			end)
			ObjsL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if not open then
					return
				end
				Section.Size = UDim2.new(0.981000006, 0, 0, 36 + ObjsL.AbsoluteContentSize.Y + 8)
			end)
			local section = {}
			function section.Button(section, text, callback)
				local callback = callback or function() end
				local BtnModule = Instance.new("Frame")
				local Btn = Instance.new("TextButton")
				local BtnC = Instance.new("UICorner")
				BtnModule.Name = "BtnModule"
				BtnModule.Parent = Objs
				BtnModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				BtnModule.BackgroundTransparency = 1.000
				BtnModule.BorderSizePixel = 0
				BtnModule.Position = UDim2.new(0, 0, 0, 0)
				BtnModule.Size = UDim2.new(0, 428, 0, 38)
				Btn.Name = "Btn"
				Btn.Parent = BtnModule
				Btn.BackgroundColor3 = zyColor
				Btn.BorderSizePixel = 0
				Btn.Size = UDim2.new(0, 428, 0, 38)
				Btn.AutoButtonColor = false
				Btn.Font = Enum.Font.GothamSemibold
				Btn.Text = "   " .. text
				Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
				Btn.TextSize = 16.000
				Btn.TextXAlignment = Enum.TextXAlignment.Left
				BtnC.CornerRadius = UDim.new(0, 6)
				BtnC.Name = "BtnC"
				BtnC.Parent = Btn
				Btn.MouseButton1Click:Connect(function()
					spawn(function()
						Ripple(Btn)
					end)
					spawn(callback)
				end)
			end
			function section:Label(text)
				local LabelModule = Instance.new("Frame")
				local TextLabel = Instance.new("TextLabel")
				local LabelC = Instance.new("UICorner")
				LabelModule.Name = "LabelModule"
				LabelModule.Parent = Objs
				LabelModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				LabelModule.BackgroundTransparency = 1.000
				LabelModule.BorderSizePixel = 0
				LabelModule.Position = UDim2.new(0, 0, NAN, 0)
				LabelModule.Size = UDim2.new(0, 428, 0, 19)
				TextLabel.Parent = LabelModule
				TextLabel.BackgroundColor3 = zyColor
				TextLabel.Size = UDim2.new(0, 428, 0, 22)
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = text
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextSize = 14.000
				LabelC.CornerRadius = UDim.new(0, 6)
				LabelC.Name = "LabelC"
				LabelC.Parent = TextLabel
				return TextLabel
			end
			function section.Toggle(section, text, flag, enabled, callback)
				local callback = callback or function() end
				local enabled = enabled or false
				assert(text, "No text provided")
				assert(flag, "No flag provided")
				library.flags[flag] = enabled
				local ToggleModule = Instance.new("Frame")
				local ToggleBtn = Instance.new("TextButton")
				local ToggleBtnC = Instance.new("UICorner")
				local ToggleDisable = Instance.new("Frame")
				local ToggleSwitch = Instance.new("Frame")
				local ToggleSwitchC = Instance.new("UICorner")
				local ToggleDisableC = Instance.new("UICorner")
				ToggleModule.Name = "ToggleModule"
				ToggleModule.Parent = Objs
				ToggleModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ToggleModule.BackgroundTransparency = 1.000
				ToggleModule.BorderSizePixel = 0
				ToggleModule.Position = UDim2.new(0, 0, 0, 0)
				ToggleModule.Size = UDim2.new(0, 428, 0, 38)
				ToggleBtn.Name = "ToggleBtn"
				ToggleBtn.Parent = ToggleModule
				ToggleBtn.BackgroundColor3 = zyColor
				ToggleBtn.BorderSizePixel = 0
				ToggleBtn.Size = UDim2.new(0, 428, 0, 38)
				ToggleBtn.AutoButtonColor = false
				ToggleBtn.Font = Enum.Font.GothamSemibold
				ToggleBtn.Text = "   " .. text
				ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
				ToggleBtn.TextSize = 16.000
				ToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
				ToggleBtnC.CornerRadius = UDim.new(0, 6)
				ToggleBtnC.Name = "ToggleBtnC"
				ToggleBtnC.Parent = ToggleBtn
				ToggleDisable.Name = "ToggleDisable"
				ToggleDisable.Parent = ToggleBtn
				ToggleDisable.BackgroundColor3 = Background
				ToggleDisable.BorderSizePixel = 0
				ToggleDisable.Position = UDim2.new(0.901869178, 0, 0.208881587, 0)
				ToggleDisable.Size = UDim2.new(0, 36, 0, 22)
				ToggleSwitch.Name = "ToggleSwitch"
				ToggleSwitch.Parent = ToggleDisable
				ToggleSwitch.BackgroundColor3 = beijingColor
				ToggleSwitch.Size = UDim2.new(0, 24, 0, 22)
				ToggleSwitchC.CornerRadius = UDim.new(0, 6)
				ToggleSwitchC.Name = "ToggleSwitchC"
				ToggleSwitchC.Parent = ToggleSwitch
				ToggleDisableC.CornerRadius = UDim.new(0, 6)
				ToggleDisableC.Name = "ToggleDisableC"
				ToggleDisableC.Parent = ToggleDisable
				local funcs = {
					SetState = function(self, state)
						if state == nil then
							state = not library.flags[flag]
						end
						if library.flags[flag] == state then
							return
						end
						services.TweenService
							:Create(
								ToggleSwitch,
								TweenInfo.new(0.2),
								{
									Position = UDim2.new(0, (state and ToggleSwitch.Size.X.Offset / 2 or 0), 0, 0),
									BackgroundColor3 = (state and Color3.fromRGB(255, 255, 255) or beijingColor),
								}
							)
							:Play()
						library.flags[flag] = state
						callback(state)
					end,
					Module = ToggleModule,
				}
				if enabled ~= false then
					funcs:SetState(flag, true)
				end
				ToggleBtn.MouseButton1Click:Connect(function()
					funcs:SetState()
				end)
				return funcs
			end
			function section.Keybind(section, text, default, callback)
				local callback = callback or function() end
				assert(text, "No text provided")
				assert(default, "No default key provided")
				local default = (typeof(default) == "string" and Enum.KeyCode[default] or default)
				local banned = {
					Return = true,
					Space = true,
					Tab = true,
					Backquote = true,
					CapsLock = true,
					Escape = true,
					Unknown = true,
				}
				local shortNames = {
					RightControl = "Right Ctrl",
					LeftControl = "Left Ctrl",
					LeftShift = "Left Shift",
					RightShift = "Right Shift",
					Semicolon = ";",
					Quote = '"',
					LeftBracket = "[",
					RightBracket = "]",
					Equals = "=",
					Minus = "-",
					RightAlt = "Right Alt",
					LeftAlt = "Left Alt",
				}
				local bindKey = default
				local keyTxt = (default and (shortNames[default.Name] or default.Name) or "None")
				local KeybindModule = Instance.new("Frame")
				local KeybindBtn = Instance.new("TextButton")
				local KeybindBtnC = Instance.new("UICorner")
				local KeybindValue = Instance.new("TextButton")
				local KeybindValueC = Instance.new("UICorner")
				local KeybindL = Instance.new("UIListLayout")
				local UIPadding = Instance.new("UIPadding")
				KeybindModule.Name = "KeybindModule"
				KeybindModule.Parent = Objs
				KeybindModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				KeybindModule.BackgroundTransparency = 1.000
				KeybindModule.BorderSizePixel = 0
				KeybindModule.Position = UDim2.new(0, 0, 0, 0)
				KeybindModule.Size = UDim2.new(0, 428, 0, 38)
				KeybindBtn.Name = "KeybindBtn"
				KeybindBtn.Parent = KeybindModule
				KeybindBtn.BackgroundColor3 = zyColor
				KeybindBtn.BorderSizePixel = 0
				KeybindBtn.Size = UDim2.new(0, 428, 0, 38)
				KeybindBtn.AutoButtonColor = false
				KeybindBtn.Font = Enum.Font.GothamSemibold
				KeybindBtn.Text = "   " .. text
				KeybindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
				KeybindBtn.TextSize = 16.000
				KeybindBtn.TextXAlignment = Enum.TextXAlignment.Left
				KeybindBtnC.CornerRadius = UDim.new(0, 6)
				KeybindBtnC.Name = "KeybindBtnC"
				KeybindBtnC.Parent = KeybindBtn
				KeybindValue.Name = "KeybindValue"
				KeybindValue.Parent = KeybindBtn
				KeybindValue.BackgroundColor3 = Background
				KeybindValue.BorderSizePixel = 0
				KeybindValue.Position = UDim2.new(0.763033211, 0, 0.289473683, 0)
				KeybindValue.Size = UDim2.new(0, 100, 0, 28)
				KeybindValue.AutoButtonColor = false
				KeybindValue.Font = Enum.Font.Gotham
				KeybindValue.Text = keyTxt
				KeybindValue.TextColor3 = Color3.fromRGB(255, 255, 255)
				KeybindValue.TextSize = 14.000
				KeybindValueC.CornerRadius = UDim.new(0, 6)
				KeybindValueC.Name = "KeybindValueC"
				KeybindValueC.Parent = KeybindValue
				KeybindL.Name = "KeybindL"
				KeybindL.Parent = KeybindBtn
				KeybindL.HorizontalAlignment = Enum.HorizontalAlignment.Right
				KeybindL.SortOrder = Enum.SortOrder.LayoutOrder
				KeybindL.VerticalAlignment = Enum.VerticalAlignment.Center
				UIPadding.Parent = KeybindBtn
				UIPadding.PaddingRight = UDim.new(0, 6)
				services.UserInputService.InputBegan:Connect(function(inp, gpe)
					if gpe then
						return
					end
					if inp.UserInputType ~= Enum.UserInputType.Keyboard then
						return
					end
					if inp.KeyCode ~= bindKey then
						return
					end
					callback(bindKey.Name)
				end)
				KeybindValue.MouseButton1Click:Connect(function()
					KeybindValue.Text = "..."
					wait()
					local key, uwu = services.UserInputService.InputEnded:Wait()
					local keyName = tostring(key.KeyCode.Name)
					if key.UserInputType ~= Enum.UserInputType.Keyboard then
						KeybindValue.Text = keyTxt
						return
					end
					if banned[keyName] then
						KeybindValue.Text = keyTxt
						return
					end
					wait()
					bindKey = Enum.KeyCode[keyName]
					KeybindValue.Text = shortNames[keyName] or keyName
				end)
				KeybindValue:GetPropertyChangedSignal("TextBounds"):Connect(function()
					KeybindValue.Size = UDim2.new(0, KeybindValue.TextBounds.X + 30, 0, 28)
				end)
				KeybindValue.Size = UDim2.new(0, KeybindValue.TextBounds.X + 30, 0, 28)
			end
			function section.Textbox(section, text, flag, default, callback)
				local callback = callback or function() end
				assert(text, "No text provided")
				assert(flag, "No flag provided")
				assert(default, "No default text provided")
				library.flags[flag] = default
				local TextboxModule = Instance.new("Frame")
				local TextboxBack = Instance.new("TextButton")
				local TextboxBackC = Instance.new("UICorner")
				local BoxBG = Instance.new("TextButton")
				local BoxBGC = Instance.new("UICorner")
				local TextBox = Instance.new("TextBox")
				local TextboxBackL = Instance.new("UIListLayout")
				local TextboxBackP = Instance.new("UIPadding")
				TextboxModule.Name = "TextboxModule"
				TextboxModule.Parent = Objs
				TextboxModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextboxModule.BackgroundTransparency = 1.000
				TextboxModule.BorderSizePixel = 0
				TextboxModule.Position = UDim2.new(0, 0, 0, 0)
				TextboxModule.Size = UDim2.new(0, 428, 0, 38)
				TextboxBack.Name = "TextboxBack"
				TextboxBack.Parent = TextboxModule
				TextboxBack.BackgroundColor3 = zyColor
				TextboxBack.BorderSizePixel = 0
				TextboxBack.Size = UDim2.new(0, 428, 0, 38)
				TextboxBack.AutoButtonColor = false
				TextboxBack.Font = Enum.Font.GothamSemibold
				TextboxBack.Text = "   " .. text
				TextboxBack.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextboxBack.TextSize = 16.000
				TextboxBack.TextXAlignment = Enum.TextXAlignment.Left
				TextboxBackC.CornerRadius = UDim.new(0, 6)
				TextboxBackC.Name = "TextboxBackC"
				TextboxBackC.Parent = TextboxBack
				BoxBG.Name = "BoxBG"
				BoxBG.Parent = TextboxBack
				BoxBG.BackgroundColor3 = Background
				BoxBG.BorderSizePixel = 0
				BoxBG.Position = UDim2.new(0.763033211, 0, 0.289473683, 0)
				BoxBG.Size = UDim2.new(0, 100, 0, 28)
				BoxBG.AutoButtonColor = false
				BoxBG.Font = Enum.Font.Gotham
				BoxBG.Text = ""
				BoxBG.TextColor3 = Color3.fromRGB(255, 255, 255)
				BoxBG.TextSize = 14.000
				BoxBGC.CornerRadius = UDim.new(0, 6)
				BoxBGC.Name = "BoxBGC"
				BoxBGC.Parent = BoxBG
				TextBox.Parent = BoxBG
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundTransparency = 1.000
				TextBox.BorderSizePixel = 0
				TextBox.Size = UDim2.new(1, 0, 1, 0)
				TextBox.Font = Enum.Font.Gotham
				TextBox.Text = default
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.TextSize = 14.000
				TextboxBackL.Name = "TextboxBackL"
				TextboxBackL.Parent = TextboxBack
				TextboxBackL.HorizontalAlignment = Enum.HorizontalAlignment.Right
				TextboxBackL.SortOrder = Enum.SortOrder.LayoutOrder
				TextboxBackL.VerticalAlignment = Enum.VerticalAlignment.Center
				TextboxBackP.Name = "TextboxBackP"
				TextboxBackP.Parent = TextboxBack
				TextboxBackP.PaddingRight = UDim.new(0, 6)
				TextBox.FocusLost:Connect(function()
					if TextBox.Text == "" then
						TextBox.Text = default
					end
					library.flags[flag] = TextBox.Text
					callback(TextBox.Text)
				end)
				TextBox:GetPropertyChangedSignal("TextBounds"):Connect(function()
					BoxBG.Size = UDim2.new(0, TextBox.TextBounds.X + 30, 0, 28)
				end)
				BoxBG.Size = UDim2.new(0, TextBox.TextBounds.X + 30, 0, 28)
			end
			function section.Slider(section, text, flag, default, min, max, precise, callback)
				local callback = callback or function() end
				local min = min or 1
				local max = max or 10
				local default = default or min
				local precise = precise or false
				library.flags[flag] = default
				assert(text, "No text provided")
				assert(flag, "No flag provided")
				assert(default, "No default value provided")
				local SliderModule = Instance.new("Frame")
				local SliderBack = Instance.new("TextButton")
				local SliderBackC = Instance.new("UICorner")
				local SliderBar = Instance.new("Frame")
				local SliderBarC = Instance.new("UICorner")
				local SliderPart = Instance.new("Frame")
				local SliderPartC = Instance.new("UICorner")
				local SliderValBG = Instance.new("TextButton")
				local SliderValBGC = Instance.new("UICorner")
				local SliderValue = Instance.new("TextBox")
				local MinSlider = Instance.new("TextButton")
				local AddSlider = Instance.new("TextButton")
				SliderModule.Name = "SliderModule"
				SliderModule.Parent = Objs
				SliderModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				SliderModule.BackgroundTransparency = 1.000
				SliderModule.BorderSizePixel = 0
				SliderModule.Position = UDim2.new(0, 0, 0, 0)
				SliderModule.Size = UDim2.new(0, 428, 0, 38)
				SliderBack.Name = "SliderBack"
				SliderBack.Parent = SliderModule
				SliderBack.BackgroundColor3 = zyColor
				SliderBack.BorderSizePixel = 0
				SliderBack.Size = UDim2.new(0, 428, 0, 38)
				SliderBack.AutoButtonColor = false
				SliderBack.Font = Enum.Font.GothamSemibold
				SliderBack.Text = "   " .. text
				SliderBack.TextColor3 = Color3.fromRGB(255, 255, 255)
				SliderBack.TextSize = 16.000
				SliderBack.TextXAlignment = Enum.TextXAlignment.Left
				SliderBackC.CornerRadius = UDim.new(0, 6)
				SliderBackC.Name = "SliderBackC"
				SliderBackC.Parent = SliderBack
				SliderBar.Name = "SliderBar"
				SliderBar.Parent = SliderBack
				SliderBar.AnchorPoint = Vector2.new(0, 0.5)
				SliderBar.BackgroundColor3 = Background
				SliderBar.BorderSizePixel = 0
				SliderBar.Position = UDim2.new(0.369000018, 40, 0.5, 0)
				SliderBar.Size = UDim2.new(0, 140, 0, 12)
				SliderBarC.CornerRadius = UDim.new(0, 4)
				SliderBarC.Name = "SliderBarC"
				SliderBarC.Parent = SliderBar
				SliderPart.Name = "SliderPart"
				SliderPart.Parent = SliderBar
				SliderPart.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				SliderPart.BorderSizePixel = 0
				SliderPart.Size = UDim2.new(0, 54, 0, 13)
				SliderPartC.CornerRadius = UDim.new(0, 4)
				SliderPartC.Name = "SliderPartC"
				SliderPartC.Parent = SliderPart
				SliderValBG.Name = "SliderValBG"
				SliderValBG.Parent = SliderBack
				SliderValBG.BackgroundColor3 = Background
				SliderValBG.BorderSizePixel = 0
				SliderValBG.Position = UDim2.new(0.883177578, 0, 0.131578952, 0)
				SliderValBG.Size = UDim2.new(0, 44, 0, 28)
				SliderValBG.AutoButtonColor = false
				SliderValBG.Font = Enum.Font.Gotham
				SliderValBG.Text = ""
				SliderValBG.TextColor3 = Color3.fromRGB(255, 255, 255)
				SliderValBG.TextSize = 14.000
				SliderValBGC.CornerRadius = UDim.new(0, 6)
				SliderValBGC.Name = "SliderValBGC"
				SliderValBGC.Parent = SliderValBG
				SliderValue.Name = "SliderValue"
				SliderValue.Parent = SliderValBG
				SliderValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				SliderValue.BackgroundTransparency = 1.000
				SliderValue.BorderSizePixel = 0
				SliderValue.Size = UDim2.new(1, 0, 1, 0)
				SliderValue.Font = Enum.Font.Gotham
				SliderValue.Text = "1000"
				SliderValue.TextColor3 = Color3.fromRGB(255, 255, 255)
				SliderValue.TextSize = 14.000
				MinSlider.Name = "MinSlider"
				MinSlider.Parent = SliderModule
				MinSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				MinSlider.BackgroundTransparency = 1.000
				MinSlider.BorderSizePixel = 0
				MinSlider.Position = UDim2.new(0.296728969, 40, 0.236842096, 0)
				MinSlider.Size = UDim2.new(0, 20, 0, 20)
				MinSlider.Font = Enum.Font.Gotham
				MinSlider.Text = "-"
				MinSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
				MinSlider.TextSize = 24.000
				MinSlider.TextWrapped = true
				AddSlider.Name = "AddSlider"
				AddSlider.Parent = SliderModule
				AddSlider.AnchorPoint = Vector2.new(0, 0.5)
				AddSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				AddSlider.BackgroundTransparency = 1.000
				AddSlider.BorderSizePixel = 0
				AddSlider.Position = UDim2.new(0.810906529, 0, 0.5, 0)
				AddSlider.Size = UDim2.new(0, 20, 0, 20)
				AddSlider.Font = Enum.Font.Gotham
				AddSlider.Text = "+"
				AddSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
				AddSlider.TextSize = 24.000
				AddSlider.TextWrapped = true
				local funcs = {
					SetValue = function(self, value)
						local percent = (mouse.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X
						if value then
							percent = (value - min) / (max - min)
						end
						percent = math.clamp(percent, 0, 1)
						if precise then
							value = value or tonumber(string.format("%.1f", tostring(min + (max - min) * percent)))
						else
							value = value or math.floor(min + (max - min) * percent)
						end
						library.flags[flag] = tonumber(value)
						SliderValue.Text = tostring(value)
						SliderPart.Size = UDim2.new(percent, 0, 1, 0)
						callback(tonumber(value))
					end,
				}
				MinSlider.MouseButton1Click:Connect(function()
					local currentValue = library.flags[flag]
					currentValue = math.clamp(currentValue - 1, min, max)
					funcs:SetValue(currentValue)
				end)
				AddSlider.MouseButton1Click:Connect(function()
					local currentValue = library.flags[flag]
					currentValue = math.clamp(currentValue + 1, min, max)
					funcs:SetValue(currentValue)
				end)
				funcs:SetValue(default)
				local dragging, boxFocused, allowed = false, false, { [""] = true, ["-"] = true }
				SliderBar.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						funcs:SetValue()
						dragging = true
					end
				end)
				services.UserInputService.InputEnded:Connect(function(input)
					if dragging and input.UserInputType == Enum.UserInputType.MouseButton1 then
						dragging = false
					end
				end)
				services.UserInputService.InputChanged:Connect(function(input)
					if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
						funcs:SetValue()
					end
				end)
				SliderBar.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch then
						funcs:SetValue()
						dragging = true
					end
				end)
				services.UserInputService.InputEnded:Connect(function(input)
					if dragging and input.UserInputType == Enum.UserInputType.Touch then
						dragging = false
					end
				end)
				services.UserInputService.InputChanged:Connect(function(input)
					if dragging and input.UserInputType == Enum.UserInputType.Touch then
						funcs:SetValue()
					end
				end)
				SliderValue.Focused:Connect(function()
					boxFocused = true
				end)
				SliderValue.FocusLost:Connect(function()
					boxFocused = false
					if SliderValue.Text == "" then
						funcs:SetValue(default)
					end
				end)
				SliderValue:GetPropertyChangedSignal("Text"):Connect(function()
					if not boxFocused then
						return
					end
					SliderValue.Text = SliderValue.Text:gsub("%D+", "")
					local text = SliderValue.Text
					if not tonumber(text) then
						SliderValue.Text = SliderValue.Text:gsub("%D+", "")
					elseif not allowed[text] then
						if tonumber(text) > max then
							text = max
							SliderValue.Text = tostring(max)
						end
						funcs:SetValue(tonumber(text))
					end
				end)
				return funcs
			end
			function section.Dropdown(section, text, flag, options, callback)
				local callback = callback or function() end
				local options = options or {}
				assert(text, "No text provided")
				assert(flag, "No flag provided")
				library.flags[flag] = nil
				local DropdownModule = Instance.new("Frame")
				local DropdownTop = Instance.new("TextButton")
				local DropdownTopC = Instance.new("UICorner")
				local DropdownOpen = Instance.new("TextButton")
				local DropdownText = Instance.new("TextBox")
				local DropdownModuleL = Instance.new("UIListLayout")
				local Option = Instance.new("TextButton")
				local OptionC = Instance.new("UICorner")
				DropdownModule.Name = "DropdownModule"
				DropdownModule.Parent = Objs
				DropdownModule.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				DropdownModule.BackgroundTransparency = 1.000
				DropdownModule.BorderSizePixel = 0
				DropdownModule.ClipsDescendants = true
				DropdownModule.Position = UDim2.new(0, 0, 0, 0)
				DropdownModule.Size = UDim2.new(0, 428, 0, 38)
				DropdownTop.Name = "DropdownTop"
				DropdownTop.Parent = DropdownModule
				DropdownTop.BackgroundColor3 = zyColor
				DropdownTop.BorderSizePixel = 0
				DropdownTop.Size = UDim2.new(0, 428, 0, 38)
				DropdownTop.AutoButtonColor = false
				DropdownTop.Font = Enum.Font.GothamSemibold
				DropdownTop.Text = ""
				DropdownTop.TextColor3 = Color3.fromRGB(255, 255, 255)
				DropdownTop.TextSize = 16.000
				DropdownTop.TextXAlignment = Enum.TextXAlignment.Left
				DropdownTopC.CornerRadius = UDim.new(0, 6)
				DropdownTopC.Name = "DropdownTopC"
				DropdownTopC.Parent = DropdownTop
				DropdownOpen.Name = "DropdownOpen"
				DropdownOpen.Parent = DropdownTop
				DropdownOpen.AnchorPoint = Vector2.new(0, 0.5)
				DropdownOpen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				DropdownOpen.BackgroundTransparency = 1.000
				DropdownOpen.BorderSizePixel = 0
				DropdownOpen.Position = UDim2.new(0.918383181, 0, 0.5, 0)
				DropdownOpen.Size = UDim2.new(0, 20, 0, 20)
				DropdownOpen.Font = Enum.Font.Gotham
				DropdownOpen.Text = "+"
				DropdownOpen.TextColor3 = Color3.fromRGB(255, 255, 255)
				DropdownOpen.TextSize = 24.000
				DropdownOpen.TextWrapped = true
				DropdownText.Name = "DropdownText"
				DropdownText.Parent = DropdownTop
				DropdownText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				DropdownText.BackgroundTransparency = 1.000
				DropdownText.BorderSizePixel = 0
				DropdownText.Position = UDim2.new(0.0373831764, 0, 0, 0)
				DropdownText.Size = UDim2.new(0, 184, 0, 38)
				DropdownText.Font = Enum.Font.GothamSemibold
				DropdownText.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
				DropdownText.PlaceholderText = text
				DropdownText.Text = ""
				DropdownText.TextColor3 = Color3.fromRGB(255, 255, 255)
				DropdownText.TextSize = 16.000
				DropdownText.TextXAlignment = Enum.TextXAlignment.Left
				DropdownModuleL.Name = "DropdownModuleL"
				DropdownModuleL.Parent = DropdownModule
				DropdownModuleL.SortOrder = Enum.SortOrder.LayoutOrder
				DropdownModuleL.Padding = UDim.new(0, 4)
				local setAllVisible = function()
					local options = DropdownModule:GetChildren()
					for i = 1, #options do
						local option = options[i]
						if option:IsA("TextButton") and option.Name:match("Option_") then
							option.Visible = true
						end
					end
				end
				local searchDropdown = function(text)
					local options = DropdownModule:GetChildren()
					for i = 1, #options do
						local option = options[i]
						if text == "" then
							setAllVisible()
						else
							if option:IsA("TextButton") and option.Name:match("Option_") then
								if option.Text:lower():match(text:lower()) then
									option.Visible = true
								else
									option.Visible = false
								end
							end
						end
					end
				end
				local open = false
				local ToggleDropVis = function()
					open = not open
					if open then
						setAllVisible()
					end
					DropdownOpen.Text = (open and "-" or "+")
					DropdownModule.Size =
						UDim2.new(0, 428, 0, (open and DropdownModuleL.AbsoluteContentSize.Y + 4 or 38))
				end
				DropdownOpen.MouseButton1Click:Connect(ToggleDropVis)
				DropdownText.Focused:Connect(function()
					if open then
						return
					end
					ToggleDropVis()
				end)
				DropdownText:GetPropertyChangedSignal("Text"):Connect(function()
					if not open then
						return
					end
					searchDropdown(DropdownText.Text)
				end)
				DropdownModuleL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					if not open then
						return
					end
					DropdownModule.Size = UDim2.new(0, 428, 0, (DropdownModuleL.AbsoluteContentSize.Y + 4))
				end)
				local funcs = {}
				funcs.AddOption = function(self, option)
					local Option = Instance.new("TextButton")
					local OptionC = Instance.new("UICorner")
					Option.Name = "Option_" .. option
					Option.Parent = DropdownModule
					Option.BackgroundColor3 = zyColor
					Option.BorderSizePixel = 0
					Option.Position = UDim2.new(0, 0, 0.328125, 0)
					Option.Size = UDim2.new(0, 428, 0, 26)
					Option.AutoButtonColor = false
					Option.Font = Enum.Font.Gotham
					Option.Text = option
					Option.TextColor3 = Color3.fromRGB(255, 255, 255)
					Option.TextSize = 14.000
					OptionC.CornerRadius = UDim.new(0, 6)
					OptionC.Name = "OptionC"
					OptionC.Parent = Option
					Option.MouseButton1Click:Connect(function()
						ToggleDropVis()
						callback(Option.Text)
						DropdownText.Text = Option.Text
						library.flags[flag] = Option.Text
					end)
				end
				funcs.RemoveOption = function(self, option)
					local option = DropdownModule:FindFirstChild("Option_" .. option)
					if option then
						option:Destroy()
					end
				end
				funcs.SetOptions = function(self, options)
					for _, v in next, DropdownModule:GetChildren() do
						if v.Name:match("Option_") then
							v:Destroy()
						end
					end
					for _, v in next, options do
						funcs:AddOption(v)
					end
				end
				funcs:SetOptions(options)
				return funcs
			end
			return section
		end
		return tab
	end
	return window
end
return library

end)()
local window = library:new("餐厅加速")

-- 2. 服务
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

-- 3. 工具
local notify = function(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = tostring(title or "餐厅加速"),
            Text = tostring(text or ""),
            Duration = duration or 2,
        })
    end)
end

local spawn = (task and task.spawn) or spawn
local wait = (task and task.wait) or wait
local clock = (os and os.clock) and os.clock or tick

local function getCharacter()
    return LocalPlayer and LocalPlayer.Character
end

local function getHumanoid()
    local char = getCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function getHRP()
    local char = getCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- 4. 配置
local cfg = {
    chefBoost = false,
    npcBoost = false,
    chaosBoost = false,

    chefSpeed = 160,
    npcSpeed = 120,
    chaosSpeed = 200,

    realBoost = 0.7,        -- 实际加速强度 (0=纯视觉 WalkSpeed, >0=沿移动方向助推)

    autoSeat = false,       -- 自动安排座位
    seatDist = 60,          -- 座位/顾客交互距离
    seatDelay = 0.3,        -- 安排座位间隔

    autoOrder = false,      -- 自动点单
    orderDelay = 0.3,       -- 点单间隔

    autoWash = false,       -- 自动洗碗
    washDist = 400,         -- 洗碗交互距离 (脏盘→洗碗机可能相隔很远, 默认放宽)
    washDelay = 0.3,        -- 洗碗间隔

    autoCollect = false,    -- 自动领钱
    collectDist = 60,       -- 领钱交互距离
    collectDelay = 0.3,     -- 领钱间隔

    antiAFK = true,         -- 反AFK (防止约20分钟闲置自动掉线)
    afkInterval = 180,      -- 反AFK重置间隔(秒)

    playerSpeed = 0,        -- 玩家跑步叠倍速 (0=关闭, 大于16即提速)

    fly = false,            -- 飞行
    flySpeed = 60,          -- 飞行速度
    flyAuto = true,         -- 自动前进 (沿角色面朝方向, 适合手机端)

    noclip = false,         -- 穿墙

    notifications = true,
}

local function info(text)
    if cfg.notifications then
        notify("餐厅加速", text)
    end
end

-- 5. NPC 缓存
local npcCache = {}
local npcCacheTime = 0
local function getNPCHumanoids()
    local now = clock()
    if now - npcCacheTime < 3 and #npcCache > 0 then
        return npcCache
    end
    npcCache = {}
    local char = getCharacter()
    pcall(function()
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Model") and v ~= char and v:FindFirstChild("Humanoid") then
                table.insert(npcCache, v)
            end
        end
    end)
    npcCacheTime = now
    return npcCache
end

-- 6. 加速循环 (合并三档, 按最高开启档生效)
--    实际加速: 除修改 WalkSpeed + 动画速度外, 沿 NPC 移动方向额外瞬移助推,
--    让员工/厨师即使在某些服务器权威场景下也能真正快速移动。
spawn(function()
    while true do
        local speed, anim = 0, 1
        if cfg.chaosBoost then
            speed, anim = cfg.chaosSpeed, 10.0
        elseif cfg.chefBoost then
            speed, anim = cfg.chefSpeed, 5.0
        elseif cfg.npcBoost then
            speed, anim = cfg.npcSpeed, 3.5
        end

        if speed > 0 then
            for _, v in ipairs(getNPCHumanoids()) do
                local hum = v:FindFirstChild("Humanoid")
                local root = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 then
                    pcall(function()
                        hum.WalkSpeed = speed
                        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
                            pcall(function() t:AdjustSpeed(anim) end)
                        end
                    end)
                    -- 实际加速: 沿移动方向 CFrame 助推
                    pcall(function()
                        if root and root:IsA("BasePart") and cfg.realBoost > 0 then
                            local md = hum.MoveDirection
                            if md and md.Magnitude > 0.05 then
                                local step = md.Unit * (speed * 0.1 * cfg.realBoost)
                                root.CFrame = root.CFrame + step
                            end
                        end
                    end)
                end
            end
            if cfg.chaosBoost then
                local hum = getHumanoid()
                if hum then
                    pcall(function() hum.WalkSpeed = cfg.chaosSpeed end)
                end
            end
        end

        wait(0.1)
    end
end)

-- 7. ProximityPrompt 交互 (传送 + 触发)
local promptCache = {}
local promptCacheTime = 0
local function getPromptList()
    local now = clock()
    if now - promptCacheTime < 2 then
        return promptCache
    end
    promptCache = {}
    local roots = { Workspace }
    local debris = Workspace:FindFirstChild("_DEBRIS")
    if debris then
        table.insert(roots, debris)
    end
    pcall(function()
        for _, root in ipairs(roots) do
            for _, v in ipairs(root:GetDescendants()) do
                if v:IsA("ProximityPrompt") then
                    table.insert(promptCache, v)
                end
            end
        end
    end)
    promptCacheTime = now
    return promptCache
end

local function promptMatches(prompt, keywords)
    local txt = tostring(prompt.ActionText or ""):lower()
    for _, kw in ipairs(keywords) do
        if txt:find(tostring(kw):lower(), 1, true) then
            return true
        end
    end
    return false
end

local function promptPosition(prompt)
    local parent = prompt.Parent
    while parent do
        if parent:IsA("BasePart") then
            return parent.Position
        end
        if parent:IsA("Model") then
            local prim = parent.PrimaryPart or parent:FindFirstChild("HumanoidRootPart")
            if prim and prim:IsA("BasePart") then
                return prim.Position
            end
        end
        parent = parent.Parent
    end
    return nil
end

local function triggerPrompt(prompt)
    if not prompt or not prompt.Parent then return false end
    pcall(function() prompt:InputHoldBegin(); wait(0.03); prompt:InputHoldEnd() end)
    pcall(function() prompt.Triggered:Fire(LocalPlayer) end)
    return true
end

-- 通用交互: 找最近匹配交互点 → 传送 → 触发 (防抖按功能隔离)
-- exclude: 可选, 排除按钮文字关键词 (防止把收盘子/洗碗/领钱误会成点单等)
local lastWork = {}
local function doInteract(keywords, scope, dist, exclude)
    local hrp = getHRP()
    if not hrp then return false end
    local function isExcluded(p)
        if not exclude or #exclude == 0 then return false end
        local txt = tostring(p.ActionText or ""):lower()
        for _, ex in ipairs(exclude) do
            if txt:find(ex:lower(), 1, true) then return true end
        end
        return false
    end
    local best, bestDist = nil, math.huge
    for _, p in ipairs(getPromptList()) do
        if promptMatches(p, keywords) and not isExcluded(p) then
            local pos = promptPosition(p)
            if pos then
                local d = (pos - hrp.Position).Magnitude
                if d < bestDist then
                    bestDist, best = d, p
                end
            end
        end
    end
    if not best or bestDist > dist then
        return false
    end

    local now = clock()
    if lastWork[scope] and lastWork[scope].prompt == best and now - lastWork[scope].time < 1 then
        return false
    end
    lastWork[scope] = { prompt = best, time = now }

    local pos = promptPosition(best)
    if pos then
        pcall(function() hrp.CFrame = CFrame.new(pos) + Vector3.new(0, 2, 0) end)
        wait(0.03)
    end
    triggerPrompt(best)
    return true
end

-- 真实远程事件通道 (ReplicatedStorage.Network 下的 RemoteFunction)
--   收脏盘      -> InvokeServer(实体id, "DirtyDishTake")
--   放洗碗机    -> InvokeServer(实体id, "DishDeposit")
--   收银台领钱  -> InvokeServer(实体id, "RegisterCollect")
--   小费罐领取  -> InvokeServer(实体id, "TipJarClaim")
local function getNetwork()
    local rs = game:GetService("ReplicatedStorage")
    return rs and rs:FindFirstChild("Network")
end

local function getEntityRemote()
    local net = getNetwork()
    if not net then return nil end
    local kids = net:GetChildren()
    -- 实体操作(领钱/洗碗/点单)统一走 Network:GetChildren()[15] 这个 RemoteFunction
    local prefer = kids[15]
    if prefer and prefer:IsA("RemoteFunction") then
        return prefer
    end
    for _, c in ipairs(kids) do
        if c:IsA("RemoteFunction") then
            return c
        end
    end
    return nil
end

local function findEntityId(model)
    if not model then return nil end
    for _, k in ipairs({ "EntityId", "Id", "Entity" }) do
        local v = model:GetAttribute(k)
        if type(v) == "string" and #v > 10 then return v end
    end
    for _, k in ipairs({ "EntityId", "Id", "Entity" }) do
        local c = model:FindFirstChild(k)
        if c and c:IsA("StringValue") and type(c.Value) == "string" and #c.Value > 10 then
            return c.Value
        end
    end
    local n = model.Name
    if type(n) == "string" then
        -- 纯 uuid 命名
        if n:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x") then
            return n
        end
        -- "显示名_uuid" 后缀命名 (如 Cash Register_b4ae9d3c-...)
        local id = n:match("_(%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x)$")
        if id then return id end
    end
    return nil
end

local function modelFromPrompt(prompt)
    local p = prompt and prompt.Parent
    while p do
        if p:IsA("Model") then
            return p
        end
        p = p.Parent
    end
    return nil
end

local function modelPosition(model)
    local prim = model and model.PrimaryPart
    if prim and prim:IsA("BasePart") then return prim.Position end
    local hrp = model and model:FindFirstChild("HumanoidRootPart")
    if hrp and hrp:IsA("BasePart") then return hrp.Position end
    if model then
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then return d.Position end
        end
    end
    return nil
end

-- 扫描所有带实体 ID 的 Model (缓存 2 秒)
local entityCache = {}
local entityCacheTime = 0
local function getAllEntities()
    local now = clock()
    if now - entityCacheTime < 2 and #entityCache > 0 then
        return entityCache
    end
    entityCache = {}
    local roots = { Workspace }
    local debris = Workspace:FindFirstChild("_DEBRIS")
    if debris then table.insert(roots, debris) end
    pcall(function()
        for _, r in ipairs(roots) do
            for _, m in ipairs(r:GetDescendants()) do
                if m:IsA("Model") then
                    local id = findEntityId(m)
                    if id then
                        table.insert(entityCache, { model = m, id = id })
                    end
                end
            end
        end
    end)
    entityCacheTime = now
    return entityCache
end

-- 通用实体动作: 按「模型名关键词」优先, 回退「按钮文字」。
-- 传送过去后, 真实远程事件优先 (InvokeServer), 失败再触发交互。
-- excludeNames: 可选的模型名排除关键词 (如排除 GroundCurrency 地面钱)
local function doEntityAction(action, nameKeywords, textKeywords, scope, dist, excludeNames)
    local hrp = getHRP()
    if not hrp then return false end

    local function isExcluded(model)
        if not model or not excludeNames or #excludeNames == 0 then return false end
        local mn = model.Name:lower()
        for _, ex in ipairs(excludeNames) do
            if mn:find(ex:lower(), 1, true) then return true end
        end
        return false
    end

    local bestModel, bestId, bestPos, bestPrompt = nil, nil, nil, nil
    local bestDist = math.huge

    -- 1) 按模型名匹配 (精确, 因为有 EntityId)
    for _, e in ipairs(getAllEntities()) do
        if not isExcluded(e.model) then
            local nm = e.model.Name:lower()
            local ok = false
            for _, kw in ipairs(nameKeywords) do
                if nm:find(kw:lower(), 1, true) then ok = true break end
            end
            if ok then
                local pos = modelPosition(e.model)
                if pos then
                    local d = (pos - hrp.Position).Magnitude
                    if d < bestDist then
                        bestDist, bestModel, bestId, bestPos = d, e.model, e.id, pos
                    end
                end
            end
        end
    end

    -- 2) 名字没匹配到 -> 回退按钮文字
    if not bestModel and textKeywords then
        for _, p in ipairs(getPromptList()) do
            if promptMatches(p, textKeywords) then
                local m = modelFromPrompt(p)
                if not isExcluded(m) then
                    local pos = promptPosition(p)
                    if pos then
                        local d = (pos - hrp.Position).Magnitude
                        if d < bestDist then
                            bestDist = d
                            bestModel = m
                            bestId = m and findEntityId(m)
                            bestPos = pos
                            bestPrompt = p
                        end
                    end
                end
            end
        end
    end

    if not bestModel or bestDist > dist then
        return false
    end

    local now = clock()
    if lastWork[scope] and lastWork[scope].model == bestModel and now - lastWork[scope].time < 1 then
        return false
    end
    lastWork[scope] = { model = bestModel, time = now }

    if bestPos then
        pcall(function() hrp.CFrame = CFrame.new(bestPos) + Vector3.new(0, 2, 0) end)
        wait(0.15)
    end

    local sent = false
    local result = nil
    pcall(function()
        local remote = getEntityRemote()
        if remote and bestId then
            result = remote:InvokeServer(bestId, action)
            sent = true
        end
    end)
    -- 服务端明确返回 false 时, 视为失败并回退触发交互
    if result == false then
        sent = false
    end
    if not sent then
        -- 回退: 找该模型下的 ProximityPrompt 触发
        local prompt = bestPrompt
        if not prompt then
            for _, c in ipairs(bestModel:GetDescendants()) do
                if c:IsA("ProximityPrompt") then prompt = c break end
            end
        end
        if prompt then
            triggerPrompt(prompt)
        end
    end
    return true
end

-- 安排座位: 引导顾客入座
local function seatOnce()
    return doInteract({ "安排", "座位", "入座", "引导", "迎宾", "Seat", "Assign", "Usher", "Welcome", "Guide" },
        "seat", cfg.seatDist,
        { "拿起", "收盘", "收盘子", "洗", "领取", "点单", "接单" })
end

-- 自动点单: 顾客入座点单后, 服务员过去接单
local function orderOnce()
    return doInteract({ "Order", "Take Order", "点单", "接单", "订餐", "下单", "点菜" },
        "order", cfg.seatDist,
        { "拿起", "收盘", "收盘子", "洗", "领取", "收银", "取钱", "安排", "座位", "入座" })
end

-- 自动洗碗: 全自动两步 (真实远程事件优先)
-- 按「按钮文字」精确驱动, 不猜模型名:
--   第一步 收脏盘: 按钮文字 = "拿起" (排除洗碗机/地面钱/收银台/小费罐)
--   第二步 放洗碗机: 按钮文字 = "洗" (仅当前待洗的那台洗碗机有「洗」按钮)
local function washOnce()
    -- 第一步: 收脏盘
    if doEntityAction("DirtyDishTake",
        {},  -- 不猜模型名
        { "拿起", "收盘", "收盘子", "收脏盘", "收脏", "收餐盘", "收碗", "收拾桌子", "收拾", "清理",
          "Pick Up", "Pickup", "Pick", "Grab", "Bus Table", "Collect Dish", "捡起" },
        "wash_dirty", cfg.washDist,
        { "washer", "currency", "coin", "money", "register", "tip", "钱", "币", "金币", "现金", "领取" }) then
        wait(0.3) -- 等「洗」按钮在洗碗机上刷新
        -- 第二步: 放洗碗机 (强制刷新按钮缓存, 只找带「洗」按钮的洗碗机)
        promptCacheTime = 0 -- 清缓存, 确保拿到洗碗机最新「洗」按钮状态
        doEntityAction("DishDeposit",
            {},  -- 不猜模型名
            { "洗", "洗碗", "洗盘", "洗盤", "洗完", "Wash",
              "Dishwasher", "Dish Washer", "Deposit Dish", "Load Dish", "Clean Dish" },
            "wash_machine", 1e6) -- 全场搜索, 「洗」按钮极独特不会误匹配
    end
end

-- 自动领钱: 收银台领钱 + 小费罐领取 (真实远程事件优先)
local function collectOnce()
    -- 收银台: 模型名 "cash register" (按钮文字是「领取」)
    local got = doEntityAction("RegisterCollect",
        { "cash register", "register" },
        { "领取", "领钱", "收款", "收银", "收银台", "取钱", "取现", "现金", "结账",
          "Collect Cash", "Claim Cash", "Take Cash", "Withdraw", "Cash Out", "Cash Register" },
        "collect_reg", cfg.collectDist)
    if got then wait(0.15) end
    -- 小费罐
    doEntityAction("TipJarClaim",
        { "tip jar", "tipjar", "tip" },
        { "领取小费", "领小费", "拿小费", "小费",
          "Collect Tip", "Claim Tip", "Collect Tips", "Tip Jar", "TipJar", "Grab Tips" },
        "collect_tip", cfg.collectDist)
end

-- 8. 各功能循环

-- 自动安排座位
spawn(function()
    while true do
        if cfg.autoSeat then
            seatOnce()
        end
        wait(cfg.seatDelay)
    end
end)

-- 自动点单
spawn(function()
    while true do
        if cfg.autoOrder then
            orderOnce()
        end
        wait(cfg.orderDelay)
    end
end)

-- 自动洗碗
spawn(function()
    while true do
        if cfg.autoWash then
            washOnce()
        end
        wait(cfg.washDelay)
    end
end)

-- 自动领钱
spawn(function()
    while true do
        if cfg.autoCollect then
            collectOnce()
        end
        wait(cfg.collectDelay)
    end
end)

-- 8.5 人物功能: 反AFK / 叠倍速 / 飞行 / 穿墙

-- 反AFK: 侦测闲置并周期用虚拟输入重置计时, 防止约20分钟自动掉线
spawn(function()
    pcall(function()
        LocalPlayer.Idled:Connect(function()
            if cfg.antiAFK then
                pcall(function()
                    local cam = Workspace.CurrentCamera
                    local cf = cam and cam.CFrame or CFrame.new()
                    VirtualUser:Button2Down(Vector2.new(0, 0), cf)
                    wait(0.1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), cf)
                end)
            end
        end)
    end)
    while true do
        if cfg.antiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:MoveMouse(0, 0)
            end)
        end
        wait(cfg.afkInterval)
    end
end)

-- 玩家跑步叠倍速
spawn(function()
    while true do
        if cfg.playerSpeed > 0 then
            local hum = getHumanoid()
            if hum then
                pcall(function() hum.WalkSpeed = cfg.playerSpeed end)
            end
        end
        wait(0.1)
    end
end)

-- 飞行 (BodyVelocity + BodyGyro, 支持键盘 WASD/Space/Shift 与手机摇杆水平方向)
local flyVel, flyGyro = nil, nil
local function flyCreate(root)
    if flyVel then return end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bv.Velocity = Vector3.new()
    bv.Parent = root
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    bg.D = 500
    bg.P = 10000
    bg.CFrame = root.CFrame
    bg.Parent = root
    flyVel = bv
    flyGyro = bg
end
local function flyRemove()
    if flyVel then pcall(function() flyVel:Destroy() end) flyVel = nil end
    if flyGyro then pcall(function() flyGyro:Destroy() end) flyGyro = nil end
end

spawn(function()
    while true do
        if cfg.fly then
            local root = getHRP()
            local hum = getHumanoid()
            if root and hum then
                flyCreate(root)
                pcall(function() hum.PlatformStand = true end)
                local cam = Workspace.CurrentCamera
                local cf = cam and cam.CFrame or root.CFrame
                local fwd, right = cf.LookVector, cf.RightVector
                local dir = Vector3.new()
                local up = 0

                -- 键盘 WASD
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + fwd end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - fwd end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - right end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + right end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then up = up + 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then up = up - 1 end

                -- 手机摇杆: Humanoid.MoveDirection 转成世界方向
                local md = hum.MoveDirection
                if md and md.Magnitude > 0.05 then
                    dir = dir + cam.CFrame:VectorToWorldSpace(Vector3.new(md.X, 0, md.Z))
                end

                -- 自动前进: 无任何输入时沿角色面朝方向飞行 (手机端核心)
                if cfg.flyAuto and dir.Magnitude < 0.001 and up == 0 then
                    dir = root.CFrame.LookVector
                end

                local spd = cfg.flySpeed
                if dir.Magnitude > 0.001 then dir = dir.Unit end
                if dir.Magnitude == 0 and up == 0 then
                    -- 悬停: 轻微悬空
                    flyVel.Velocity = Vector3.new(0, 0.2, 0)
                else
                    flyVel.Velocity = dir * spd + Vector3.new(0, up * spd, 0)
                end
            end
        else
            if flyVel then
                local hum = getHumanoid()
                if hum then pcall(function() hum.PlatformStand = false end) end
                flyRemove()
            end
        end
        wait(0.05)
    end
end)

-- 穿墙: 循环关闭角色所有部件碰撞 (建议配合飞行使用, 重生后恢复碰撞)
spawn(function()
    while true do
        if cfg.noclip then
            local char = getCharacter()
            if char then
                for _, v in ipairs(char:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.CanCollide = false
                    end
                end
            end
        end
        wait(0.1)
    end
end)

-- 9. 显示/隐藏界面 (M 键)
local function toggleUI()
    pcall(function()
        local gui = game:GetService("CoreGui"):FindFirstChild("REN")
        if gui then
            local main = gui:FindFirstChild("Main")
            if main then
                main.Visible = not main.Visible
            end
        end
    end)
end

-- 10. UI 界面

---- Tab 1: 自动经营 ----
local autoTab = window:Tab("自动经营")

local sSeat = autoTab:section("自动安排座位", true)
sSeat:Toggle("自动安排座位", "flag_seat", false, function(state)
    cfg.autoSeat = state
    info("自动安排座位 " .. (state and "开启" or "关闭"))
end)
sSeat:Slider("交互距离", "flag_seat_dist", 60, 10, 200, false, function(value)
    cfg.seatDist = value
end)
sSeat:Slider("安排间隔", "flag_seat_delay", 0.3, 0.1, 2, true, function(value)
    cfg.seatDelay = value
end)

local sOrder = autoTab:section("自动点单", true)
sOrder:Toggle("自动点单", "flag_order", false, function(state)
    cfg.autoOrder = state
    info("自动点单 " .. (state and "开启" or "关闭"))
end)
sOrder:Slider("点单间隔", "flag_order_delay", 0.3, 0.1, 2, true, function(value)
    cfg.orderDelay = value
end)

local sWash = autoTab:section("自动洗碗", true)
sWash:Toggle("自动洗碗", "flag_wash", false, function(state)
    cfg.autoWash = state
    info("自动洗碗 " .. (state and "开启" or "关闭"))
end)
sWash:Slider("洗碗交互距离", "flag_wash_dist", 400, 10, 2000, false, function(value)
    cfg.washDist = value
end)
sWash:Slider("洗碗间隔", "flag_wash_delay", 0.3, 0.1, 2, true, function(value)
    cfg.washDelay = value
end)

local sCollect = autoTab:section("自动领钱", true)
sCollect:Toggle("自动领钱", "flag_collect", false, function(state)
    cfg.autoCollect = state
    info("自动领钱 " .. (state and "开启" or "关闭"))
end)
sCollect:Slider("领钱交互距离", "flag_collect_dist", 60, 10, 200, false, function(value)
    cfg.collectDist = value
end)
sCollect:Slider("领钱间隔", "flag_collect_delay", 0.3, 0.1, 2, true, function(value)
    cfg.collectDelay = value
end)

---- Tab 2: 加速功能 ----
local Tab = window:Tab("加速功能")
local sBoost = Tab:section("加速开关", true)
local sSpeed = Tab:section("速度调节", true)

sBoost:Toggle("厨师加速", "flag_chef", false, function(state)
    cfg.chefBoost = state
    info("厨师加速 " .. (state and "开启" or "关闭"))
end)

sBoost:Toggle("员工加速", "flag_npc", false, function(state)
    cfg.npcBoost = state
    info("员工加速 " .. (state and "开启" or "关闭"))
end)

sBoost:Toggle("疯狂加速(全局)", "flag_chaos", false, function(state)
    cfg.chaosBoost = state
    info("疯狂加速 " .. (state and "开启" or "关闭"))
end)

sSpeed:Slider("厨师加速速度", "flag_chef_speed", 160, 50, 300, false, function(value)
    cfg.chefSpeed = value
end)

sSpeed:Slider("员工加速速度", "flag_npc_speed", 120, 50, 300, false, function(value)
    cfg.npcSpeed = value
end)

sSpeed:Slider("疯狂加速速度", "flag_chaos_speed", 200, 50, 400, false, function(value)
    cfg.chaosSpeed = value
end)

sSpeed:Slider("实际加速强度", "flag_real_boost", 0.7, 0, 3, true, function(value)
    cfg.realBoost = value
end)

---- Tab 3: 人物功能 ----
local heroTab = window:Tab("人物功能")

local sAFK = heroTab:section("反掉线", true)
sAFK:Toggle("反AFK(防20分钟掉线)", "flag_afk", false, function(state)
    cfg.antiAFK = state
    info("反AFK " .. (state and "开启" or "关闭"))
end)
sAFK:Slider("重置间隔(秒)", "flag_afk_interval", 180, 30, 600, false, function(value)
    cfg.afkInterval = value
end)

local sRun = heroTab:section("叠倍速跑步", true)
sRun:Toggle("玩家叠倍速", "flag_pspeed", false, function(state)
    cfg.playerSpeed = state and 50 or 0
    info("叠倍速 " .. (state and "50" or "关闭"))
end)
sRun:Slider("跑步速度", "flag_pspeed_v", 50, 16, 300, false, function(value)
    if cfg.playerSpeed > 0 then cfg.playerSpeed = value end
end)
sRun:Label("关闭叠倍速后会恢复默认走路速度")

local sFly = heroTab:section("飞行", true)
sFly:Toggle("飞行", "flag_fly", false, function(state)
    cfg.fly = state
    info("飞行 " .. (state and "开启" or "关闭"))
end)
sFly:Slider("飞行速度", "flag_fly_speed", 60, 10, 300, false, function(value)
    cfg.flySpeed = value
end)
sFly:Toggle("自动前进(面朝方向)", "flag_fly_auto", true, function(state)
    cfg.flyAuto = state
end)
sFly:Label("手机端建议开启; 键盘: WASD移动, 空格上升, Shift下降")

local sClip = heroTab:section("穿墙", true)
sClip:Toggle("穿墙", "flag_noclip", false, function(state)
    cfg.noclip = state
    info("穿墙 " .. (state and "开启" or "关闭"))
end)
sClip:Label("建议配合飞行使用, 重生后恢复碰撞")

---- Tab 4: 设置 ----
local setTab = window:Tab("设置")
local sSet = setTab:section("设置", true)

sSet:Label("作者: 小钦 (XiaoQin)")
sSet:Label("加群: 1084932125")

sSet:Toggle("推送通知", "flag_notify", true, function(state)
    cfg.notifications = state
end)

sSet:Keybind("显示/隐藏界面", Enum.KeyCode.M, function()
    toggleUI()
end)