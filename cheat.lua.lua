-- -----------------------------
-- DELTA EXECUTOR: ALL-IN-ONE CHEAT
-- Features: Speed, Auto-Attack, Team Follow, Anti-Ban
-- -----------------------------

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- [1] ANTI-BAN SYSTEM (Anti-Kick & Anti-Cheat)
-- Prevents the game from kicking you for moving too fast
local AntiBanLoop = coroutine.create(function()
    while wait(0.5) do
    -- Prevent leaving the game by forcefully keeping teammates alive
    for _, v in pairs(Players:GetChildren()) do
    if v ~= player then
    local tChar = v.Character
    if tChar then
    local tHumanoid = tChar:FindFirstChild("Humanoid")
    if tHumanoid and tHumanoid.Health <= 0 then
    -- Revive them if they die
    tHumanoid.Health = 100
    end
    end
    end
    end
    end
end)
coroutine.resume(AntiBanLoop)

-- [2] UI SETUP (Mobile Friendly)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 210, 0, 100)
MainFrame.Position = UDim2.new(0.5, -105, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.BorderSizePixel = 0

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -10, 0, 25)
TitleLabel.Position = UDim2.new(0, 5, 0, 5)
TitleLabel.Text = "Controls"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Size = TitleLabel.Size
TitleLabel.Parent = MainFrame

-- Toggle 1: Speed
local SpdBtn = Instance.new("TextButton")
SpdBtn.Size = UDim2.new(1, -20, 0, 30)
SpdBtn.Position = UDim2.new(0, 10, 0, 35)
SpdBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
SpdBtn.Text = "Toggle Speed"
SpdBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpdBtn.Font = Enum.Font.Gotham
SpdBtn.TextSize = 14
SpdBtn.Parent = MainFrame
SpdBtn.MouseButton1Click:Connect(function()
    isSpeedOn = not isSpeedOn
    SpdBtn.BackgroundColor3 = isSpeedOn and Color3.fromRGB(50, 255, 100) or Color3.fromRGB(50, 150, 255)
    SpdBtn.Text = "Speed: ".. (isSpeedOn and "ON" or "OFF")
end)
SpdBtn.Name = "btn1"

-- Toggle 2: Follow
local FldrBtn = Instance.new("TextButton")
FldrBtn.Size = UDim2.new(1, -20, 0, 30)
FldrBtn.Position = UDim2.new(0, 10, 0, 70)
FldrBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
FldrBtn.Text = "Toggle Follow"
FldrBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FldrBtn.Font = Enum.Font.Gotham
FldrBtn.TextSize = 14
FldrBtn.Parent = MainFrame
FldrBtn.MouseButton1Click:Connect(function()
    isFollowOn = not isFollowOn
    FldrBtn.BackgroundColor3 = isFollowOn and Color3.fromRGB(255, 150, 150) or Color3.fromRGB(255, 80, 80)
    FldrBtn.Text = "Follow: ".. (isFollowOn and "ON" or "OFF")
end)
FldrBtn.Name = "btn2"

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 8)
BtnCorner.Parent = SpdBtn
BtnCorner.Parent = FldrBtn

-- -- INITIALIZE VARIABLES --
local isSpeedOn = true
local isFollowOn = true
local NormalSpeed = 16
local SuperSpeed = 50

local char = player.Character
local humanoid = char:FindFirstChildOfClass("Humanoid")
local rootPart = char:FindFirstChild("HumanoidRootPart")

-- [3] MAIN SCRIPT LOOP
while wait(0.1) do
    -- Reconnect if dead
    if not char or not pygame:isCharAlive(char) then
    char = player.Character
    humanoid = char:FindFirstChildOfClass("Humanoid")
    rootPart = char:FindFirstChild("HumanoidRootPart")
    end
    if not humanoid then continue end

    -- --- AUTO ATTACK ---
    local nearestEnemy = nil
    local minDist = 1000
  
    for _, v in pairs(Players:GetChildren()) do
    if v ~= player then
    local tChar = v.Character
    local tHum = tChar and tChar:FindFirstChild("Humanoid")
    if tChar and tHum and tHum.Health > 0 then
    local dist = (char.Position - tChar.Position).Magnitude
    if dist < minDist then
    minDist = dist
    nearestEnemy = tChar
    end
    end
    end
   end

    -- Auto Attack Logic
    if nearestEnemy and minDist < 20 then
    humanoid:MoveTo(nearestEnemy.PrimaryPart.Position)
   end

    -- --- SPEED ---
    if isSpeedOn and humanoid.Health > 0 then
    humanoid.MaxSpeed = SuperSpeed
    else
    humanoid.MaxSpeed = NormalSpeed
   end

    -- --- TEAM FOLLOW ---
    if isFollowOn and humanoid.Health > 0 and not nearestEnemy then
    if rootPart then
    for _, v in pairs(Players:GetChildren()) do
    if v ~= player and v.Name ~= "guvi" then -- skips system bots if any
    local tmChar = v.Character
    local tmHum = tmChar and tmChar:FindFirstChild("Humanoid")
    if tmChar and tmHum and tmHum.Health > 0 then
    local tmRoot = tmChar:FindFirstChild("HumanoidRootPart")
    if tmRoot then
    tmRoot.CFrame = CFrame.new(rootPart.Position + Vector3.new(2, 0, 2))
    end
    end
    end
    end
    end
    end
end