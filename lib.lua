UiLib = {}
Themes = {
 Dark = {
	Color1 = Color3.fromRGB(65, 65, 65),
	Color2 = Color3.fromRGB(54, 54, 54),
	TextColor = Color3.fromRGB(161,161,161),
	GlowColor = Color3.fromRGB(255,255,255)
	
	},
	
	Uranium = {
		Color1  = Color3.fromRGB(0,0,0),
		Color2 = Color3.fromRGB(123, 255, 0),
		TextColor = Color3.fromRGB(123,255,0),
		GlowColor = Color3.fromRGB(123,255,0)
	}
}

local Theme = Themes.Dark


local Section = Instance.new("Frame")
local UIPadding_2 = Instance.new("UIPadding")
local Button_2 = Instance.new("Frame")
local ButtonElement_2 = Instance.new("TextButton")
local Section_2 = Instance.new("Frame")
local Label_2 = Instance.new("Frame")
local LabelElement_2 = Instance.new("TextLabel")
local Button_3 = Instance.new("Frame")
local ButtonElement_3 = Instance.new("TextButton")
local UIPadding_3 = Instance.new("UIPadding")
local Button_4 = Instance.new("Frame")
local ButtonElement_4 = Instance.new("TextButton")
local UIListLayout_4 = Instance.new("UIListLayout")
local Button_5 = Instance.new("Frame")
local ButtonElement_5 = Instance.new("TextButton")
local UIPadding_4 = Instance.new("UIPadding")
local UIListLayout_5 = Instance.new("UIListLayout")


 function UiLib.Window(name)
	local GUI = Instance.new("ScreenGui")
	local WindowFrame = Instance.new("Frame")
	local TopBar = Instance.new("Frame")
	local ScriptName = Instance.new("TextLabel")
	local UIPadding = Instance.new("UIPadding")
	local CloseButton = Instance.new("TextButton")
	local Tabs = Instance.new("ScrollingFrame")
	local UIListLayout_2 = Instance.new("UIListLayout")
	local UIListLayout = Instance.new("UIListLayout")
	local stroke = Instance.new("UIStroke")
	local stroke2 = Instance.new("UIStroke")
	local stroke3 = Instance.new("UIStroke")
	_Tabs = {}
	
	GUI.Name = name
	GUI.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
	GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	WindowFrame.Name = "Window"
	WindowFrame.Parent = GUI
	WindowFrame.BackgroundColor3 = Theme.Color1
	WindowFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	WindowFrame.BorderSizePixel = 0
	WindowFrame.Position = UDim2.new(0.5, 0, 0.200000003, 0)
	WindowFrame.Size = UDim2.new(0, 350, 0, 450)
	WindowFrame.Visible = true
	
	stroke.Color = Theme.GlowColor
	stroke.Thickness = 2.3
	stroke.Transparency = 0.87
	stroke.Parent = WindowFrame
	
	UIListLayout.Parent = Tabs
	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.Padding = UDim.new(0, 10)
	
	
	TopBar.Name = "TopBar"
	TopBar.Parent = WindowFrame
	TopBar.BackgroundColor3 = Theme.Color2
	TopBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TopBar.BorderSizePixel = 0
	TopBar.Position = UDim2.new(0,0,0,0)
	TopBar.Size = UDim2.new(1, 0, 0.0500000007, 0)
	TopBar.ZIndex = 3
	
	stroke2.Color = Theme.GlowColor
	stroke2.Thickness = 1
	stroke2.Transparency = 0.74
	stroke2.Parent = TopBar

	ScriptName.Name = "ScriptName"
	ScriptName.Parent = TopBar
	ScriptName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScriptName.BackgroundTransparency = 1.000
	ScriptName.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScriptName.BorderSizePixel = 0
	ScriptName.Size = UDim2.new(0.349999994, 0, 1, 0)
	ScriptName.Font = Enum.Font.Cartoon
	ScriptName.Text = name
	ScriptName.TextColor3 = Theme.TextColor
	ScriptName.TextSize = 16.000
	ScriptName.TextXAlignment = Enum.TextXAlignment.Left
	
	UIPadding.Parent = ScriptName
	UIPadding.PaddingLeft = UDim.new(0, 10)
	
	CloseButton.Name = "CloseButton"
	CloseButton.Parent = TopBar
	CloseButton.AnchorPoint = Vector2.new(1, 0)
	CloseButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CloseButton.BackgroundTransparency = 1.000
	CloseButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CloseButton.BorderSizePixel = 0
	CloseButton.Position = UDim2.new(1, 0, 0, 0)
	CloseButton.Size = UDim2.new(0.0799999982, 0, 1, 0)
	CloseButton.Font = Enum.Font.SourceSans
	CloseButton.Text = "X"
	CloseButton.TextColor3 = Theme.TextColor
	CloseButton.TextScaled = true
	CloseButton.TextSize = 14.000
	CloseButton.TextWrapped = true
	CloseButton.MouseButton1Click:connect(function()
		GUI:Destroy()
	end)
	
	
	Tabs.Name = "Tabs"
	Tabs.Parent = WindowFrame
	Tabs.Active = true
	Tabs.BackgroundColor3 = Theme.Color2
	Tabs.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Tabs.BorderSizePixel = 0
	Tabs.Position = UDim2.new(0, 0, 0.0759999976, 0)
	Tabs.Size = UDim2.new(1, 0, 0.0700000003, 0)
	Tabs.ZIndex = 3
	Tabs.CanvasSize = UDim2.new(0, 0, 0, 0)
	Tabs.ScrollBarThickness = 0
	

	
	
	local Window = {}
	Window.GUI = GUI
	Window._Window = Window
	Window.TopBar = TopBar
	Window.Tabs = Tabs
	UiLib.Window = WindowFrame
	
	return Window
end

function UiLib.NavButton(txt) 
	local Window = UiLib.Window
	local TabButton = Instance.new("TextButton")
	local stroke = Instance.new("UIStroke")
	
	
	TabButton.Name = "TabButton"
	TabButton.Parent = Window.Tabs
	TabButton.BackgroundColor3 = Theme.Color1
	TabButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabButton.BorderSizePixel = 0
	TabButton.Size = UDim2.new(0, 49, 0, 21)
	TabButton.Font = Enum.Font.SourceSans
	TabButton.Text = txt
	TabButton.TextColor3 = Theme.TextColor
	TabButton.TextSize = 14.000
	TabButton.TextWrapped = true
	
	stroke.Color = Theme.GlowColor
	stroke.Thickness = 0.8
	stroke.Transparency = 0.1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = TabButton
end

function UiLib.Tab(txt)
	local Tab = UiLib.Window
	local TabFrame = Instance.new("ScrollingFrame")
	local ListLayout = Instance.new("UIListLayout")
	local UiPadding = Instance.new("UIPadding")
	local stroke = Instance.new("UIStroke")
	
	ListLayout.FillDirection = Enum.FillDirection.Vertical
	ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	ListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	ListLayout.Padding = UDim.new(0, 10)
	ListLayout.Parent = TabFrame
	
	UiPadding.Parent = TabFrame
	UiPadding.PaddingTop = UDim.new(0, 6)
	
	stroke.Color = Theme.GlowColor
	stroke.Thickness = 0.9
	stroke.Transparency = 0.87
	stroke.Parent = TabFrame
	
	TabFrame.Parent = Tab
	TabFrame.Active = true
	TabFrame.BackgroundColor3 = Theme.Color2
	TabFrame.BackgroundTransparency = 1.000
	TabFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabFrame.BorderSizePixel = 0
	TabFrame.Size = UDim2.new(1, 0, 0.600000024, 0)
	TabFrame.Position = UDim2.new(0,0,0.15,0)
	TabFrame.ScrollBarThickness = 0
	TabFrame.Name = txt
	table.insert(_Tabs, TabFrame)
	return TabFrame
end

function UiLib.Section(txt, tab)
	local Section = Instance.new("Frame")
	local UIListLayout_3 = Instance.new("UIListLayout")
	
	UIListLayout_3.Parent = Section
	UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_3.Padding = UDim.new(0, 10)
	UIListLayout_3.FillDirection = Enum.FillDirection.Vertical
	UIListLayout_3.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout_3.HorizontalAlignment = Enum.HorizontalAlignment.Left
	
	
	Section.Name = "Section"
	Section.Parent = tab
	Section.BackgroundColor3 = Theme.Color1
	Section.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Section.BorderSizePixel = 0
	Section.Position = UDim2.new(0, 0, 0.0500000007, 90)
	Section.Size = UDim2.new(1, 0, 0.0299999993, 0)
	Section.AutomaticSize = Enum.AutomaticSize.Y
	return Section
end

function UiLib.Button(txt,sec, callback)
	local Button = Instance.new("Frame")
	local ButtonElement = Instance.new("TextButton")
	local stroke = Instance.new("UIStroke")
	
	stroke.Color = Theme.GlowColor
	stroke.Thickness = 0.8
	stroke.Transparency = 0.1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = ButtonElement
	
	Button.Name = "Button"
	Button.Parent = sec
	Button.BackgroundColor3 = Theme.Color1
	Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Button.BorderSizePixel = 0
	Button.Size = UDim2.new(0.200000003, 0, 0, 20)

	ButtonElement.Name = "ButtonElement"
	ButtonElement.Parent = Button
	ButtonElement.BackgroundColor3 = Theme.Color2
	ButtonElement.BackgroundTransparency = 1.000
	ButtonElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ButtonElement.BorderSizePixel = 0
	ButtonElement.Size = UDim2.new(1, 0, 1, 0)
	ButtonElement.Font = Enum.Font.SourceSans
	ButtonElement.TextColor3 = Theme.TextColor
	ButtonElement.TextSize = 14.000
	ButtonElement.TextWrapped = true
	ButtonElement.Text = txt
	
	ButtonElement.MouseButton1Click:Connect(function()
		if typeof(callback) == "function" then
			callback()
		end
	end)
end

function UiLib.Label(txt, sec)
	local Label = Instance.new("Frame")
	local LabelElement = Instance.new("TextLabel")
	
	Label.Name = "Label"
	Label.Parent = sec
	Label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Label.BackgroundTransparency = 1.000
	Label.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Label.BorderSizePixel = 0
	Label.Size = UDim2.new(0, 50, 0, 20)

	LabelElement.Name = "LabelElement"
	LabelElement.Parent = Label
	LabelElement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	LabelElement.BackgroundTransparency = 1.000
	LabelElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LabelElement.BorderSizePixel = 0
	LabelElement.Size = UDim2.new(1, 0, 1, 0)
	LabelElement.Font = Enum.Font.SourceSans
	LabelElement.TextColor3 = Theme.TextColor
	LabelElement.TextSize = 16.000
	LabelElement.Text = txt
	LabelElement.TextXAlignment = Enum.TextXAlignment.Left
end
