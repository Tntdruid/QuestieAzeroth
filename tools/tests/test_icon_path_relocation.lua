-- Run from the addon root with Lua 5.1 or 5.2+.
-- The profile keeps the icon paths chosen in the options (ICON_SLAY and the like) with the addon's folder in them.
-- After the folder was renamed from Questie-335 to QuestieAzeroth they led nowhere, and the world map showed only the
-- glow under each objective. A saved path into another Questie folder's Icons is moved to this folder's.
-- Only the function, from QuestieLib.lua: the whole module needs most of Questie loaded.
local file = assert(io.open("Modules/Libs/QuestieLib.lua", "r"))
local source = file:read("*a")
file:close()
local body = assert(source:match("\n(function QuestieLib%.RelocateIconPath.-\nend)\r?\n"), "RelocateIconPath in QuestieLib.lua")
QuestieLib = {AddonPath = "Interface\\Addons\\QuestieAzeroth\\"}
assert((loadstring or load)(body))()

local function equal(actual, expected, label)
    assert(actual == expected, label .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end
equal(QuestieLib.RelocateIconPath("Interface\\Addons\\Questie-335\\Icons\\slay.blp"),
    "Interface\\Addons\\QuestieAzeroth\\Icons\\slay.blp", "the old folder's icon")
equal(QuestieLib.RelocateIconPath("Interface\\AddOns\\Questie\\Icons\\loot.blp"),
    "Interface\\Addons\\QuestieAzeroth\\Icons\\loot.blp", "another Questie folder, any case")
equal(QuestieLib.RelocateIconPath("Interface\\Addons\\QuestieAzeroth\\Icons\\object.blp"),
    "Interface\\Addons\\QuestieAzeroth\\Icons\\object.blp", "already this folder")
equal(QuestieLib.RelocateIconPath("Interface\\Icons\\INV_Misc_Bag_07"), "Interface\\Icons\\INV_Misc_Bag_07",
    "a game icon is kept")
equal(QuestieLib.RelocateIconPath("Interface\\AddOns\\OtherAddon\\Icons\\x.blp"),
    "Interface\\AddOns\\OtherAddon\\Icons\\x.blp", "another addon's icon is kept")
equal(QuestieLib.RelocateIconPath(nil), nil, "no path")

-- Questie:SetIcons rewrites the profile with it.
local questieSource = assert(io.open("Questie.lua", "r")):read("*a")
assert(questieSource:find("QuestieLib.RelocateIconPath(path)", 1, true), "SetIcons relocates the saved paths")
print("PASS: icon paths saved for the old Questie-335 folder point at QuestieAzeroth")
