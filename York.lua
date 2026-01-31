-- Script Lua ORIGINAL por Grok para Blox Fruits Auto Farm + Fruit ESP (2026)
-- Toggle: F = Auto Farm Level | G = Fruit ESP
-- ¡Copia todo y pega en executor!

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootpart = character:WaitForChild("HumanoidRootPart")

-- Configs
getgenv().AutoFarmLevel = false
getgenv().FruitESP = false

-- Lista de frutas (actualizada 2026)
local fruitsList = {
    "Bomb Fruit", "Spike Fruit", "Chop Fruit", "Spring Fruit", "Kilo Fruit", "Smoke Fruit", "Light Fruit",
    "Flame Fruit", "Ice Fruit", "Sand Fruit", "Dark Fruit", "Rubber Fruit", "Barrier Fruit", "Magma Fruit",
    "Leaf Fruit", "Earth Fruit", "Venom Fruit", "Control Fruit", "Spin Fruit", "Falcon Fruit", "Sound Fruit",
    "Flash Fruit", "Blizzard Fruit", "Mammoth Fruit", "Portal Fruit", "Rumble Fruit", "Observation Fruit",
    "Dragon Fruit", "Leopard Fruit", "Dough Fruit", "Gravity Fruit", "Revive Fruit", "Blaze Fruit"
}

local espConnections = {}
local espBillboards = {}

-- Función Auto Farm Level
local function startAutoFarm()
    spawn(function()
        while getgenv().AutoFarmLevel do
