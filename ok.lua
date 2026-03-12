-- Services
local VirtualInput = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

-- Get character
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

-- Function to simulate pressing and releasing "E"
local function pressE()
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.1)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

-- Function to interact with all unfinished generators
local function interactWithAllGenerators(gen)
    if gen:FindFirstChild("Generators") then
        for _, g in ipairs(gen.Generators:GetChildren()) do
            if g.Stats and not g.Stats.Completed.Value and not g.Stats.ActivePlayer.Value then
                -- Teleport to generator
                hrp.CFrame = g.Model.FakeValve.CFrame
                task.wait(0.2)
                pressE()

                -- Wait until generator is fully done
                repeat
                    task.wait(0.05)
                until g.Stats.Completed.Value and not g.Stats.ActivePlayer.Value
            end
        end
    end
end

-- Main function that runs everything
local function runScript()
    game.Workspace.CurrentRoom.ChildAdded:Connect(function(child)
        interactWithAllGenerators(child)
    end)

    for _, i in pairs(game.Workspace.CurrentRoom:GetChildren()) do
        interactWithAllGenerators(i)
    end
end

-- Detect key press (0 key)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == Enum.KeyCode.Zero then
        runScript()
    end
end)
