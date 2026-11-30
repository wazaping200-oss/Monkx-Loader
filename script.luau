local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CONFIGURATION
local CORRECT_KEY = "ADMIN-KEY-256272333-36262322"
local SCRIPT_URL = "https://raw.githubusercontent.com/wazaping200-oss/monkx-rivals-ud/main/script.luau"

-- Function executed when the key is successfully verified
local function onKeyAccepted()
	print("Valid key. Loading script...")
	local ok, err = pcall(function()
		loadstring(game:HttpGet(SCRIPT_URL))()
	end)
	if not ok then
		warn("Error loading script:", err)
	end
end

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeyLoaderGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 340, 0, 195)
mainFrame.Position = UDim2.new(0.5, -170, 0.5, -97.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 27, 34)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(60, 65, 80)
stroke.Thickness = 1.5
stroke.Parent = mainFrame

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -30, 0, 34)
titleLabel.Position = UDim2.new(0, 15, 0, 12)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "KEY SYSTEM"
titleLabel.TextColor3 = Color3.fromRGB(240, 244, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 18
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

-- Key TextBox (masked with '*')
local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(1, -30, 0, 40)
keyInput.Position = UDim2.new(0, 15, 0, 54)
keyInput.BackgroundColor3 = Color3.fromRGB(38, 41, 52)
keyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
keyInput.PlaceholderText = "Enter your key..."
keyInput.PlaceholderColor3 = Color3.fromRGB(140, 145, 160)
keyInput.Text = ""
keyInput.ClearTextOnFocus = false
keyInput.Font = Enum.Font.Gotham
keyInput.TextSize = 14
keyInput.Parent = mainFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 7)
inputCorner.Parent = keyInput

-- Status / Message
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -30, 0, 20)
statusLabel.Position = UDim2.new(0, 15, 0, 98)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Enter the key and click VERIFY."
statusLabel.TextColor3 = Color3.fromRGB(170, 178, 196)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = mainFrame

-- VERIFY Button
local verifyButton = Instance.new("TextButton")
verifyButton.Size = UDim2.new(1, -30, 0, 40)
verifyButton.Position = UDim2.new(0, 15, 0, 132)
verifyButton.BackgroundColor3 = Color3.fromRGB(46, 160, 67)
verifyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
verifyButton.Text = "VERIFY"
verifyButton.Font = Enum.Font.GothamBold
verifyButton.TextSize = 14
verifyButton.Parent = mainFrame

local verifyCorner = Instance.new("UICorner")
verifyCorner.CornerRadius = UDim.new(0, 7)
verifyCorner.Parent = verifyButton

-- Mask input with '*' while keeping real characters in `actualKey`
local actualKey = ""
local isUpdatingMask = false

keyInput:GetPropertyChangedSignal("Text"):Connect(function()
	if isUpdatingMask then
		return
	end

	local currentDisplay = keyInput.Text
	local currentLen = #currentDisplay
	local prevLen = #actualKey

	if currentLen > prevLen then
		-- Characters were added; extract only the newly typed slice
		local addedPart = string.sub(currentDisplay, prevLen + 1)
		actualKey = actualKey .. addedPart
	elseif currentLen < prevLen then
		-- Characters were deleted
		actualKey = string.sub(actualKey, 1, currentLen)
	else
		-- Length stayed the same; rebuild if text was replaced/pasted over
		if currentDisplay ~= string.rep("*", currentLen) then
			actualKey = currentDisplay
		end
	end

	local masked = string.rep("*", #actualKey)
	if keyInput.Text ~= masked then
		isUpdatingMask = true
		keyInput.Text = masked
		keyInput.CursorPosition = #masked + 1
		isUpdatingMask = false
	end
end)

-- VERIFY Action
verifyButton.MouseButton1Click:Connect(function()
	local enteredKey = string.match(actualKey, "^%s*(.-)%s*$")

	if enteredKey == CORRECT_KEY then
		statusLabel.TextColor3 = Color3.fromRGB(80, 220, 120)
		statusLabel.Text = "Valid key! Loading..."

		task.wait(0.5)
		local tween = TweenService:Create(mainFrame, TweenInfo.new(0.3), {
			Position = UDim2.new(0.5, -170, 0.6, -97.5)
		})
		tween:Play()
		tween.Completed:Wait()

		screenGui:Destroy()
		onKeyAccepted()
	else
		statusLabel.TextColor3 = Color3.fromRGB(240, 90, 90)
		statusLabel.Text = "Invalid key. Please try again."
	end
end)
