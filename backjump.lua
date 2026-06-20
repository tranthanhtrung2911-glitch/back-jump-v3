local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

-- ===== GUI =====
local gui = Instance.new("ScreenGui")
gui.Name = "BackJumpUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 200)
frame.Position = UDim2.new(0.5, -160, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BackgroundTransparency = 0.2
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0,0,0)
stroke.Thickness = 3
stroke.Parent = frame

-- ===== TITLE =====
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "SCRIPT BACK JUMP BY DTEX"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

Instance.new("UIStroke", title).Thickness = 2

-- ===== STATUS =====
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-20,0,30)
status.Position = UDim2.new(0,10,0,45)
status.BackgroundTransparency = 1
status.Text = "STATUS : OFF"
status.TextColor3 = Color3.new(1,1,1)
status.Font = Enum.Font.GothamBold
status.TextScaled = true
status.Parent = frame

Instance.new("UIStroke", status).Thickness = 2

-- ===== BUTTON BACKJUMP =====
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.75,0,0,45)
btn.Position = UDim2.new(0.125,0,0,110)
btn.Text = "BACKJUMP"
btn.BackgroundColor3 = Color3.fromRGB(0,120,255)
btn.TextColor3 = Color3.new(1,1,1)
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.Parent = frame

Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke", btn).Thickness = 2

-- ===== CLOSE BUTTON =====
local close = Instance.new("TextButton")
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,60,60)
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextScaled = true
close.Parent = frame

Instance.new("UICorner", close).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke", close).Thickness = 2

-- ===== DRAG GUI =====
local dragging = false
local dragStart, startPos

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

-- ===== BACK JUMP LOGIC =====
local enabled = false

btn.MouseButton1Click:Connect(function()
	enabled = not enabled

	if enabled then
		status.Text = "STATUS : ON"
		btn.BackgroundColor3 = Color3.fromRGB(0,200,0)
	else
		status.Text = "STATUS : OFF"
		btn.BackgroundColor3 = Color3.fromRGB(0,120,255)
	end
end)

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

UIS.JumpRequest:Connect(function()
	if not enabled then return end

	local character = player.Character
	if not character then return end

	local hrp = character:FindFirstChild("HumanoidRootPart")
	local hum = character:FindFirstChildOfClass("Humanoid")

	if not hrp or not hum then return end

	-- FF-style back jump feel (legit gameplay force)
	task.wait(0.03)

	hrp.AssemblyLinearVelocity =
		(-hrp.CFrame.LookVector * 75) +
		Vector3.new(0, 45, 0)
end)
