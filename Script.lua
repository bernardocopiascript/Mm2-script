--// MM2 Helper, Sheriff/Murder ESP, Smart Aimbot & Raycast Auto-Shoot - Delta Optimized
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Remove GUI antiga se já estiver aberta
if CoreGui:FindFirstChild("MM2CheatGuiFull") then
    CoreGui.MM2CheatGuiFull:Destroy()
end

--// Criação da Interface
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2CheatGuiFull"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 310, 0, 315)
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -155)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Text = "  MM2 - Helper, ESP & Smart Aimbot"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

-- Botão Fechar (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -35, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.TextSize = 14
CloseBtn.Parent = Title

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Botão Minimizar (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 35, 0, 35)
MinBtn.Position = UDim2.new(1, -70, 0, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16
MinBtn.Parent = Title

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    for _, child in ipairs(MainFrame:GetChildren()) do
        if child ~= Title and child:IsA("GuiObject") then
            child.Visible = not isMinimized
        end
    end
    if isMinimized then
        MainFrame.Size = UDim2.new(0, 310, 0, 35)
        MinBtn.Text = "+"
    else
        MainFrame.Size = UDim2.new(0, 310, 0, 315)
        MinBtn.Text = "-"
    end
end)

--// 1. CAIXA DE STATUS (GunDrop)
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.9, 0, 0, 45)
StatusLabel.Position = UDim2.new(0.05, 0, 0, 45)
StatusLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
StatusLabel.Text = "Acalma guloso, não caiu ainda"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.SourceSansBold
StatusLabel.TextWrapped = true
StatusLabel.Parent = MainFrame

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 6)
StatusCorner.Parent = StatusLabel

--// 2. BOTÃO DE TELEPORT PARA O GUNDROP
local TpGunBtn = Instance.new("TextButton")
TpGunBtn.Size = UDim2.new(0.9, 0, 0, 35)
TpGunBtn.Position = UDim2.new(0.05, 0, 0, 100)
TpGunBtn.BackgroundColor3 = Color3.fromRGB(30, 110, 180)
TpGunBtn.Text = "Teleport para GunDrop"
TpGunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TpGunBtn.TextSize = 12
TpGunBtn.Font = Enum.Font.SourceSansBold
TpGunBtn.Parent = MainFrame

local TpCorner = Instance.new("UICorner")
TpCorner.CornerRadius = UDim.new(0, 6)
TpCorner.Parent = TpGunBtn

--// 3. BOTÃO AIMBOT INTELIGENTE (Travar Mira + Auto-Shoot Visível)
local AimLockBtn = Instance.new("TextButton")
AimLockBtn.Size = UDim2.new(0.9, 0, 0, 35)
AimLockBtn.Position = UDim2.new(0.05, 0, 0, 145)
AimLockBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 40)
AimLockBtn.Text = "Smart Aimbot: DESLIGADO"
AimLockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AimLockBtn.TextSize = 12
AimLockBtn.Font = Enum.Font.SourceSansBold
AimLockBtn.Parent = MainFrame

local AimCorner = Instance.new("UICorner")
AimCorner.CornerRadius = UDim.new(0, 6)
AimCorner.Parent = AimLockBtn

--// 4. BOTÃO KILL ALL (Murder TP & Stab)
local KillAllBtn = Instance.new("TextButton")
KillAllBtn.Size = UDim2.new(0.9, 0, 0, 35)
KillAllBtn.Position = UDim2.new(0.05, 0, 0, 190)
KillAllBtn.BackgroundColor3 = Color3.fromRGB(140, 20, 20)
KillAllBtn.Text = "Kill All (Murder TP & Stab)"
KillAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KillAllBtn.TextSize = 12
KillAllBtn.Font = Enum.Font.SourceSansBold
KillAllBtn.Parent = MainFrame

local KillAllCorner = Instance.new("UICorner")
KillAllCorner.CornerRadius = UDim.new(0, 6)
KillAllCorner.Parent = KillAllBtn

------------------------------------------------------------------
-- LÓGICA DO GUNDROP
------------------------------------------------------------------
local function findGunDropPart()
    local drop = Workspace:FindFirstChild("GunDrop")
    if drop then return drop end
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v.Name == "GunDrop" then
            return v
        end
    end
    return nil
end

TpGunBtn.MouseButton1Click:Connect(function()
    local gunPart = findGunDropPart()
    local myHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    
    if gunPart and myHrp then
        local targetCFrame = nil
        if gunPart:IsA("BasePart") then
            targetCFrame = gunPart.CFrame
        elseif gunPart:IsA("Model") and gunPart.PrimaryPart then
            targetCFrame = gunPart.PrimaryPart.CFrame
        elseif gunPart:IsA("Model") then
            local partInside = gunPart:FindFirstChildWhichIsA("BasePart")
            if partInside then targetCFrame = partInside.CFrame end
        end
        
        if targetCFrame then
            myHrp.CFrame = targetCFrame + Vector3.new(0, 3, 0)
            StatusLabel.Text = "Teleportado para o GunDrop!"
            StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        end
    else
        StatusLabel.Text = "Acalma guloso, não caiu ainda"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        local gunPart = findGunDropPart()
        if gunPart then
            StatusLabel.Text = "A arma caiu!"
            StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            StatusLabel.Text = "Acalma guloso, não caiu ainda"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        end
    end
end)

------------------------------------------------------------------
-- FUNÇÕES AUXILIARES (Murder & Visibilidade por Raycast)
------------------------------------------------------------------
local function getMurderer()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            if p.Character:FindFirstChild("Knife") or (p.Backpack and p.Backpack:FindFirstChild("Knife")) then
                return p
            end
        end
    end
    return nil
end

local function isVisible(targetPart)
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("Head") then return false end
    
    local origin = character.Head.Position
    local targetPos = targetPart.Position
    local direction = targetPos - origin
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = {character}
    raycastParams.IgnoreWater = true
    
    local result = Workspace:Raycast(origin, direction, raycastParams)
    if result then
        -- Se bateu em algo que pertence ao próprio Murderer, significa que ele está visível (sem parede na frente)
        if result.Instance:IsDescendantOf(targetPart.Parent) then
            return true
        else
            return false -- Bateu em uma parede/obstáculo
        end
    else
        return true -- Caminho totalmente livre
    end
end

------------------------------------------------------------------
-- LÓGICA DO AIMBOT INTELIGENTE (Trava mira + Auto-shoot se visível)
------------------------------------------------------------------
local aimLockEnabled = false

AimLockBtn.MouseButton1Click:Connect(function()
    aimLockEnabled = not aimLockEnabled
    if aimLockEnabled then
        AimLockBtn.Text = "Smart Aimbot: LIGADO"
        AimLockBtn.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
    else
        AimLockBtn.Text = "Smart Aimbot: DESLIGADO"
        AimLockBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 40)
    end
end)

RunService.RenderStepped:Connect(function()
    if aimLockEnabled then
        local murder = getMurderer()
        if murder and murder.Character and murder.Character:FindFirstChild("HumanoidRootPart") then
            local targetPart = murder.Character:FindFirstChild("Head") or murder.Character.HumanoidRootPart
            
            -- 1. Trava a câmera (Aimbot)
            Workspace.CurrentCamera.CFrame = CFrame.new(Workspace.CurrentCamera.CFrame.Position, targetPart.Position)
            
            -- 2. Se o Murder estiver visível (sem parede na frente), atira automático caso tenha a arma
            if isVisible(targetPart) then
                local character = LocalPlayer.Character
                local backpack = LocalPlayer.Backpack
                local gunTool = character and character:FindFirstChild("Gun") or backpack and backpack:FindFirstChild("Gun")
                
                if gunTool then
                    if gunTool.Parent == backpack then
                        gunTool.Parent = character
                    end
                    
                    pcall(function()
                        gunTool:Activate()
                        local shootRemote = ReplicatedStorage:FindFirstChild("ShootGun") or ReplicatedStorage:FindFirstChild("GunFire")
                        if shootRemote then
                            shootRemote:FireServer(targetPart.Position)
                        end
                    end)
                end
            end
        end
    end
end)

------------------------------------------------------------------
-- LÓGICA DOS ESP (Murder Vermelho & Sheriff Azul)
------------------------------------------------------------------
task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                    local char = p.Character
                    local head = char.Head
                    
                    local isMurder = char:FindFirstChild("Knife") or (p.Backpack and p.Backpack:FindFirstChild("Knife"))
                    local isSheriff = char:FindFirstChild("Gun") or (p.Backpack and p.Backpack:FindFirstChild("Gun"))
                    
                    -- Murder ESP (Vermelho)
                    local existingMurderEsp = head:FindFirstChild("MurderESP")
                    if isMurder then
                        if not existingMurderEsp then
                            local billboard = Instance.new("BillboardGui")
                            billboard.Name = "MurderESP"
                            billboard.Size = UDim2.new(0, 200, 0, 50)
                            billboard.StudsOffset = Vector3.new(0, 3, 0)
                            billboard.AlwaysOnTop = true
                            billboard.Parent = head
                            
                            local textLabel = Instance.new("TextLabel")
                            textLabel.Size = UDim2.new(1, 0, 1, 0)
                            textLabel.BackgroundTransparency = 1
                            textLabel.Text = "MURDER"
                            textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                            textLabel.TextSize = 34
                            textLabel.Font = Enum.Font.SourceSansBold
                            textLabel.TextStrokeTransparency = 0
                            textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            textLabel.Parent = billboard
                        end
                    else
                        if existingMurderEsp then
                            existingMurderEsp:Destroy()
                        end
                    end
                    
                    -- Sheriff ESP (Azul)
                    local existingSheriffEsp = head:FindFirstChild("SheriffESP")
                    if isSheriff then
                        if not existingSheriffEsp then
                            local billboard = Instance.new("BillboardGui")
                            billboard.Name = "SheriffESP"
                            billboard.Size = UDim2.new(0, 200, 0, 50)
                            billboard.StudsOffset = Vector3.new(0, 4.2, 0)
                            billboard.AlwaysOnTop = true
                            billboard.Parent = head
                            
                            local textLabel = Instance.new("TextLabel")
                            textLabel.Size = UDim2.new(1, 0, 1, 0)
                            textLabel.BackgroundTransparency = 1
                            textLabel.Text = "SHERIFF"
                            textLabel.TextColor3 = Color3.fromRGB(0, 150, 255)
                            textLabel.TextSize = 34
                            textLabel.Font = Enum.Font.SourceSansBold
                            textLabel.TextStrokeTransparency = 0
                            textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                            textLabel.Parent = billboard
                        end
                    else
                        if existingSheriffEsp then
                            existingSheriffEsp:Destroy()
                        end
                    end
                end
            end
        end)
    end
end)

------------------------------------------------------------------
-- LÓGICA DO KILL ALL (MURDER TP & STAB)
------------------------------------------------------------------
KillAllBtn.MouseButton1Click:Connect(function()
    local character = LocalPlayer.Character
    local backpack = LocalPlayer.Backpack
    local knife = character and character:FindFirstChild("Knife") or backpack and backpack:FindFirstChild("Knife")
    
    if not knife then
        StatusLabel.Text = "Você precisa estar com a Faca (Knife)!"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
        return
    end
    
    if knife.Parent == backpack then
        knife.Parent = character
    end
    
    task.spawn(function()
        StatusLabel.Text = "Executando Kill All..."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 255)
        
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local myHrp = character and character:FindFirstChild("HumanoidRootPart")
                
                if hum and hum.Health > 0 and hrp and myHrp then
                    local startTime = tick()
                    while hum.Health > 0 and p.Character and p.Character.Parent and (tick() - startTime < 2.5) do
                        myHrp.CFrame = hrp.CFrame * CFrame.new(0, 0, 1.2)
                        myHrp.Velocity = Vector3.new(0, 0, 0)
                        
                        pcall(function()
                            knife:Activate()
                            local stabRemote = ReplicatedStorage:FindFirstChild("KnifeHit") or ReplicatedStorage:FindFirstChild("Stab") or ReplicatedStorage:FindFirstChild("ThrowKnife")
                            if stabRemote then
                                stabRemote:FireServer(hrp.Position)
                            end
                        end)
                        task.wait(0.1)
                    end
                end
            end
        end
        
        StatusLabel.Text = "Kill All concluído!"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    end)
end)

print("[Cheat] Smart Aimbot e Raycast ativados com sucesso!")
