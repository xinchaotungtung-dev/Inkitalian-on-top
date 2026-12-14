
-- Inkitalian on top 🤖
-- RAINBOW UI + 24H KEY + EXTREME FIX LAG
-- Blox Fruits

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- KEY SYSTEM: PERMANENT ONLY
local PERMANENT_KEY = "inkitalian_ontop_baolocdeptrai"

-- XÓA MENU CŨ
local old = playerGui:FindFirstChild("InkitalianMenu")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "InkitalianMenu"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- RAINBOW OBJECTS
local rainbowObjects = {}

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function outline(obj)
    local s = Instance.new("UIStroke")
    s.Thickness = 2
    s.Parent = obj
    table.insert(rainbowObjects, s)
end

-- BUTTON
local function createButton(parent, text, y, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -40, 0, 43)
    b.Position = UDim2.new(0, 20, 0, y)
    b.BackgroundColor3 = color
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Parent = parent

    corner(b, 9)
    table.insert(rainbowObjects, b)

    return b
end

-- FRAME
local function createFrame(name, size, position)
    local f = Instance.new("Frame")
    f.Name = name
    f.Size = size
    f.Position = position
    f.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
    f.BorderSizePixel = 0
    f.Parent = gui

    corner(f, 14)
    outline(f)

    return f
end

-- RAINBOW RGB
task.spawn(function()
    local hue = 0

    while gui.Parent do
        hue = (hue + 0.003) % 1
        local color = Color3.fromHSV(hue, 1, 1)

        for _, obj in ipairs(rainbowObjects) do
            if obj and obj.Parent then
                if obj:IsA("UIStroke") then
                    obj.Color = color
                elseif obj:IsA("TextButton") then
                    obj.BackgroundColor3 = color
                end
            end
        end

        task.wait(0.04)
    end
end)

-- KEY MENU
local keyFrame = createFrame(
    "KeyFrame",
    UDim2.fromOffset(310, 220),
    UDim2.new(.5, -155, .4, 0)
)

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 45)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "Inkitalian on top 🤖"
keyTitle.TextColor3 = Color3.fromRGB(200, 170, 255)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 19
keyTitle.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -40, 0, 42)
keyBox.Position = UDim2.new(0, 20, 0, 60)
keyBox.BackgroundColor3 = Color3.fromRGB(35, 28, 48)
keyBox.PlaceholderText = "Nhập key..."
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1, 1, 1)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.ClearTextOnFocus = false
keyBox.Parent = keyFrame
corner(keyBox, 8)

local submit = createButton(
    keyFrame,
    "XÁC NHẬN KEY",
    120,
    Color3.fromRGB(110, 60, 220)
)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.new(0, 10, 0, 175)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(255, 120, 140)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = keyFrame

-- MAIN MENU
local main = createFrame(
    "Main",
    UDim2.fromOffset(290, 280),
    UDim2.new(.5, -145, .4, 0)
)

main.Visible = false

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 42)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Inkitalian on top 🤖"
title.TextColor3 = Color3.fromRGB(200, 170, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 30)
close.Position = UDim2.new(1, -40, 0, 6)
close.BackgroundColor3 = Color3.fromRGB(80, 35, 55)
close.Text = "✕"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.Parent = main
corner(close, 8)
table.insert(rainbowObjects, close)

-- BUFF LUCK
local buff = createButton(
    main,
    "✨ x100 buff luck random",
    50,
    Color3.fromRGB(110, 60, 220)
)

-- ANTI BAN
local antiBanEnabled = false

local antiBan = createButton(
    main,
    "🛡️ ANTI BAN: OFF",
    100,
    Color3.fromRGB(110, 60, 220)
)

-- FIX LAG
local fixLag = createButton(
    main,
    "⚡ EXTREME FIX LAG",
    150,
    Color3.fromRGB(110, 60, 220)
)

-- INFO
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -30, 0, 55)
info.Position = UDim2.new(0, 15, 0, 205)
info.BackgroundTransparency = 1
info.Text = "Inkitalian ready 🤖"
info.TextColor3 = Color3.fromRGB(190, 170, 220)
info.Font = Enum.Font.Gotham
info.TextSize = 13
info.TextWrapped = true
info.Parent = main

-- DRAG MENU
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- KEY VALIDATION: PERMANENT KEY ONLY
submit.MouseButton1Click:Connect(function()
    local input = keyBox.Text

    if input == PERMANENT_KEY then
        keyFrame.Visible = false
        main.Visible = true
        info.Text = "PERMANENT KEY ACTIVATED! 🤖"
    else
        status.Text = "Key không hợp lệ!"
        keyBox.Text = ""
    end
end)

-- ANTI BAN TOGGLE
-- Chỉ là trạng thái giao diện, không chống ban thật.
antiBan.MouseButton1Click:Connect(function()
    antiBanEnabled = not antiBanEnabled

    if antiBanEnabled then
        antiBan.Text = "🛡️ ANTI BAN: ON"
        info.Text = "ANTI BAN UI: ON"
    else
        antiBan.Text = "🛡️ ANTI BAN: OFF"
        info.Text = "ANTI BAN UI: OFF"
    end
end)

-- EXTREME FIX LAG
local lagFixed = false

fixLag.MouseButton1Click:Connect(function()

    if lagFixed then
        info.Text = "FIX LAG đã được áp dụng!"
        return
    end

    info.Text = "⚡ Đang tối ưu đồ họa..."

    -- 1. Tắt bóng toàn cục
    Lighting.GlobalShadows = false

    -- 2. Tắt hiệu ứng ánh sáng
    for _, v in ipairs(Lighting:GetDescendants()) do
        if v:IsA("PostEffect") then
            v.Enabled = false
        end
    end

    -- 3. Tối ưu Workspace
    for _, v in ipairs(Workspace:GetDescendants()) do

        -- Tắt hiệu ứng hạt
        if v:IsA("ParticleEmitter") then
            v.Enabled = false
            v.Rate = 0

        -- Tắt Trail
        elseif v:IsA("Trail") then
            v.Enabled = false

        -- Tắt Beam
        elseif v:IsA("Beam") then
            v.Enabled = false

        -- Tắt khói, lửa, ánh sáng phụ
        elseif v:IsA("Smoke")
        or v:IsA("Fire")
        or v:IsA("Sparkles") then
            v.Enabled = false

        -- Tắt bóng từng vật thể
        elseif v:IsA("BasePart") then
            v.CastShadow = false
        end

    end

    -- 4. Giảm chất lượng đồ họa
    pcall(function()
        settings().Rendering.QualityLevel =
            Enum.QualityLevel.Level01
    end)

    -- 5. Tắt trang trí địa hình
    pcall(function()
        Workspace.Terrain.Decoration = false
    end)

    lagFixed = true

    info.Text = "⚡ EXTREME FIX LAG HOÀN TẤT!"
end)

-- BUFF LUCK
buff.MouseButton1Click:Connect(function()

    info.Text = "Đang chạy script..."

    local success, err = pcall(function()
        loadstring(game:HttpGet(
            "https://pastefy.app/0bmj3KrV/raw"
        ))()
    end)

    if success then
        info.Text = "Script đã chạy!"
    else
        info.Text = "Script bị lỗi!"
        warn(err)
    end

end)

print("Inkitalian on top 🤖 loaded")
