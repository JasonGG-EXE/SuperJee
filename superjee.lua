-- SERVICES
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.ResetOnSpawn = false

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 500, 0, 300)
main.Position = UDim2.new(0.5, -250, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(30,30,30)
main.BorderSizePixel = 0

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "SystemBroken Clone"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(20,20,20)
title.BorderSizePixel = 0

-- SIDEBAR
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,120,1,-40)
sidebar.Position = UDim2.new(0,0,0,40)
sidebar.BackgroundColor3 = Color3.fromRGB(20,20,20)
sidebar.BorderSizePixel = 0

-- CONTENT
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-120,1,-40)
content.Position = UDim2.new(0,120,0,40)
content.BackgroundColor3 = Color3.fromRGB(35,35,35)
content.BorderSizePixel = 0

-- DRAG
local dragging, dragStart, startPos
title.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = i.Position
		startPos = main.Position
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
		local d = i.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- UI TOGGLE B
local visible = true
UIS.InputBegan:Connect(function(i,gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.B then
		visible = not visible
		main.Visible = visible
	end
end)

-- PAGE CREATOR
local pages = {}
local function newPage(name)
	local f = Instance.new("Frame", content)
	f.Size = UDim2.new(1,0,1,0)
	f.Visible = false
	f.BackgroundTransparency = 1
	pages[name] = f
	return f
end

-- TAB BUTTON
local function newTab(text, y, page)
	local b = Instance.new("TextButton", sidebar)
	b.Size = UDim2.new(1,0,0,40)
	b.Position = UDim2.new(0,0,0,y)
	b.Text = text
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(40,40,40)
	b.BorderSizePixel = 0

	b.MouseButton1Click:Connect(function()
		for _,p in pairs(pages) do p.Visible = false end
		page.Visible = true
	end)
end

-- PAGES
local PlayerPage = newPage("Player")
local MiscPage = newPage("Misc")
PlayerPage.Visible = true

-- TABS
newTab("Player",0,PlayerPage)
newTab("Misc",40,MiscPage)

-- TOGGLE BUTTON
local function toggleBtn(parent,text,y,callback)
	local t = Instance.new("TextButton", parent)
	t.Size = UDim2.new(0,200,0,40)
	t.Position = UDim2.new(0,20,0,y)
	t.Text = text.." : OFF"
	t.BackgroundColor3 = Color3.fromRGB(60,60,60)
	t.TextColor3 = Color3.new(1,1,1)
	t.Font = Enum.Font.Gotham
	t.TextSize = 14
	t.BorderSizePixel = 0

	local on = false
	t.MouseButton1Click:Connect(function()
		on = not on
		t.Text = text..(on and " : ON" or " : OFF")
		t.BackgroundColor3 = on and Color3.fromRGB(80,170,90) or Color3.fromRGB(60,60,60)
		callback(on)
	end)
end

-- SPEED
toggleBtn(PlayerPage,"Speed",20,function(on)
	local hum = player.Character and player.Character:FindFirstChild("Humanoid")
	if hum then hum.WalkSpeed = on and 32 or 16 end
end)
local TweenService = game:GetService("TweenService")
local function animateButton(btn, normalColor, hoverColor)
	btn.MouseEnter:Connect(function()
		TweenService:Create(
			btn,
			TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{BackgroundColor3 = hoverColor}
		):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(
			btn,
			TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{BackgroundColor3 = normalColor}
		):Play()
	end)

	btn.MouseButton1Down:Connect(function()
		TweenService:Create(
			btn,
			TweenInfo.new(0.08),
			{Size = btn.Size - UDim2.fromOffset(4,4)}
		):Play()
	end)

	btn.MouseButton1Up:Connect(function()
		TweenService:Create(
			btn,
			TweenInfo.new(0.08),
			{Size = btn.Size + UDim2.fromOffset(4,4)}
		):Play()
	end)
end
animateButton(
	b,
	Color3.fromRGB(40,40,40),
	Color3.fromRGB(60,60,60)
)
animateButton(
	t,
	Color3.fromRGB(60,60,60),
	Color3.fromRGB(90,90,90)
)
