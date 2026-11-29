--// Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

--// State & Configuration
local State = {
    ESP = false,
    Tracers = false,
    FastRun = false,
    WalkSpeed = 50,
    PowerJump = false,
    JumpPower = 120,
    KnockbackResist = false,
    Fly = false,
    FlySpeed = 60,
    NoFall = false,
    MenuOpen = true
}

local Defaults = {
    WalkSpeed = 16,
    JumpPower = 50
}

--// Safe GUI Parent
local GuiParent = (gethui and gethui()) or CoreGui

--// Clean UI Construction
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BenchSuite_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GuiParent

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 390)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -195)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(45, 45, 55)
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

--// Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -20, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "BENCH SUITE // v1.0"
TitleLabel.TextColor3 = Color3.fromRGB(235, 235, 245)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local ToggleHint = Instance.new("TextLabel")
ToggleHint.Size = UDim2.new(0, 100, 1, 0)
ToggleHint.Position = UDim2.new(1, -112, 0, 0)
ToggleHint.BackgroundTransparency = 1
ToggleHint.Text = "[RightShift]"
ToggleHint.TextColor3 = Color3.fromRGB(120, 120, 135)
ToggleHint.Font = Enum.Font.Gotham
ToggleHint.TextSize = 11
ToggleHint.TextXAlignment = Enum.TextXAlignment.Right
ToggleHint.Parent = Header

--// Container
local Container = Instance.new("ScrollingFrame")
Container.Size = UDim2.new(1, -20, 1, -56)
Container.Position = UDim2.new(0, 10, 0, 48)
Container.BackgroundTransparency = 1
Container.BorderSizePixel = 0
Container.ScrollBarThickness = 2
Container.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 95)
Container.CanvasSize = UDim2.new(0, 0, 0, 340)
Container.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = Container

--// Smooth Toggle Builder
local function CreateToggle(name, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 38)
    Btn.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Btn.BorderSizePixel = 0
    Btn.AutoButtonColor = false
    Btn.Text = ""
    Btn.Parent = Container

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Btn

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(210, 210, 220)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Btn

    local Pill = Instance.new("Frame")
    Pill.Size = UDim2.new(0, 36, 0, 18)
    Pill.Position = UDim2.new(1, -48, 0.5, -9)
    Pill.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    Pill.BorderSizePixel = 0
    Pill.Parent = Btn

    local PillCorner = Instance.new("UICorner")
    PillCorner.CornerRadius = UDim.new(1, 0)
    PillCorner.Parent = Pill

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 14, 0, 14)
    Knob.Position = UDim2.new(0, 2, 0.5, -7)
    Knob.BackgroundColor3 = Color3.fromRGB(200, 200, 210)
    Knob.BorderSizePixel = 0
    Knob.Parent = Pill

    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = Knob

    local enabled = false
    Btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        local targetPillColor = enabled and Color3.fromRGB(88, 101, 242) or Color3.fromRGB(45, 45, 55)
        local targetKnobPos = enabled and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        local targetKnobColor = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 210)

        TweenService:Create(Pill, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = targetPillColor}):Play()
        TweenService:Create(Knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetKnobPos, BackgroundColor3 = targetKnobColor}):Play()

        callback(enabled)
    end)
end

--// ESP & Tracer System
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "BenchESP"
ESPFolder.Parent = GuiParent

local TracerLines = {}

local function RemovePlayerVisuals(player)
    local existing = ESPFolder:FindFirstChild(player.Name)
    if existing then existing:Destroy() end
    if TracerLines[player] then
        TracerLines[player]:Remove()
        TracerLines[player] = nil
    end
end

local function UpdateESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local char = player.Character
            local hrp = char.HumanoidRootPart
            local hum = char:FindFirstChildOfClass("Humanoid")

            -- Highlight & Billboard ESP
            local holder = ESPFolder:FindFirstChild(player.Name)
            if State.ESP and hum and hum.Health > 0 then
                if not holder then
                    holder = Instance.new("Folder")
                    holder.Name = player.Name
                    holder.Parent = ESPFolder

                    local hl = Instance.new("Highlight")
                    hl.Name = "HL"
                    hl.FillColor = Color3.fromRGB(88, 101, 242)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.FillTransparency = 0.5
                    hl.OutlineTransparency = 0
                    hl.Adornee = char
                    hl.Parent = holder

                    local bb = Instance.new("BillboardGui")
                    bb.Name = "Tag"
                    bb.Size = UDim2.new(0, 120, 0, 30)
                    bb.StudsOffset = Vector3.new(0, 3.2, 0)
                    bb.AlwaysOnTop = true
                    bb.Adornee = hrp
                    bb.Parent = holder

                    local txt = Instance.new("TextLabel")
                    txt.Name = "Info"
                    txt.Size = UDim2.new(1, 0, 1, 0)
                    txt.BackgroundTransparency = 1
                    txt.TextColor3 = Color3.fromRGB(255, 255, 255)
                    txt.TextStrokeTransparency = 0.4
                    txt.Font = Enum.Font.GothamBold
                    txt.TextSize = 12
                    txt.Parent = bb
                else
                    holder.HL.Adornee = char
                    holder.Tag.Adornee = hrp
                    local dist = math.floor((hrp.Position - Camera.CFrame.Position).Magnitude)
                    holder.Tag.Info.Text = string.format("%s [%d HP | %dm]", player.Name, math.floor(hum.Health), dist)
                end
            else
                if holder then holder:Destroy() end
            end

            -- Drawing API Tracers
            if Drawing then
                if State.Tracers and hum and hum.Health > 0 then
                    if not TracerLines[player] then
                        local line = Drawing.new("Line")
                        line.Thickness = 1.5
                        line.Color = Color3.fromRGB(88, 101, 242)
                        line.Transparency = 0.85
                        TracerLines[player] = line
                    end
                    local screenPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        TracerLines[player].From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                        TracerLines[player].To = Vector2.new(screenPos.X, screenPos.Y)
                        TracerLines[player].Visible = true
                    else
                        TracerLines[player].Visible = false
                    end
                elseif TracerLines[player] then
                    TracerLines[player].Visible = false
                end
            end
        else
            RemovePlayerVisuals(player)
        end
    end
end

Players.PlayerRemoving:Connect(RemovePlayerVisuals)

--// Fly System
local FlyBV, FlyBG

local function ToggleFly(enabled)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if enabled then
        hum.PlatformStand = true
        FlyBV = Instance.new("BodyVelocity")
        FlyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        FlyBV.Velocity = Vector3.zero
        FlyBV.Parent = hrp

        FlyBG = Instance.new("BodyGyro")
        FlyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        FlyBG.P = 9e4
        FlyBG.CFrame = hrp.CFrame
        FlyBG.Parent = hrp
    else
        hum.PlatformStand = false
        if FlyBV then FlyBV:Destroy() FlyBV = nil end
        if FlyBG then FlyBG:Destroy() FlyBG = nil end
    end
end

--// Main Physics & Render Loop
RunService.RenderStepped:Connect(function()
    UpdateESP()

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    -- Fast Run
    if State.FastRun then
        hum.WalkSpeed = State.WalkSpeed
    end

    -- Power Jump
    if State.PowerJump then
        hum.UseJumpPower = true
        hum.JumpPower = State.JumpPower
    end

    -- Fly Step
    if State.Fly and FlyBV and FlyBG then
        local moveDir = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end

        FlyBV.Velocity = (moveDir.Magnitude > 0 and moveDir.Unit or Vector3.zero) * State.FlySpeed
        FlyBG.CFrame = Camera.CFrame
    end
end)

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    -- Anti-Knockback (Dampen external horizontal impulses when idle/grounded)
    if State.KnockbackResist then
        for _, child in ipairs(hrp:GetChildren()) do
            if child:IsA("BodyVelocity") and child ~= FlyBV then
                child:Destroy()
            elseif child:IsA("LinearVelocity") or child:IsA("VectorForce") then
                child:Destroy()
            end
        end
        if hum.MoveDirection.Magnitude == 0 and not State.Fly then
            hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
        end
    end

    -- No Fall Damage (Clamp downward terminal velocity & intercept Freefall state)
    if State.NoFall then
        if hrp.AssemblyLinearVelocity.Y < -55 and not State.Fly then
            hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, -20, hrp.AssemblyLinearVelocity.Z)
        end
        if hum:GetState() == Enum.HumanoidStateType.Freefall and hrp.AssemblyLinearVelocity.Y < -45 then
            hum:ChangeState(Enum.HumanoidStateType.Landed)
        end
    end
end)

--// Wire UI Controls
CreateToggle("ESP (Highlight + Info)", function(val)
    State.ESP = val
end)

CreateToggle("ESP Tracers", function(val)
    State.Tracers = val
end)

CreateToggle("Fast Run (50 Speed)", function(val)
    State.FastRun = val
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not val and hum then hum.WalkSpeed = Defaults.WalkSpeed end
end)

CreateToggle("Power Jump (120 Power)", function(val)
    State.PowerJump = val
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not val and hum then hum.JumpPower = Defaults.JumpPower end
end)

CreateToggle("Anti-Knockback", function(val)
    State.KnockbackResist = val
end)

CreateToggle("Fly (WASD + Space/Ctrl)", function(val)
    State.Fly = val
    ToggleFly(val)
end)

CreateToggle("No Fall Damage", function(val)
    State.NoFall = val
end)

--// Keybind to Toggle Menu Visibility
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
        State.MenuOpen = not State.MenuOpen
        MainFrame.Visible = State.MenuOpen
    end
end)
