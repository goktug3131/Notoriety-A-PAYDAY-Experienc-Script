-- Çalışması için elinde herhangi bir Tool tutman gerekir
getgenv().kill_all = not getgenv().kill_all

if getgenv().kill_all_conn then
    getgenv().kill_all_conn:Disconnect()
    getgenv().kill_all_conn = nil
end

if not getgenv().kill_all then
    return
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local localPlayer = Players.LocalPlayer
local damageRemote = ReplicatedStorage:WaitForChild("RS_Package")
    :WaitForChild("Assets")
    :WaitForChild("Remotes")
    :WaitForChild("Damage")

local DELAY_SECONDS = 2

-- Sivil, rehine veya takım arkadaşlarını vurmamak için hariç tutulan klasör/isimler
local IGNORED_NAMES = {
    "citizen",
    "civilian",
    "hostage",
    "criminal",
    "ally",
    "teammate",
    "friendly",
}

local trackedEnemies = {}

local function isIgnored(instance)
    local current = instance
    while current and current ~= Workspace do
        local lowerName = string.lower(current.Name)
        for _, word in IGNORED_NAMES do
            if string.find(lowerName, word, 1, true) then
                return true
            end
        end
        current = current.Parent
    end
    return false
end

local function registerIfEnemy(humanoid)
    local model = humanoid.Parent
    if not model or not model:IsA("Model") then
        return
    end
    if model == localPlayer.Character or Players:GetPlayerFromCharacter(model) then
        return
    end
    if isIgnored(model) then
        return
    end
    if not trackedEnemies[model] then
        trackedEnemies[model] = os.clock()
    end
end

-- Script açıldığında haritada zaten bulunan tüm düşmanları kaydet
for _, obj in Workspace:GetDescendants() do
    if obj:IsA("Humanoid") then
        registerIfEnemy(obj)
    end
end

-- Sonradan doğan tüm polis, özel birim, bomba imha vb. düşmanları anlık yakala
getgenv().kill_all_conn = Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Humanoid") then
        registerIfEnemy(obj)
    end
end)

while getgenv().kill_all do
    local character = localPlayer.Character
    local tool = character and character:FindFirstChildWhichIsA("Tool")
    local now = os.clock()

    for model, spawnTime in trackedEnemies do
        if not model.Parent then
            trackedEnemies[model] = nil
            continue
        end

        local humanoid = model:FindFirstChildWhichIsA("Humanoid")
        if not humanoid or humanoid.Health <= 0 then
            trackedEnemies[model] = nil
            continue
        end

        if tool and (now - spawnTime >= DELAY_SECONDS) then
            local targetPart = model:FindFirstChild("Head")
                or model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChild("UpperTorso")
                or model:FindFirstChild("Torso")

            if targetPart then
                damageRemote:FireServer(
                    "Damage",
                    tool,
                    humanoid,
                    humanoid.Health,
                    targetPart,
                    tool.Name,
                    targetPart.Position,
                    {}
                )
            end
        end
    end

    task.wait(0.15)
end

if getgenv().kill_all_conn then
    getgenv().kill_all_conn:Disconnect()
    getgenv().kill_all_conn = nil
end
