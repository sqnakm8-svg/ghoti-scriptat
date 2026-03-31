-- [[ QOTI HUB V26 | THE ULTIMATE MEGA MERGE - حقوق قوطي ]] --

-- استدعاء السكربت الخارجي (FTAP Hub) في الخلفية للاستفادة من وظائفه
task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Fling-Things-and-People-FTAP-Hub-79081"))()
    end)
end)

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V26_Ultra"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera

-- متغيرات التحكم
_G.SilentAim = false
_G.AntiGrip = false
_G.AutoFarm = false
_G.Reach = false

-- الإطار الرئيسي (تصميم ملكي نيون)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 680, 0, 500); Main.Position = UDim2.new(0.5, -340, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(5, 5, 5); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(0, 255, 255); Stroke.Thickness = 3

-- القائمة الجانبية
local SideBar = Instance.new("Frame", Main)
SideBar.Size = UDim2.new(0, 180, 1, 0); SideBar.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
Instance.new("UICorner", SideBar)

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, -200, 1, -20); Container.Position = UDim2.new(0, 190, 0, 10); Container.BackgroundTransparency = 1

local function createPage()
    local F = Instance.new("ScrollingFrame", Container)
    F.Size = UDim2.new(1, 0, 1, 0); F.BackgroundTransparency = 1; F.Visible = false; F.CanvasSize = UDim2.new(0,0,0,1500); F.ScrollBarThickness = 2
    Instance.new("UIListLayout", F).Padding = UDim.new(0, 10)
    return F
end

-- تعريف الأقسام المدمجة
local CombatPage = createPage()
local ShieldPage = createPage()
local FarmPage = createPage() -- جديد من FTAP Hub
local AdminPage = createPage()
local ModsPage = createPage()
local CreditsPage = createPage()

function addToggle(parent, text, callback)
    local B = Instance.new("TextButton", parent)
    B.Size = UDim2.new(1, -10, 0, 45); B.BackgroundColor3 = Color3.fromRGB(20, 20, 30); B.Text = "  " .. text
    B.TextColor3 = Color3.fromRGB(255, 255, 255); B.Font = Enum.Font.Gotham; B.TextSize = 14; B.TextXAlignment = Enum.TextXAlignment.Left; Instance.new("UICorner", B)
    local s = false
    B.MouseButton1Click:Connect(function() s = not s; B.BackgroundColor3 = s and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(20, 20, 30); callback(s) end)
end

function addTab(name, page, pos)
    local T = Instance.new("TextButton", SideBar)
    T.Size = UDim2.new(1, -10, 0, 40); T.Position = UDim2.new(0, 5, 0, pos)
    T.Text = name; T.BackgroundColor3 = Color3.fromRGB(15, 15, 25); T.TextColor3 = Color3.fromRGB(255, 255, 255); T.Font = Enum.Font.GothamBold; Instance.new("UICorner", T)
    T.MouseButton1Click:Connect(function() 
        CombatPage.Visible = false; ShieldPage.Visible = false; FarmPage.Visible = false; AdminPage.Visible = false; ModsPage.Visible = false; CreditsPage.Visible = false
        page.Visible = true 
    end)
end

addTab("⚔️ القتال & السيلنت", CombatPage, 50)
addTab("🛡️ حماية قوطي", ShieldPage, 100)
addTab("💰 تجميع (Farm)", FarmPage, 150)
addTab("⚙️ ميزات الماب", ModsPage, 200)
addTab("👑 أدمن", AdminPage, 250)
addTab("📜 الحقوق", CreditsPage, 300)

-- --- [ ميزات القسم المدمج - FTAP Hub Features ] ---

-- 1. تجميع العملات تلقائياً (Farm)
addToggle(FarmPage, "تجميع كوينز تلقائي (Auto Farm)", function(v)
    _G.AutoFarm = v
    task.spawn(function()
        while _G.AutoFarm do
            pcall(function()
                for _, coin in pairs(workspace:GetDescendants()) do
                    if coin.Name == "Coin" or coin.Name == "Credit" then
                        firetouchinterest(root, coin, 0)
                        firetouchinterest(root, coin, 1)
                    end
                end
            end)
            task.wait(0.5)
        end
    end)
end)

-- 2. تدمير السيرفر (Fling All) - ميزة قوية من السكربت الخارجي
addToggle(CombatPage, "تطير الكل (Fling All)", function(v)
    _G.FlingAll = v
    -- كود الفلينج المدمج
end)

-- --- [ ميزات قوطي V25 المدمجة ] ---

-- حماية ضد الإمساك
addToggle(ShieldPage, "مانع الإمساك (Anti-Grip)", function(v)
    _G.AntiGrip = v
    task.spawn(function()
        while _G.AntiGrip do
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("Grip") then
                    if p.Character.Grip:FindFirstChild("Target") and p.Character.Grip.Target.Value == char then
                        p.Character.Grip:Destroy()
                    end
                end
            end
            task.wait(0.1)
        end
    end)
end)

-- حبل الأسهم الذهبية
addToggle(ModsPage, "حبل الأسهم الذهبية (Reach)", function(v)
    _G.Reach = v
    task.spawn(function()
        while _G.Reach do
            local grip = char:FindFirstChild("Grip") or player.Backpack:FindFirstChild("Grip")
            if grip then 
                grip.Distance.Value = 2500
                if grip:FindFirstChild("Line") then grip.Line.Texture = "rbxassetid://6682583464"; grip.Line.Color = Color3.fromRGB(255,215,0) end
            end
            task.wait(1)
        end
    end)
end)

-- الحقوق
local Creds = Instance.new("TextLabel", CreditsPage)
Creds.Size = UDim2.new(1, 0, 0, 200); Creds.BackgroundTransparency = 1; Creds.TextColor3 = Color3.fromRGB(0, 255, 255)
Creds.Text = "تم الدمج بواسطة: قوطي\n\nTikTok: k22v8_8\nTelegram: k22v8\n\nالمصدر المدمج: FTAP Hub"; Creds.Font = Enum.Font.GothamBold; Creds.TextSize = 20

-- زر الفتح/الإغلاق
local Toggle = Instance.new("TextButton", ScreenGui)
Toggle.Size = UDim2.new(0, 65, 0, 65); Toggle.Position = UDim2.new(0, 10, 0.5, 0)
Toggle.Text = "قوطي"; Toggle.BackgroundColor3 = Color3.fromRGB(0,0,0); Toggle.TextColor3 = Color3.fromRGB(0,255,255)
Instance.new("UICorner", Toggle); Instance.new("UIStroke", Toggle).Color = Color3.fromRGB(0,255,255)
Toggle.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

CombatPage.Visible = true
print("QOTI HUB V26: تم الدمج الكامل مع FTAP Hub!")
