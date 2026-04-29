local GameConfig = {
    ROUND_DURATION = 8 * 60,
    INTERMISSION_DURATION = 10,
    -- Keep vertical gap within normal player jump range.
    SEGMENT_HEIGHT = 8,
    SEGMENT_COUNT = 14,
    TOWER_BASE_POSITION = Vector3.new(0, 6, 0),
    TOWER_MODEL_NAME = "ActiveTower",
    GOAL_PART_NAME = "GoalPart",
    WIN_REWARD = 1,
}

return GameConfig
