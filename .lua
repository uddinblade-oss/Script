local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Function to find and teleport to event objects
local function collectSeashells()
    -- Look through everything in the game world
    for _, object in pairs(workspace:GetDescendants()) do
        -- Checks for any variation of sea shells or event collectibles
        if object:IsA("BasePart") and (object.Name == "Sea Shell" or object.Name == "Seashell" or object.Name == "Beach Ball") then
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                -- Teleport character directly to the object's physical position
                LocalPlayer.Character.HumanoidRootPart.CFrame = object.CFrame
                -- Apply your custom requested delay before moving to the next one
                task.wait(0.5) 
            end
        end
    end
end

-- Run the loop continuously
while true do
    collectSeashells()
    task.wait(1) -- Pause a second before rescanning for newly spawned shells
end
