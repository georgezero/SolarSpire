local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local sharedFolder = ReplicatedStorage:WaitForChild("SolarSpireShared")
local GameConfig = require(sharedFolder:WaitForChild("GameConfig"))
local TowerGenerator = require(script.Parent:WaitForChild("TowerGenerator"))

local RoundController = {}

local roundActive = false
local winnersThisRound = {}

local function ensureLeaderstats(player)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end

    local wins = stats:FindFirstChild("Wins")
    if not wins then
        wins = Instance.new("IntValue")
        wins.Name = "Wins"
        wins.Value = 0
        wins.Parent = stats
    end
end

local function onPlayerAdded(player)
    ensureLeaderstats(player)
end

local function rewardWin(player)
    if winnersThisRound[player] then
        return
    end

    winnersThisRound[player] = true

    local stats = player:FindFirstChild("leaderstats")
    local wins = stats and stats:FindFirstChild("Wins")
    if wins then
        wins.Value += GameConfig.WIN_REWARD
    end

    print(string.format("[SolarSpire] %s reached the goal!", player.Name))
end

local function bindGoal(goalPart)
    goalPart.Touched:Connect(function(hit)
        if not roundActive then
            return
        end

        local character = hit.Parent
        if not character then
            return
        end

        local player = Players:GetPlayerFromCharacter(character)
        if not player then
            return
        end

        rewardWin(player)
    end)
end

local function runRound()
    winnersThisRound = {}
    roundActive = true

    local tower = TowerGenerator.Generate()
    local goal = tower:FindFirstChild(GameConfig.GOAL_PART_NAME, true)
    if goal and goal:IsA("BasePart") then
        bindGoal(goal)
    end

    for remaining = GameConfig.ROUND_DURATION, 1, -1 do
        if remaining % 30 == 0 or remaining <= 10 then
            print(string.format("[SolarSpire] Round ends in %d second(s)", remaining))
        end
        task.wait(1)
    end

    roundActive = false
    print("[SolarSpire] Round ended. Regenerating tower...")

    for intermission = GameConfig.INTERMISSION_DURATION, 1, -1 do
        if intermission <= 5 then
            print(string.format("[SolarSpire] New round in %d...", intermission))
        end
        task.wait(1)
    end
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in ipairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end

task.spawn(function()
    while true do
        runRound()
    end
end)

return RoundController
