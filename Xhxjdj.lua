--// Noclip GUI by ChatGPT
--// Noclip คงอยู่แม้ตายจนกว่าจะกดปิด + GUI เลื่อนได้

local player = game.Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NoclipGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- ปุ่ม Toggle
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 100, 0, 40)
ToggleButton.Position = UDim2.new(0.05, 0, 0.1, 0)
ToggleButton.Text = "ควย: ปิดอยู่"
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 18
ToggleButton.Parent = ScreenGui

-- GUI เลื่อนได้
ToggleButton.Active = true
ToggleButton.Draggable = true

-- ตัวแปรหลัก
local noclip = false
local char = player.Character or player.CharacterAdded:Wait()

-- ฟังก์ชันบังคับ noclip
local function applyNoclip(character)
    task.spawn(function()
        while noclip and character and character.Parent do
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
            task.wait() -- รันตลอด frame
        end
    end)
end

-- ฟังก์ชันรีเซ็ตชน
local function resetCollide(character)
    if character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

-- ปุ่มกดเปิดปิด
ToggleButton.MouseButton1Click:Connect(function()
    noclip = not noclip
    if noclip then
        ToggleButton.Text = "ควย: เปิดอยู่"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        applyNoclip(char)
    else
        ToggleButton.Text = "ควย: ปิดอยู่"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
        resetCollide(char)
    end
end)

-- เวลา Respawn
player.CharacterAdded:Connect(function(newChar)
    char = newChar
    newChar:WaitForChild("Humanoid") -- ให้ชัวร์ว่าตัวละครสร้างเสร็จ
    task.wait(0.5)
    if noclip then
        applyNoclip(newChar)
    end
end)
