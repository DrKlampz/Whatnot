local ADDON_NAME, ns = ...
-- Customization (see Look.lua). Opens from the minimap button (Alt-click) or /whatnot options.
if not ns.WinLook then return end


-- plain explanations shown when you hover a row (the row's label is the key)
local TIPS = {
    ["Show the tracker"] = "The small on-screen list of everything you are tracking, with the distance to each.",
    ["Things shown in the tracker"] = "How many lines the tracker shows at most.",
    ["Order"] = "Nearest first, or in the guide's order.",
    ["Show the steps still to come under the Sleeping Bag"] = "Lists the later steps of the Cozy Sleeping Bag chain under the current one.",
    ["Show travel advice (zeppelin, boat, flight master)"] = "Tells you which zeppelin, boat or flight path gets you there when it is on another continent or island.",
    ["Show distance in yards"] = "Adds how far away each line is.",
    ["Show the progress bars (solid = done, lighter = in hand, like rested XP)"] = "Bars under the tracker showing how much of each kind you have finished and how much you are holding.",
    ["Hide the tracker while nothing is pursued"] = "The tracker disappears when you are not tracking anything.",
    ["Hide the tracker while the world map is open"] = "Keeps the tracker out of the way of the world map.",
    ["Progress bar: finished"] = "The color of the finished part of a progress bar.",
    ["Progress bar: in hand but not handed in"] = "The color of the part you hold but have not handed in yet.",
    ["Pins on the world map"] = "Shows markers on the world map for the things you are after.",
    ["Pins on the minimap"] = "Shows markers on the minimap for the things you are after.",
    ["Which pins"] = "Only what you track, everything you are missing in this zone, or everything you are missing anywhere.",
    ["World map pin size"] = "How big the world map markers are.",
    ["Minimap pin size"] = "How big the minimap markers are.",
    ["Put names under world map pins"] = "Writes the name under each marker on the world map.",
    ["Pins past the minimap edge stay on the rim as direction markers"] = "A marker that is off the minimap sits on its edge and points the way.",
    ["Pulse the glow on the active target"] = "The marker for your current target gently pulses so it is easy to spot.",
    ["Active target color"] = "The color of your current target's marker.",
    ["Pin tint (white = none)"] = "Tints every marker. White leaves them as they are.",
    ["Pick the nearest pursued thing automatically"] = "Makes the closest thing you are tracking your current target as you move.",
    ["Point the waypoint arrow at the active target"] = "Sets your map arrow to your current target.",
    ["Waypoint type"] = "Which arrow to point at your target.",
    ["Start on"] = "What the list shows when you open it.",
    ["Sort by"] = "The order of the list.",
    ["Rows shown"] = "How many rows the list window shows at once.",
    ["Show things for"] = "Only things your faction can do, or both factions.",
    ["Hide things well above my level"] = "Leaves out things far above your level.",
    ["...how many levels above counts as well above"] = "How many levels above you counts as too high.",
    ["Hide what I have finished"] = "Leaves out everything you have finished.",
    ["Only this zone"] = "Shows only what is in the zone you are in.",
    ["Show coordinates"] = "Adds the map coordinates to each entry.",
    ["Show the hints (where to look, what to click)"] = "Adds the short how-to lines to tooltips.",
    ["Show the minimap button"] = "Shows or hides the button on your minimap.",
    ["Chat line when I pick something up or finish a step"] = "Prints a line in chat when you pick something up or finish a step.",
    ["Chat line when I enter a zone with things I pursue"] = "Prints a line in chat when you enter a zone that has things you track.",
    ["Small sound when a step is finished"] = "Plays a short sound when a step is finished.",
    ["Remind me about books in my bags when I meet a librarian"] = "Reminds you of books in your bags when you stand near a librarian.",
    ["Tell me when a library book I do not have is close by"] = "Warns you when a library book you are missing is close.",
    ["Warn about"] = "Which books count for the close-by warning.",
    ["Warn me within"] = "How close something must be before you are warned.",
    ["Also show it in the middle of the screen"] = "Shows the warning in the middle of the screen as well as in chat.",
    ["Point the waypoint at it when it is close"] = "Points your arrow at the close-by thing.",
}

local function Options()
    local L = ns.WinLook
    local db = function() return ns.db end
    local mmdb = function() return ns.db.minimap end
    local function live() if ns.Pins then ns.Pins.Refresh() end if ns.UI then ns.UI.Refresh() end end
    local function relayout() if ns.UI then ns.UI.ApplyLook() ns.UI.Refresh() end end
    local catChoices = {}
    for _, c in ipairs(ns.UI.CATS) do catChoices[#catChoices + 1] = { c.id, c.name } end
    return { sections = {
        { id = "tracker", title = "Tracker (live steps and distance)", open = true, rows = {
            L.Kon("Show the tracker", db, "tracker", live),
            L.Slider("Things shown in the tracker", db, "trackerRows", 1, 10, 1, nil, live),
            L.Choice("Order", db, "trackerOrder", { { "distance", "Nearest first" }, { "list", "Guide order" } }, live),
            L.Kon("Show the steps still to come under the Sleeping Bag", db, "trackerSteps", live),
            L.Kon("Show travel advice (zeppelin, boat, flight master)", db, "trackerTravel", live),
            L.Kon("Show distance in yards", db, "trackerDistance", live),
            L.Kon("Show the progress bars (solid = done, lighter = in hand, like rested XP)", db, "trackerBar", live),
            L.Kon("Hide the tracker while nothing is pursued", db, "trackerHideEmpty", live),
            L.Kon("Hide the tracker while the world map is open", db, "trackerHideOnMap", live),
            L.Color("Progress bar: finished", db, "barColor", { 0.58, 0.1, 0.62 }, live),
            L.Color("Progress bar: in hand but not handed in", db, "restColor", { 0.1, 0.45, 0.95 }, live),
            L.Note("Click a tracker line to make it the active target. Right-click stops tracking it. The tracker's own look is in the Tracker tab."),
        } },
        { id = "pins", title = "Map and minimap pins", open = true, rows = {
            L.Kon("Pins on the world map", db, "worldPins", live),
            L.Kon("Pins on the minimap", db, "miniPins", live),
            L.Choice("Which pins", db, "pinScope", { { "pursued", "Only what I pursue" }, { "zone", "Everything missing in this zone" }, { "all", "Everything missing, everywhere" } }, live),
            L.Slider("World map pin size", db, "pinSize", 12, 48, 1, nil, live),
            L.Slider("Minimap pin size", db, "miniPinSize", 8, 32, 1, nil, live),
            L.Kon("Put names under world map pins", db, "pinLabels", live),
            L.Kon("Pins past the minimap edge stay on the rim as direction markers", db, "edgePins", live),
            L.Kon("Pulse the glow on the active target", db, "pinPulse", live),
            L.Color("Active target color", db, "activeColor", { 1, 0.82, 0.1 }, live),
            L.Color("Pin tint (white = none)", db, "pinColor", { 1, 1, 1 }, live),
        } },
        { id = "target", title = "Active target and waypoint", rows = {
            L.Kon("Pick the nearest pursued thing automatically", db, "autoNearest", live),
            L.Kon("Point the waypoint arrow at the active target", db, "autoWaypoint", live),
            L.Choice("Waypoint type", db, "waypoint", { { "blizzard", "Game waypoint arrow" }, { "none", "None" } }),
            L.Note("Without the automatic pick, click a line in the list or tracker to choose the active target."),
        } },
        { id = "list", title = "List", rows = {
            L.Choice("Start on", db, "cat", catChoices, live),
            L.Choice("Sort by", db, "sort", { { "list", "Guide order" }, { "zone", "This zone first" }, { "level", "Level" }, { "distance", "Nearest first" } }, live),
            L.Slider("Rows shown", db, "listRows", 5, 24, 1, nil, relayout),
            L.Choice("Show things for", db, "factionFilter", { { "mine", "My faction only" }, { "all", "Both factions" } }, live),
            L.Koff("Hide things well above my level", db, "hideTooHigh", live),
            L.Slider("...how many levels above counts as well above", db, "levelGap", 1, 30, 1, nil, live),
            L.Koff("Hide what I have finished", db, "hideDone", live),
            L.Koff("Only this zone", db, "thisZoneOnly", live),
            L.Kon("Show coordinates", db, "showCoords", live),
            L.Kon("Show the hints (where to look, what to click)", db, "showHints", live),
            L.Kon("Show the minimap button", mmdb, "show", function() if ns.UI then ns.UI.UpdateMinimap() end end),
        } },
        { id = "notices", title = "Notices", rows = {
            L.Kon("Chat line when I pick something up or finish a step", db, "noticePickup"),
            L.Kon("Chat line when I enter a zone with things I pursue", db, "noticeZone"),
            L.Kon("Small sound when a step is finished", db, "noticeSound"),
            L.Kon("Remind me about books in my bags when I meet a librarian", db, "noticeLibrarian"),
            L.Kon("Tell me when a library book I do not have is close by", db, "nearby"),
            L.Choice("Warn about", db, "nearbyWhat", { { "all", "Every book I am missing" }, { "tracked", "Only books I track" } }),
            L.Choice("Warn me within", db, "nearbyRange", { { 40, "40 yards" }, { 80, "80 yards" }, { 120, "120 yards" }, { 200, "200 yards" }, { 350, "350 yards" } }),
            L.Kon("Also show it in the middle of the screen", db, "nearbyScreen"),
            L.Koff("Point the waypoint at it when it is close", db, "nearbyWaypoint"),
            L.Note("Books and items are noticed in your bags, quest steps from your quest log, pets from your companion list. Anything can also be ticked by hand."),
        } },
    } }
end

ns.WinLook.Setup({
    options = Options,
    tips = TIPS,
    title = "Whatnot",
    slash = "whatnotlook",
    media = "Interface\\AddOns\\Whatnot\\Media\\",
    db = function() return WhatnotDB end,
    windows = {
        { id = "main", name = "List window", global = "WhatnotFrame", strip = "backdrop", defaultOn = true, title = function(f) return f.titleFS end },
        { id = "tracker", name = "Tracker", global = "WhatnotTracker", strip = "backdrop", defaultOn = true, title = function(f) return f.titleFS end },
    },
})
