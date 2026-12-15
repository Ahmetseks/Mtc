--!strict
-- Client UI & Camera Helper (StarterPlayerScripts)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local Config = {
	CameraFovActive = 75,
	CameraFovDefault = 70,
	TweenDuration = 0.25,
}

local State = {
	EnhancedView = false,
}

local function setEnhancedView(enabled: boolean)
	State.EnhancedView = enabled
	local targetFov = if enabled then Config.CameraFovActive else Config.CameraFovDefault

	local tweenInfo = TweenInfo.new(
		Config.TweenDuration,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out
	)

	local tween = TweenService:Create(camera, tweenInfo, { FieldOfView = targetFov })
	tween:Play()
end

-- Example usage tied to a ScreenGui TextButton
local function bindToggleButton(button: TextButton)
	local function refreshVisuals()
		button.Text = if State.EnhancedView then "View Mode: ON" else "View Mode: OFF"
		button.BackgroundColor3 = if State.EnhancedView
			then Color3.fromRGB(46, 160, 67)
			else Color3.fromRGB(55, 65, 81)
	end

	refreshVisuals()

	button.Activated:Connect(function()
		setEnhancedView(not State.EnhancedView)
		refreshVisuals()
	end)
end

-- Clean up active camera references if the character respawns
player.CharacterAdded:Connect(function()
	camera = workspace.CurrentCamera
	setEnhancedView(State.EnhancedView)
end)

RunService.RenderStepped:Connect(function(_dt: number)
	-- Place per-frame client camera or HUD updates here
end)
