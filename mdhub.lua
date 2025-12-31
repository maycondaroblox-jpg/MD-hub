--// MD HUB
--// 🤝 Inspirado para Romelx7

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

-- Loading
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "MDHub"

local loading = Instance.new("Frame", gui)
loading.Size = UDim2.fromScale(1,1)
loading.BackgroundColor3 = Color3.fromRGB(15,15,15)

local loadingText = Instance.new("TextLabel", loading)
loadingText.Size = UDim2.fromScale(1,1)
loadingText.BackgroundTransparency = 1
loadingText.Text = "🤝 Inspirado para Romelx7"
loadingText.TextColor3 = Color3.fromRGB(255,255,255)
loadingText.TextScaled = true
loadingText.Font = Enum.Font.GothamBold

task.wait(2)
loading:Destroy()

-- Hub
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromScale(0.35,0.45)
main.Position = UDim2.fromScale(0.325,0.275)
main.BackgroundColor3 = Color3.fromRGB(30,30,30)
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.fromScale(1,0.15)
title.BackgroundTransparency = 1
title.Text = "MD hub"
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255,255,255)

local function createButton(text, posY)
	local btn = Instance.new("TextButton", main)
	btn.Size = UDim2.fromScale(0.8,0.15)
	btn.Position = UDim2.fromScale(0.1,posY)
	btn.Text = text
	btn.Font = Enum.Font.Gotham
	btn.TextScaled = true
	btn.BackgroundColor3 = Color3.fromRGB(200,0,0)
	btn.TextColor3 = Color3.fromRGB(255,255,255)
	return btn
end

-- Speed
local speedOn = false
local speedBtn = createButton("Speed (OFF)", 0.2)

speedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	humanoid.WalkSpeed = speedOn and 50 or 16
	speedBtn.Text = speedOn and "Speed (ON)" or "Speed (OFF)"
end)

-- Infinite Jump
local infJump = false
local jumpBtn = createButton("Infinite Jump (OFF)", 0.4)

jumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	jumpBtn.Text = infJump and "Infinite Jump (ON)" or "Infinite Jump (OFF)"
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

-- Plataforma
local platformOn = false
local platform
local platBtn = createButton("Plataforma (OFF)", 0.6)

platBtn.MouseButton1Click:Connect(function()
	platformOn = not platformOn
	platBtn.Text = platformOn and "Plataforma (ON)" or "Plataforma (OFF)"

	if platformOn then
		platform = Instance.new("Part", workspace)
		platform.Size = Vector3.new(20,1,20)
		platform.Anchored = true
		platform.CanCollide = true
		platform.Material = Enum.Material.Neon
		platform.Color = Color3.fromRGB(255,0,0)

		RunService.RenderStepped:Connect(function()
			if platformOn and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				platform.CFrame =
					player.Character.HumanoidRootPart.CFrame * CFrame.new(0,-4,0)
			end
		end)
	else
		if platform then platform:Destroy() end
	end
end)
