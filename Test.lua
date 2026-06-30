-- Delta Script - Бессмертие (God Mode)
local Player = game.Players.LocalPlayer
local RunService = game.RunsService

-- Заменяем исходное максимальное здоровье для надежности
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

Humanoid.MaxHealth = math.huge
Humanoid.Health = math.huge

-- Бесконечный цикл, предотвращающий падение здоровья ниже максимума
RunService.RenderStepped:Connect(function()
    if Humanoid.Health < Humanoid.MaxHealth then
        Humanoid.Health = Humanoid.MaxHealth
    end
end)

-- Автоматическое обновление при респавне (возрождении)
Player.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = Character:WaitForChild("Humanoid")
    Humanoid.MaxHealth = math.huge
    Humanoid.Health = math.huge
end)
