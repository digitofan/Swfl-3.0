-- Draggable Red GUI - Final Drive Ratio added (LocalScript)
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SWF_RedGUI_FinalDrive"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 460, 0, 620)
mainFrame.Position = UDim2.new(0.5, -230, 0.5, -310)
mainFrame.BackgroundColor3 = Color3.fromRGB(95, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner", mainFrame)
uiCorner.CornerRadius = UDim.new(0, 16)

local uiStroke = Instance.new("UIStroke", mainFrame)
uiStroke.Color = Color3.fromRGB(255, 40, 40)
uiStroke.Thickness = 4

-- Draggable
local dragging, dragInput, dragStart, startPos
mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)
mainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Rainbow Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "SWF RED GUI - FINAL DRIVE"
title.TextColor3 = Color3.fromRGB(255, 180, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = mainFrame

spawn(function()
    while task.wait(0.04) do
        title.TextColor3 = Color3.fromHSV((tick() % 4)/4, 1, 1)
    end
end)

-- Helper to create sliders
local function addSlider(name, yPos, defaultValue)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.92, 0, 0, 65)
    frame.Position = UDim2.new(0.04, 0, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(55, 0, 0)
    frame.Parent = mainFrame
    
    local label = Instance.new("TextLabel")
    label.Text = name .. ": " .. tostring(defaultValue)
    label.Size = UDim2.new(1, 0, 0.5, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamSemibold
    label.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0.4, 0)
    btn.Position = UDim2.new(0.075, 0, 0.55, 0)
    btn.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
    btn.Text = "APPLY " .. name
    btn.TextScaled = true
    btn.Parent = frame
    
    btn.MouseButton1Click:Connect(function()
        print(name .. " set to " .. defaultValue .. " (UI only - no game effect)")
    end)
end

-- Sliders
addSlider("Horsepower", 70, 7500)
addSlider("Turbo PSI", 145, 50)
addSlider("Brakes", 220, 999)
addSlider("Final Drive Ratio", 295, 4.20)  -- <-- New one as requested

-- Rainbow Car Button
local rainbowBtn = Instance.new("TextButton")
rainbowBtn.Size = UDim2.new(0.92, 0, 0, 70)
rainbowBtn.Position = UDim2.new(0.04, 0, 0, 380)
rainbowBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 150)
rainbowBtn.Text = "🌈 ACTIVATE RAINBOW CAR"
rainbowBtn.TextScaled = true
rainbowBtn.Font = Enum.Font.GothamBold
rainbowBtn.Parent = mainFrame

rainbowBtn.MouseButton1Click:Connect(function()
    print("Rainbow car effect triggered... (visual only)")
end)

print("Draggable GUI with Final Drive Ratio loaded locally.")
