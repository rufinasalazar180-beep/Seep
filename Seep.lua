-- LocalScript (colócalo en StarterPlayer → StarterPlayerScripts
-- o dentro de un ScreenGui en StarterGui)

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Valores iniciales
local defaultSpeed = 16
local currentSpeed = defaultSpeed
local minSpeed = 8
local maxSpeed = 120      -- Puedes cambiarlo (mucho más alto = riesgo de exploit detectado)
local step = 4            -- Cuánto sube/baja cada clic

-- Crear la GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedControlGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 180, 0, 140)
frame.Position = UDim2.new(1, -200, 0.5, -70)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40
