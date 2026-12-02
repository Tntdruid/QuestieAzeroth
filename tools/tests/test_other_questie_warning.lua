-- Run from the addon root with Lua 5.1 or 5.2+.
-- The fork's folder is QuestieAzeroth now; an old Questie-335 folder or another Questie enabled next to it is named
-- at login, so the player knows which one to disable.
local addons = {}
GetAddOnInfo = function(name)
    local addon = addons[name]
    if not addon then return nil end
    return name, name, "", addon.enabled, addon.loadable
end
local frame
CreateFrame = function()
    frame = {events = {}}
    function frame:RegisterEvent(event) self.events[event] = true end
    function frame:UnregisterAllEvents() self.events = {} end
    function frame:SetScript(_, handler) self.handler = handler end
    return frame
end
local printed, popups = {}, {}
DEFAULT_CHAT_FRAME = {AddMessage = function(_, text) printed[#printed + 1] = text end}
StaticPopupDialogs = {}
StaticPopup_Show = function(name) popups[#popups + 1] = name end

local function load(ownName)
    printed, popups = {}, {}
    local chunk = assert(loadfile("Modules/OtherQuestieWarning.lua"))
    chunk(ownName)
    assert(frame.events.PLAYER_LOGIN, "waits for login")
    frame.handler(frame, "PLAYER_LOGIN")
end

-- Alone: nothing is said.
load("QuestieAzeroth")
assert(#printed == 0 and #popups == 0, "no other Questie, no message")

-- The old folder left enabled.
addons["Questie-335"] = {enabled = 1, loadable = 1}
load("QuestieAzeroth")
assert(printed[1] and printed[1]:find("Questie-335 are both enabled", 1, true), tostring(printed[1]))
assert(popups[1] == "QUESTIEAZEROTH_OTHER_QUESTIE", "a popup too")

-- Disabled in the AddOns list: fine.
addons["Questie-335"] = {enabled = nil, loadable = 1}
load("QuestieAzeroth")
assert(#printed == 0, "a disabled Questie-335 is no problem")

-- Another Questie.
addons["Questie"] = {enabled = 1, loadable = 1}
load("QuestieAzeroth")
assert(printed[1] and printed[1]:find("QuestieAzeroth and Questie are", 1, true), tostring(printed[1]))

print("PASS: another Questie enabled next to QuestieAzeroth is named at login")
