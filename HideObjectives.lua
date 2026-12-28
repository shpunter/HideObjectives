-- Hides the whole objective tracker: the "All Objectives" bar and the
-- quests below it.

local frame = CreateFrame("Frame")
local hooked = false

local Apply
function Apply()
    local tracker = ObjectiveTrackerFrame
    if not tracker then return false end

    -- The game shows the tracker again on its own, such as when a quest
    -- changes, so hide it again each time.
    if not hooked then
        hooked = true
        tracker:HookScript("OnShow", function()
            if not HideObjectivesShown then Apply() end
        end)
    end

    local shown = HideObjectivesShown == true
    tracker:SetAlpha(shown and 1 or 0)

    -- The tracker holds quest item buttons, so it can't be shown or hidden
    -- in combat. Until combat ends it is only made invisible.
    if InCombatLockdown() then
        frame:RegisterEvent("PLAYER_REGEN_ENABLED")
        return true
    end
    frame:UnregisterEvent("PLAYER_REGEN_ENABLED")
    if tracker:IsShown() ~= shown then
        tracker:SetShown(shown)
    end
    return true
end

frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:SetScript("OnEvent", Apply)

SLASH_HIDEOBJECTIVES1 = "/hideobjectives"
SlashCmdList.HIDEOBJECTIVES = function()
    HideObjectivesShown = not HideObjectivesShown
    if not Apply() then
        print("Hide Objectives: could not find the objective tracker.")
    elseif HideObjectivesShown then
        print("Hide Objectives: objectives shown.")
    else
        print("Hide Objectives: objectives hidden.")
    end
end
