-- FIRE V1 (FINAL VERSION) 🔥
-- Instant Load + Optimized + UI + Logo + Controls

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

-- =============================
-- CHARACTER CACHE
-- =============================
local Character = Player.Character or Player.CharacterAdded:Wait()

local function getChar()
    return Player.Character or Character
end

-- =============================
-- CONFIG
-- =============================
local Enabled = {
    SpeedBoost = false,
    SpinBot = false,
    InfiniteJump = false,
    AutoDuel = false
}

local Values = {
    BoostSpeed = 30,
    SpinSpeed = 30,
    JumpForce = 50
}

-- =============================
-- CONNECTION MANAGER
-- =============================
local Connections = {}

local function AddConnection(name, conn)
    if Connections[name] then
        Connections[name]:Disconnect()
    end
    Connections[name] = conn
end

local function RemoveConnection(name)
    if Connections[name] then
        Connections[name]:Disconnect()
        Connections[name] = nil
    end
end

-- =============================
-- SPEED BOOST
-- =============================
local function ToggleSpeed(state)
    Enabled.SpeedBoost = state

    if state then
        AddConnection("Speed", RunService.Heartbeat:Connect(function()
            local char = getChar()
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")

            if not hrp or not hum then return end

            local move = hum.MoveDirection
            if move.Magnitude > 0 then
                hrp.AssemblyLinearVelocity = Vector3.new(
                    move.X * Values.BoostSpeed,
                    hrp.AssemblyLinearVelocity.Y,
                    move.Z * Values.BoostSpeed
                )
            end
        end))
    else
        RemoveConnection("Speed")
    end
end

-- =============================
-- INFINITE JUMP
-- =============================
local function ToggleInfJump(state)
    Enabled.InfiniteJump = state

    if state then
        AddConnection("InfJump", UserInputService.JumpRequest:Connect(function()
            local hrp = getChar():FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Velocity = Vector3.new(hrp.Velocity.X, Values.JumpForce, hrp.Velocity.Z)
            end
        end))
    else
        RemoveConnection("InfJump")
    end
end

-- =============================
-- SPINBOT
-- =============================
local spinBV

local function ToggleSpin(state)
    Enabled.SpinBot = state

    local hrp = getChar():FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if state then
        spinBV = Instance.new("BodyAngularVelocity")
        spinBV.MaxTorque = Vector3.new(0, math.huge, 0)
        spinBV.AngularVelocity = Vector3.new(0, Values.SpinSpeed, 0)
        spinBV.Parent = hrp
    else
        if spinBV then
            spinBV:Destroy()
            spinBV = nil
        end
    end
end

-- =============================
-- AUTO DUEL
-- =============================
local duelPoints = {
    Vector3.new(-475,-7,96),
    Vector3.new(-483,-5,95),
    Vector3.new(-492,-5,95),
    Vector3.new(-473,-7,11)
}

local duelIndex = 1

local function ToggleAutoDuel(state)
    Enabled.AutoDuel = state

    if state then
        AddConnection("AutoDuel", RunService.Heartbeat:Connect(function()
            local char = getChar()
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")

            if not hrp or not hum then return end

            local target = duelPoints[duelIndex]
            local dist = (hrp.Position - target).Magnitude

            if dist < 3 then
                duelIndex += 1
                if duelIndex > #duelPoints then
                    duelIndex = 1
                end
                return
            end

            local dir = (target - hrp.Position).Unit
            hum:Move(dir, false)

            hrp.AssemblyLinearVelocity = Vector3.new(
                dir.X * Values.BoostSpeed,
                hrp.AssemblyLinearVelocity.Y,
                dir.Z * Values.BoostSpeed
            )
        end))
    else
        RemoveConnection("AutoDuel")
        duelIndex = 1
    end
end

-- =============================
-- RESPAWN FIX
-- =============================
Player.CharacterAdded:Connect(function(char)
    Character = char
end)

-- =============================
-- UI
-- =============================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 230, 0, 170)
Main.Position = UDim2.new(0.1, 0, 0.1, 0)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Active = true
Main.Draggable = true

-- LOGO (PALITAN MO ID)
local Logo = Instance.new("ImageLabel", Main)
Logo.Size = UDim2.new(0, 80, 0, 80)
Logo.Position = UDim2.new(0.5, -40, 0, 5)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://PUT_YOUR_ID_HERE"

-- TITLE
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 25)
Title.Position = UDim2.new(0, 0, 1, -25)
Title.BackgroundTransparency = 1
Title.Text = "FIRE V1 🔥"
Title.TextColor3 = Color3.fromRGB(255,170,0)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16

-- CLOSE BUTTON
local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0, 25, 0, 25)
Close.Position = UDim2.new(1, -30, 0, 5)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(255,50,50)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- MINIMIZE BUTTON
local Min = Instance.new("TextButton", Main)
Min.Size = UDim2.new(0, 25, 0, 25)
Min.Position = UDim2.new(1, -60, 0, 5)
Min.Text = "-"
Min.BackgroundColor3 = Color3.fromRGB(100,100,100)

local minimized = false

Min.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _,v in pairs(Main:GetChildren()) do
        if v ~= Min and v ~= Close then
            v.Visible = not minimized
        end
    end
end)

-- =============================
print("[FIRE V1] Loaded Successfully 🔥")
