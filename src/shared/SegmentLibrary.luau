local SegmentLibrary = {}

--
-- Each segment is a simple obstacle recipe.
-- TowerGenerator reads this data and builds stacked floors.
--
SegmentLibrary.Definitions = {
    {
        id = "straight_jumps",
        difficulty = "easy",
        parts = {
            { size = Vector3.new(18, 2, 18), offset = Vector3.new(0, 0, 0), color = Color3.fromRGB(70, 120, 255) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, 10), color = Color3.fromRGB(255, 200, 80) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, -10), color = Color3.fromRGB(255, 200, 80) },
        },
    },
    {
        id = "left_right",
        difficulty = "easy",
        parts = {
            { size = Vector3.new(8, 2, 16), offset = Vector3.new(-8, 0, 0), color = Color3.fromRGB(120, 220, 140) },
            { size = Vector3.new(8, 2, 16), offset = Vector3.new(8, 0, 0), color = Color3.fromRGB(120, 220, 140) },
            { size = Vector3.new(4, 2, 4), offset = Vector3.new(0, 0, 9), color = Color3.fromRGB(255, 200, 80) },
        },
    },
    {
        id = "four_corners",
        difficulty = "medium",
        parts = {
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(-8, 0, -8), color = Color3.fromRGB(255, 140, 140) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(8, 0, -8), color = Color3.fromRGB(255, 140, 140) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(-8, 0, 8), color = Color3.fromRGB(255, 140, 140) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(8, 0, 8), color = Color3.fromRGB(255, 140, 140) },
        },
    },
    {
        id = "thin_bridge",
        difficulty = "medium",
        parts = {
            { size = Vector3.new(4, 2, 20), offset = Vector3.new(0, 0, 0), color = Color3.fromRGB(180, 130, 255) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, -11), color = Color3.fromRGB(255, 200, 80) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, 11), color = Color3.fromRGB(255, 200, 80) },
        },
    },
    {
        id = "zigzag",
        difficulty = "hard",
        parts = {
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(-8, 0, -8), color = Color3.fromRGB(255, 110, 200) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, -2), color = Color3.fromRGB(255, 110, 200) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(8, 0, 4), color = Color3.fromRGB(255, 110, 200) },
            { size = Vector3.new(6, 2, 6), offset = Vector3.new(0, 0, 10), color = Color3.fromRGB(255, 110, 200) },
        },
    },
}

function SegmentLibrary.GetRandomDefinitions(count)
    local picks = {}
    for i = 1, count do
        local index = math.random(1, #SegmentLibrary.Definitions)
        table.insert(picks, SegmentLibrary.Definitions[index])
    end
    return picks
end

return SegmentLibrary
