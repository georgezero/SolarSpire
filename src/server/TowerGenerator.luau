local ReplicatedStorage = game:GetService("ReplicatedStorage")

local sharedFolder = ReplicatedStorage:WaitForChild("SolarSpireShared")
local GameConfig = require(sharedFolder:WaitForChild("GameConfig"))
local SegmentLibrary = require(sharedFolder:WaitForChild("SegmentLibrary"))

local TowerGenerator = {}

local FLOOR_CENTER_OFFSETS = {
    Vector3.new(0, 0, 0),
    Vector3.new(6, 0, 0),
    Vector3.new(6, 0, 6),
    Vector3.new(0, 0, 6),
    Vector3.new(-6, 0, 6),
    Vector3.new(-6, 0, 0),
    Vector3.new(-6, 0, -6),
    Vector3.new(0, 0, -6),
    Vector3.new(6, 0, -6),
}

local function getFloorCenterOffset(floorIndex)
    local index = ((floorIndex - 1) % #FLOOR_CENTER_OFFSETS) + 1
    return FLOOR_CENTER_OFFSETS[index]
end

local function makePart(parent, floorIndex, partIndex, basePosition, partDef)
    local part = Instance.new("Part")
    part.Name = string.format("Floor%d_Part%d", floorIndex, partIndex)
    part.Anchored = true
    part.Material = Enum.Material.Neon
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Size = partDef.size
    part.Color = partDef.color
    part.Position = basePosition + partDef.offset
    part.Parent = parent

    return part
end

local function makeGoalPart(parent, topBasePosition)
    local goal = Instance.new("Part")
    goal.Name = GameConfig.GOAL_PART_NAME
    goal.Anchored = true
    goal.Material = Enum.Material.ForceField
    goal.Color = Color3.fromRGB(255, 255, 100)
    goal.Size = Vector3.new(14, 2, 14)
    goal.Position = topBasePosition + Vector3.new(0, 6, 0)
    goal.Parent = parent

    return goal
end

function TowerGenerator.Generate()
    local oldTower = workspace:FindFirstChild(GameConfig.TOWER_MODEL_NAME)
    if oldTower then
        oldTower:Destroy()
    end

    local towerModel = Instance.new("Model")
    towerModel.Name = GameConfig.TOWER_MODEL_NAME
    towerModel.Parent = workspace

    local selectedSegments = SegmentLibrary.GetRandomDefinitions(GameConfig.SEGMENT_COUNT)

    local lastBasePosition = GameConfig.TOWER_BASE_POSITION

    for floorIndex, segment in ipairs(selectedSegments) do
        local floorModel = Instance.new("Model")
        floorModel.Name = string.format("Floor_%02d_%s", floorIndex, segment.id)
        floorModel.Parent = towerModel

        local floorY = (floorIndex - 1) * GameConfig.SEGMENT_HEIGHT
        local centerOffset = getFloorCenterOffset(floorIndex)
        local basePosition = GameConfig.TOWER_BASE_POSITION + Vector3.new(0, floorY, 0) + centerOffset
        lastBasePosition = basePosition

        for partIndex, partDef in ipairs(segment.parts) do
            makePart(floorModel, floorIndex, partIndex, basePosition, partDef)
        end
    end

    makeGoalPart(towerModel, lastBasePosition + Vector3.new(0, GameConfig.SEGMENT_HEIGHT, 0))

    return towerModel
end

return TowerGenerator
