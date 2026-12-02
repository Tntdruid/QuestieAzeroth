-- QuestieAzeroth was called Questie-335 until it got a folder name of its own. An old Questie-335 folder, or another
-- Questie-335 or Questie, left enabled next to it loads the same globals twice and breaks both. Loaded first, with no
-- dependencies, this file finds such an addon and says which one to disable or delete, at login.
local ownName = ...
local OTHER_QUESTIES = {"Questie-335", "Questie"}

local function findOtherQuestie()
    if not GetAddOnInfo then
        return nil
    end
    for _, name in ipairs(OTHER_QUESTIES) do
        if name ~= ownName then
            local found, _, _, enabled, loadable = GetAddOnInfo(name)
            if found and enabled and loadable then
                return found
            end
        end
    end
    return nil
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    local other = findOtherQuestie()
    if not other then
        return
    end
    local text = "QuestieAzeroth and " .. other .. " are both enabled. They cannot run together: disable " .. other
        .. " in the AddOns list, or delete its folder if it is the old QuestieAzeroth (Questie-335)."
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffff0000QuestieAzeroth:|r " .. text)
    end
    if StaticPopupDialogs and StaticPopup_Show then
        StaticPopupDialogs["QUESTIEAZEROTH_OTHER_QUESTIE"] = {
            text = "|cffff0000QuestieAzeroth|r\n" .. text,
            button1 = OKAY or "OK",
            whileDead = true,
            timeout = 0,
        }
        StaticPopup_Show("QUESTIEAZEROTH_OTHER_QUESTIE")
    end
end)
