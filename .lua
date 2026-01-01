-- LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- UI setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MoreiraUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 220)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = MainFrame

-- Loading label
local LoadingLabel = Instance.new("TextLabel")
LoadingLabel.Size = UDim2.new(1, -20, 1, -20)
LoadingLabel.Position = UDim2.new(0, 10, 0, 10)
LoadingLabel.BackgroundTransparency = 1
LoadingLabel.Text = "Loading..."
LoadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadingLabel.Font = Enum.Font.GothamBold
LoadingLabel.TextSize = 22
LoadingLabel.Parent = MainFrame

-- Wait 5 seconds (loading time)
task.wait(5)

-- Clear loading UI
LoadingLabel:Destroy()

-- Message text
local MessageLabel = Instance.new("TextLabel")
MessageLabel.Size = UDim2.new(1, -20, 0, 90)
MessageLabel.Position = UDim2.new(0, 10, 0, 20)
MessageLabel.BackgroundTransparency = 1
MessageLabel.TextWrapped = true
MessageLabel.Text = "The Moreira bot needs to be added in your friend list."
MessageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
MessageLabel.Font = Enum.Font.Gotham
MessageLabel.TextSize = 18
MessageLabel.Parent = MainFrame

-- Button
local AddButton = Instance.new("TextButton")
AddButton.Size = UDim2.new(0, 260, 0, 45)
AddButton.Position = UDim2.new(0.5, -130, 1, -70)
AddButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
AddButton.Text = "Add Moreira Bot"
AddButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AddButton.Font = Enum.Font.GothamBold
AddButton.TextSize = 18
AddButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = AddButton

-- Clipboard functionality
local link = "https://roblox.com.ge/users/3393662322/profile"

AddButton.MouseButton1Click:Connect(function()
	pcall(function()
		if setclipboard then
			setclipboard(link)
			AddButton.Text = "Link Copied! Paste into browser."
		else
			AddButton.Text = "Clipboard Not Supported"
		end
	end)
end)
