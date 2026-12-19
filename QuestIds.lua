-- Whatnot: quest numbers for entries that are finished by completing one quest.
-- Quest ids from ForeverDB.net (https://foreverdb.net), build 1.60.1.71346, credit required (GPL-3.0 section 7(b)).
-- The game keeps a finished flag for every quest number, so these entries tick themselves even for quests done before Whatnot was installed.
local ADDON_NAME, ns = ...
local QID = {
    ["secret:silverofthewaves"] = 86614,   -- Silver of the Waves
    ["secret:earlyrelicsdruidandshaman"] = 94411,   -- Early relics (Druid and Shaman)
    ["secret:dawnwaker2nightwatchmanstorch"] = 98372,   -- Dawn Waker 2: Night Watchman's Torch
    ["perk:whirlwindweaponwarrior"] = 1792,   -- Whirlwind Weapon (Warrior, level 30 chain)
    ["bagq:bookbag"] = 91775,   -- Book Bag (6 slots)
    ["bagq:canvaslatchbag"] = 97277,   -- Canvas Latchbag (6 slots)
    ["bagq:softsabersack"] = 87288,   -- Soft Saber Sack (6 slots)
    ["bagq:collectingbasket"] = 86784,   -- Collecting Basket (6 slots)
    ["bagq:handmadeleatherbag"] = 791,   -- Handmade Leather Bag (6 slots)
    ["bagq:scorchedleatherpouch"] = 95805,   -- Scorched Leather Pouch (6 slots)
    ["bagq:simpleleathersatchel"] = 92515,   -- Simple Leather Satchel (6 slots)
    ["bagq:oldblanchysfeedpouch"] = 151,   -- Old Blanchy's Feed Pouch (8 slots)
    ["bagq:wizbangsgunnysack"] = 1003,   -- Wizbang's Gunnysack (8 slots)
    ["bagq:scuffedshippingcrate"] = 97253,   -- Scuffed Shipping Crate (8 slots)
    ["bagq:oldmoneybag"] = 896,   -- Old Moneybag (6 slots)
    ["bagq:shipwrightssatchel"] = 97926,   -- Shipwright's Satchel (6 slots)
    ["bagq:oozecoveredbag"] = 470,   -- Ooze-covered Bag (10 slots)
    ["bagq:deviatehidepack"] = 1486,   -- Deviate Hide Pack (10 slots)
    ["bagq:banethilquiver"] = 99053,   -- Ban'ethil Quiver (10 slots)
    ["bagq:jewelrybox"] = 1221,   -- Jewelry Box (6 slots)
    ["bagq:spidersilkpouch"] = 96260,   -- Spidersilk Pouch (12 slots)
    ["bagq:demonhidesack"] = 3628,   -- Demon Hide Sack (16 slots)
    ["bagq:redbag"] = 84135,   -- Red Bag (16 slots)
    ["bagq:hyjalpostalsatchel"] = 93269,   -- Hyjal Postal Satchel (18 slots)
    ["bagq:matriarchquiver"] = 96109,   -- Matriarch Quiver (14 slots)
}
for _, e in ipairs(ns.Entries or {}) do
    if not e.qid and QID[e.key] then e.qid = QID[e.key] end
end
