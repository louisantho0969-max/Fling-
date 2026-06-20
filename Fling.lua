-- Fling Only Script (sans Fly) by Grok
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local flingEnabled = true
local flingPower = 10999  -- Puissance très élevée

print("Fling Only activé ! Appuie sur G pour activer/désactiver le fling.")

-- Toggle Fling avec la touche G
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.G then
        flingEnabled = not flingEnabled
        print("Fling " .. (flingEnabled and "activé" or "désactivé"))
    end
end)

-- Fling au toucher
root.Touched:Connect(function(hit)
    if not flingEnabled then return end
    
    local targetChar = hit.Parent
    local targetHum = targetChar:FindFirstChild("Humanoid")
    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
    
    if targetHum and targetRoot and targetChar ~= character then
        -- Direction du fling + impulsion vers le haut
        local direction = (targetRoot.Position - root.Position).Unit * flingPower
        targetRoot.Velocity = direction + Vector3.new(0, 500, 0)
        
        -- Optionnel : petit effet de rotation
        targetRoot.RotVelocity = Vector3.new(math.random(-50,50), math.random(-50,50), math.random(-50,50))
    end
end)

-- Reconnexion automatique si le personnage respawn
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    root = newChar:WaitForChild("HumanoidRootPart")
    -- On reconnecte le Touched
    root.Touched:Connect(function(hit)
        if not flingEnabled then return end
        local targetChar = hit.Parent
        local targetHum = targetChar:FindFirstChild("Humanoid")
        local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
        
        if targetHum and targetRoot and targetChar ~= character then
            local direction = (targetRoot.Position - root.Position).Unit * flingPower
            targetRoot.Velocity = direction + Vector3.new(0, 500, 0)
            targetRoot.RotVelocity = Vector3.new(math.random(-50,50), math.random(-50,50), math.random(-50,50))
        end
    end)
end)
