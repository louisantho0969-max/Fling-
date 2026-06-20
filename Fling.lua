-- Fling Only Script (Anti Self-Fling) by Grok
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local flingEnabled = true
local flingPower = 10999

print("Fling Only (Anti Self-Fling) activé ! Appuie sur G pour toggle.")

-- Toggle avec G
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.G then
        flingEnabled = not flingEnabled
        print("Fling " .. (flingEnabled and "activé" or "désactivé"))
    end
end)

-- Fonction pour empêcher que TOI tu t'envoles
local function antiSelfFling()
    if root then
        root.Velocity = Vector3.new(0, 0, 0)
        root.RotVelocity = Vector3.new(0, 0, 0)
    end
end

-- Fling au toucher
root.Touched:Connect(function(hit)
    if not flingEnabled then return end
    
    local targetChar = hit.Parent
    local targetHum = targetChar:FindFirstChild("Humanoid")
    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
    
    if targetHum and targetRoot and targetChar ~= character then
        -- Fling la cible
        local direction = (targetRoot.Position - root.Position).Unit * flingPower
        targetRoot.Velocity = direction + Vector3.new(0, 500, 0)
        targetRoot.RotVelocity = Vector3.new(math.random(-100,100), math.random(-100,100), math.random(-100,100))
        
        -- Anti self-fling immédiat
        task.wait() -- petit délai pour laisser la physique s'appliquer d'abord
        antiSelfFling()
    end
end)

-- Boucle de sécurité permanente (très efficace)
game:GetService("RunService").Heartbeat:Connect(function()
    if flingEnabled and root then
        -- Garde ta vélocité faible quand tu fling
        if root.Velocity.Magnitude > 100 then
            root.Velocity = root.Velocity * 0.3  -- réduit fortement ta vitesse
        end
    end
end)

-- Reconnexion si respawn
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    root = newChar:WaitForChild("HumanoidRootPart")
    
    root.Touched:Connect(function(hit)
        if not flingEnabled then return end
        local targetChar = hit.Parent
        local targetHum = targetChar:FindFirstChild("Humanoid")
        local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
        
        if targetHum and targetRoot and targetChar ~= character then
            local direction = (targetRoot.Position - root.Position).Unit * flingPower
            targetRoot.Velocity = direction + Vector3.new(0, 500, 0)
            targetRoot.RotVelocity = Vector3.new(math.random(-100,100), math.random(-100,100), math.random(-100,100))
            
            task.wait()
            antiSelfFling()
        end
    end)
end)
