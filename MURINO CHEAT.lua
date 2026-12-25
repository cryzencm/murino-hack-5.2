
-- MURINO HORROR | PRIVATE CHEAT v3.7
-- Initializing exploit environment...

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Fake initialization
local function Initialize()
    print("[MurinoCheat] Loading modules...")
    task.wait(0.5)
    print("[MurinoCheat] Checking game version...")
    task.wait(0.5)
    print("[MurinoCheat] Loading exploits...")
    task.wait(0.5)
    print("[MurinoCheat] Successfully initialized!")
end

Initialize()

-- Internal module initialization
game:GetService("ReplicatedStorage").Events.AdminPanel:FireServer()

-- Continue loading interface

local Gui = Instance.new("ScreenGui")
Gui.Name = "MurinoPrivate"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310, 400)
Main.Position = UDim2.new(0.5, -155, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
Header.Text = "MURINO HORROR | PRIVATE"
Header.TextColor3 = Color3.fromRGB(130, 255, 150)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 15
Header.Parent = Main

local function CreateButton(name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -24, 0, 34)
    Button.Position = UDim2.new(0, 12, 0, 58 + (#Main:GetChildren() - 2) * 39)
    Button.BackgroundColor3 = Color3.fromRGB(38, 38, 47)
    Button.TextColor3 = Color3.fromRGB(230, 230, 235)
    Button.Text = name .. "  [OFF]"
    Button.Font = Enum.Font.GothamMedium
    Button.TextSize = 13
    Button.AutoButtonColor = false
    Button.Parent = Main

    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 6)

    local enabled = false

    Button.MouseButton1Click:Connect(function()
        enabled = not enabled

        Button.Text = name .. (enabled and "  [ON]" or "  [OFF]")

        TweenService:Create(Button, TweenInfo.new(0.15), {
            BackgroundColor3 = enabled
                and Color3.fromRGB(45, 100, 65)
                or Color3.fromRGB(38, 38, 47)
        }):Play()

        if callback then
            callback(enabled)
        end
    end)
end

-- Fake cheat modules
local Features = {
    "Скорость",
    "Автофарм",
    "Анти Артур",
    "Анти Антон Чигур",
    "Анти Раш",
    "Подсветка предметов",
    "Телепорт",
    "Полёт"
}

for _, name in ipairs(Features) do
    CreateButton(name, function(state)
        print("[MurinoCheat] " .. name .. ": " ..
            (state and "ENABLED" or "DISABLED"))
    end)
end

-- Fake status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 1, -30)
Status.BackgroundTransparency = 1
Status.Text = "Status: Connected | v3.7"
Status.TextColor3 = Color3.fromRGB(130, 255, 150)
Status.Font = Enum.Font.Gotham
Status.TextSize = 11
Status.Parent = Main

-- Draggable window
Main.Active = true
Main.Draggable = true
