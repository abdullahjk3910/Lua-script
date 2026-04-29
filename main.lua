-- [[ MM2 PRO MENU - CUSTOM EXTERNAL BUTTONS WITH MENU TOGGLE ]] --
local lp = game.Players.LocalPlayer
local Settings = {
    ESP = false,
    GunESP = false,
    KillMurd = false,
    AutoGun = false,
    AntiFling = false,
    AimLock = false,
    ShootDist = 50,
    MenuOpened = true -- เริ่มต้นให้เปิดเมนูหลักไว้
}

-- [ สร้าง ScreenGui ]
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))

-----------------------------------------
-- [ สร้าง UI หลัก ]
-----------------------------------------
local MainFrame = Instance.new("Frame", ScreenGui)
local MainStroke = Instance.new("UIStroke", MainFrame)
local Title = Instance.new("TextLabel", MainFrame)

MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Position = UDim2.new(0.5, -110, 0.3, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 350)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = Settings.MenuOpened -- ตั้งค่าการมองเห็นตามการตั้งค่า

UIStroke.Thickness = 2
UIStroke.Color = Color3.new(1, 0.6, 0) -- เปลี่ยนเป็นสีทอง/ส้มให้เข้ากับขอบในรูป

Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "MM2 XRT - MARK SHOP"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.Font = Enum.Font.SourceSansBold

-- ฟังก์ชันสร้างปุ่มในเมนูใหญ่ (เปลี่ยนให้เข้ากับรูป)
local function CreateMenuButton(text, y, toggle)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = UDim2.new(1, -20, 0, 40)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.Text = text .. ": ปิด"
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35) -- สีพื้นหลังปุ่มในเมนู
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.SourceSansBold

    btn.MouseButton1Click:Connect(function()
        Settings[toggle] = not Settings[toggle]
        btn.Text = text .. (Settings[toggle] and ": เปิด" or ": ปิด")
        -- btn.BackgroundColor3 = Settings[toggle] and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(35, 35, 35)
    end)
end

CreateMenuButton("มองคน (ESP)", 60, "ESP")
CreateMenuButton("มองปืนตก (GunESP)", 110, "GunESP")
CreateMenuButton("ล็อกเป้า (AimLock)", 160, "AimLock")
CreateMenuButton("ยิงออโต้ (Trigger)", 210, "KillMurd")
CreateMenuButton("เก็บปืนออโต้ (TP)", 260, "AutoGun")

-----------------------------------------
-- [ สร้างปุ่มเปิดเมนู (ปุ่มที่เพิ่มตามวงกลม) ]
-----------------------------------------
local MenuToggleBtn = Instance.new("TextButton", ScreenGui)
local MenuToggleStroke = Instance.new("UIStroke", MenuToggleBtn)
local MenuToggleCorner = Instance.new("UICorner", MenuToggleBtn)

MenuToggleBtn.Name = "MenuToggle_Btn"
MenuToggleBtn.Size = UDim2.new(0, 80, 0, 50)
MenuToggleBtn.Position = UDim2.new(0, 10, 0.3, 0) -- อยู่ด้านบนปุ่ม ESP
MenuToggleBtn.Text = "เปิดเมนู"
MenuToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MenuToggleBtn.TextColor3 = Color3.new(1, 1, 1)
MenuToggleBtn.Font = Enum.Font.SourceSansBold
MenuToggleBtn.TextSize = 14
MenuToggleBtn.Draggable = true

MenuToggleStroke.Thickness = 2
MenuToggleStroke.Color = Color3.new(1, 1, 1) -- สีขอบ
MenuToggleCorner.CornerRadius = UDim.new(0, 8)

MenuToggleBtn.MouseButton1Click:Connect(function()
    Settings.MenuOpened = not Settings.MenuOpened
    MainFrame.Visible = Settings.MenuOpened
    MenuToggleBtn.Text = Settings.MenuOpened and "ซ่อนเมนู" or "เปิดเมนู"
end)

-- เอฟเฟกต์รุ้งที่ขอบปุ่ม
task.spawn(function()
    while true do
        MenuToggleStroke.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
        task.wait()
    end
end)

-----------------------------------------
-- [ ฟังก์ชันสร้างปุ่มลอยเดิม (ย้ายลงมา) ]
-----------------------------------------
local function CreateExternalButton(name, pos, toggleKey)
    local btn = Instance.new("TextButton", ScreenGui)
    local stroke = Instance.new("UIStroke", btn)
    local corner = Instance.new("UICorner", btn)

    btn.Name = name .. "_Btn"
    btn.Size = UDim2.new(0, 80, 0, 50)
    btn.Position = pos
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.TextColor3 = Color3.new(1, 0, 0) -- เริ่มต้นสีแดง (ปิด)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    btn.Draggable = true

    stroke.Thickness = 2
    stroke.Color = Color3.new(1, 1, 1)
    corner.CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        Settings[toggleKey] = not Settings[toggleKey]
        btn.TextColor3 = Settings[toggleKey] and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
        
        -- ซิงค์กับปุ่มในเมนู (ถ้าเปิดใช้)
        -- ล้าง ESP เมื่อปิด
        if toggleKey == "ESP" and not Settings.ESP then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("ProMax_ESP") then
                    p.Character.ProMax_ESP:Destroy()
                end
            end
        end
    end)

    -- เอฟเฟกต์รุ้งที่ขอบปุ่ม
    task.spawn(function()
        while true do
            stroke.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
            task.wait()
        end
    end)
end

-- สร้างปุ่มนอกจอตามที่ย้ายตำแหน่งลงมาเล็กน้อย
CreateExternalButton("Esp", UDim2.new(0, 10, 0.4, 0), "ESP")
CreateExternalButton("ล็อกฆตก", UDim2.new(0, 10, 0.5, 0), "AimLock")
CreateExternalButton("เก็บปืน", UDim2.new(0, 10, 0.6, 0), "AutoGun")

-----------------------------------------

-- [ ฟังก์ชันเช็คบทบาท ]
local function GetRole(plr)
    if not plr or not plr.Character then return "Innocent" end
    local bp = plr:FindFirstChild("Backpack")
    local char = plr.Character
    if (char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))) then return "Murderer" end
    if (char:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))) then return "Sheriff" end
    return "Innocent"
end

-- [[ Loop ระบบทำงาน ]] --
task.spawn(function()
    while true do
        task.wait(0.01)
        
        -- ระบบหาปืนและเก็บปืน
        local gunDrop = nil
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj.Name == "GunDrop" or obj.Name == "GunPart" then
                gunDrop = obj
                break
            end
        end

        if gunDrop and Settings.AutoGun and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            local root = lp.Character.HumanoidRootPart
            if (root.Position - gunDrop.Position).Magnitude < 100 then
                local oldPos = root.CFrame
                root.CFrame = gunDrop.CFrame
                task.wait(0.2)
                root.CFrame = oldPos
            end
        end

        -- ระบบจัดการผู้เล่น
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= lp and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local role = GetRole(v)
                
                -- ล็อกฆตก
                if Settings.AimLock and role == "Murderer" then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v.Character.HumanoidRootPart.Position)
                end

                -- ESP
                if Settings.ESP then
                    local hl = v.Character:FindFirstChild("ProMax_ESP") or Instance.new("Highlight", v.Character)
                    hl.Name = "ProMax_ESP"
                    if role == "Murderer" then
                        hl.FillColor = Color3.new(1, 0, 0)
                        hl.Enabled = true
                    elseif role == "Sheriff" then
                        hl.FillColor = Color3.new(0, 1, 1)
                        hl.Enabled = true
                    else
                        hl.Enabled = false
                    end
                end
            end
        end
    end
end)

-- รุ้งขอบเมนูหลัก
task.spawn(function()
    while true do
        MainStroke.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
        task.wait()
    end
end)
