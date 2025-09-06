-- Youtuber Elevator Tycoon Auto Script
-- Farm + Cash + BuyButtons + Auto Edit Videos
-- Hecho por Raúl :)

local Loops = 100
if shared.booster then
    shared.booster = false
    return
end

-- Encontrar tu propio Tycoon
local function getTycoon()
    local player = game.Players.LocalPlayer
    for _, tycoon in pairs(workspace.Tycoons:GetChildren()) do
        if tycoon.Name:match(player.Name) then
            return tycoon
        end
    end
    return nil
end

local tycoon = getTycoon()
if not tycoon then return end
shared.booster = true

-- Buscar Upgraders
local function getUpgraders()
    local upgraders = {}
    for _, upgrader in pairs(tycoon.Bought:GetChildren()) do
        if upgrader.Name:match("Upgrader") and upgrader:FindFirstChild("MainPart") then
            table.insert(upgraders, upgrader)
        end
    end
    return upgraders
end

-- Auto recoger dinero
task.spawn(function()
    while shared.booster do
        pcall(function()
            if tycoon:FindFirstChild("Essentials") and tycoon.Essentials:FindFirstChild("Giver") then
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, tycoon.Essentials.Giver, 1)
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, tycoon.Essentials.Giver, 0)
            end
        end)
        task.wait(2)
    end
end)

-- Auto comprar botones
task.spawn(function()
    while shared.booster do
        pcall(function()
            if tycoon:FindFirstChild("Buttons") then
                for _, button in pairs(tycoon.Buttons:GetChildren()) do
                    if button:FindFirstChild("Head") then
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, button.Head, 1)
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, button.Head, 0)
                    end
                end
            end
        end)
        task.wait(3)
    end
end)

-- Auto editar vídeos (ordenadores del Tycoon)
task.spawn(function()
    while shared.booster do
        pcall(function()
            if tycoon:FindFirstChild("Computers") then
                for _, pc in pairs(tycoon.Computers:GetChildren()) do
                    if pc:FindFirstChild("EditPart") then
                        fireproximityprompt(pc.EditPart.ProximityPrompt) -- simula que editas
                    end
                end
            end
        end)
        task.wait(1)
    end
end)

-- Auto pasar drops infinitas veces por los upgraders
while shared.booster do
    local upgraders = getUpgraders()
    for _, part in pairs(tycoon.DropsParts:GetChildren()) do
        for i = 1, Loops do
            for _, upgrader in pairs(upgraders) do
                pcall(function()
                    firetouchinterest(part, upgrader.MainPart, 1)
                    firetouchinterest(part, upgrader.MainPart, 0)
                end)
            end
        end
    end
    task.wait()
end
