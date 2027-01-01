-- Whatnot: the list of things to collect. Coordinates and details come from community guides
-- (Warcraft Tavern, LFCarry, wowclassicforever.info, Icy Veins) and can be a little off. Anything can be ticked by hand.
local ADDON_NAME, ns = ...

local Z = {   -- zone key = { display name, uiMapID }
    elwynn = { "Elwynn Forest", 1429 }, ironforge = { "Ironforge", 1455 }, tirisfal = { "Tirisfal Glades", 1420 },
    silverpine = { "Silverpine Forest", 1421 }, lochmodan = { "Loch Modan", 1432 }, westfall = { "Westfall", 1436 },
    duskwood = { "Duskwood", 1431 }, wetlands = { "Wetlands", 1437 }, alterac = { "Alterac Mountains", 1416 },
    arathi = { "Arathi Highlands", 1417 }, stv = { "Stranglethorn Vale", 1434 }, badlands = { "Badlands", 1418 },
    swamp = { "Swamp of Sorrows", 1435 }, hinterlands = { "The Hinterlands", 1425 }, searing = { "Searing Gorge", 1427 },
    blasted = { "Blasted Lands", 1419 }, burning = { "Burning Steppes", 1428 }, wpl = { "Western Plaguelands", 1422 },
    epl = { "Eastern Plaguelands", 1423 }, orgrimmar = { "Orgrimmar", 1454 }, darkshore = { "Darkshore", 1439 },
    barrens = { "The Barrens", 1413 }, stonetalon = { "Stonetalon Mountains", 1442 }, needles = { "Thousand Needles", 1441 },
    desolace = { "Desolace", 1443 }, dustwallow = { "Dustwallow Marsh", 1445 }, tanaris = { "Tanaris", 1446 },
    azshara = { "Azshara", 1447 }, ashenvale = { "Ashenvale", 1440 }, felwood = { "Felwood", 1448 }, winterspring = { "Winterspring", 1452 },
    stormwind = { "Stormwind City", 1453 }, undercity = { "Undercity", 1458 }, thunderbluff = { "Thunder Bluff", 1456 },
    darnassus = { "Darnassus", 1457 }, dunmorogh = { "Dun Morogh", 1426 }, feralas = { "Feralas", 1444 },
    hillsbrad = { "Hillsbrad Foothills", 1424 }, redridge = { "Redridge Mountains", 1433 },
    zephras = { "Zephras Isle", nil }, brm = { "Blackrock Mountain", nil },
    teldrassil = { "Teldrassil", 1438 }, durotar = { "Durotar", 1411 }, mulgore = { "Mulgore", 1412 },
    hyjal = { "Mount Hyjal", nil }, silithus = { "Silithus", nil }, riverglades = { "Riverglades", nil },
}
ns.ZONES = Z

ns.CATS = {
    { id = "book",   name = "Library books" },
    { id = "bag",    name = "Cozy Sleeping Bag" },
    { id = "pet",    name = "Companion pets" },
    { id = "mount",  name = "Mounts" },
    { id = "secret", name = "Secrets and extras" },
    { id = "bagq",   name = "Bags and storage" },
    { id = "perk",   name = "Gear and perks" },
    { id = "toy",    name = "Toys and disguises" },
    { id = "prof",   name = "Professions and unlocks" },
    { id = "custom", name = "My own list" },
}

local E = {}
ns.Entries = E

-- the cheapest vendor for an item that sells to your side ("A", "H" or both), from PriceData.lua
function ns.VendorFor(item, side)
    local list = ns.VendorPrices and ns.VendorPrices[item]
    if not list then return nil end
    local best
    for _, v in ipairs(list) do
        if v[6] == "" or side == nil or side == "" or v[6] == side then
            if not best or v[1] < best[1] then best = v end
        end
    end
    return best
end

local function slug(s) return (s:lower():gsub("[^%w]+", "")) end
local function add(t)
    local z = t.zone and Z[t.zone]
    if z then t.zoneName = z[1] t.map = t.map or z[2] end
    t.key = t.key or (t.cat .. ":" .. slug(t.name))
    E[#E + 1] = t
end

---------------------------------------------------------------------------
-- Library books (turn them in to Garion Wendell in Stormwind or Owen Thadd in Undercity)
---------------------------------------------------------------------------
ns.LIBRARIANS = {
    ["Garion Wendell"] = "Stormwind City, Mage Quarter, top of the tower in the Wizard's Sanctum (49.0, 86.3)",
    ["Owen Thadd"] = "Undercity, inner Magic Quarter (74.0, 32.5)",
}
ns.LIBRARIAN_POINTS = {
    A = { zone = "stormwind", x = 49.0, y = 86.3, name = "Garion Wendell (Stormwind library)" },
    H = { zone = "undercity", x = 74.0, y = 32.5, name = "Owen Thadd (Undercity library)" },
}
-- cumulative books needed, the character level, and the rewards you choose from
ns.MILESTONES = {
    { books = 10, lvl = 1,  quest = "Friend of the Library", rewards = "Scholarly Pendant or Erudite's Amulet" },
    { books = 20, lvl = 20, quest = "Greater Friend of the Library", rewards = "Field Researcher's Loop or Philanthropist's Ring" },
    { books = 25, lvl = 30, quest = "Greater Friend of the Library", rewards = "Truthseeker's Bow (needs level 40), Crest of Elucidation or Researcher's Night Light" },
    { books = 35, lvl = 50, quest = "Greater Friend of the Library", rewards = "Antique Bulwark, Artifact Seeker's Pendant or Museum Keeper's Chain" },
}

local function Book(zone, place, x, y, lvl, fac, name, hint, key)
    add({ cat = "book", zone = zone, x = x, y = y, lvl = lvl, fac = fac, name = name, place = place, note = hint, item = name, quest = { name, (name:gsub("^[Tt]he%s+", "")) }, key = key })
end
Book("elwynn", "Tower of Azora, top floor", 65.4, 70.1, 1, "A", "Archmage Theocritus' Research Journal")
Book("ironforge", "Hall of Explorers, library table", 75.7, 10.5, 1, "A", "Archmage Antonidas: The Unabridged Autobiography")
Book("tirisfal", "Brill, alchemy building", 59.4, 52.3, 1, "H", "The Apothecary's Metaphysical Primer")
Book("silverpine", "The Sepulcher, in a tomb next to Sebastian Meloche", 43.4, 41.2, 10, "H", "Ataeric: On Arcane Curiosities", "Some guides list it; one says it has not been confirmed in Forever yet.")
Book("silverpine", "Ambermill town hall, bookshelf", 63.5, 63.1, 10, "H", "The Dalaran Digest, Vol. 23")
Book("lochmodan", "Thelsamar inn", 35.6, 48.9, 10, "A", "Rumi of Gnomeregan: The Collected Works", "The same book is also at Sentinel Hill. You can only take one copy.", "book:rumi")
Book("lochmodan", "Mo'grosh Stronghold, left branch of the ogre cave", 77.5, 14.1, 10, "A", "Runes of the Sorcerer-Kings")
Book("westfall", "Moonbrook, house near the Deadmines", 45.4, 70.5, 10, "A", "Bewitchments and Glamours")
Book("westfall", "Sentinel Hill inn", 52.7, 53.8, 10, "A", "Rumi of Gnomeregan: The Collected Works", "The same book is also at Thelsamar. You can only take one copy.", "book:rumi")
Book("duskwood", "Raven Hill Cemetery, bottom of the stairs in the west crypt", 16.7, 28.5, 18, nil, "Crimes Against Anatomy")
Book("wetlands", "Whelgar's Excavation Site, lower pit", 33.6, 47.9, 20, nil, "Goaz Scrolls")
Book("alterac", "Gallows' Corner, behind crates in the first ogre tower", 48.4, 57.5, 30, nil, "Defensive Magics 101")
Book("arathi", "Witherbark Village, eastern hut", 73.6, 65.2, 30, nil, "A Web of Lies: Debunking Myths and Legends")
Book("stv", "Mistvale Valley, table outside Crystalvein Mine", 41.3, 50.9, 30, nil, "Basilisks: Should Petrification be Feared?")
Book("badlands", "Hilltop crypt east of Hammertoe's Digsite", 56.7, 39.7, 35, nil, "Mummies: A Guide to the Unsavory Undead")
Book("feralas", "South of Jademir Lake, open ground", 50.6, 15.7, 40, nil, "The Liminal and the Arcane", "Players report no library hand-in quest for this one, so it may not count toward the 40.")
Book("swamp", "Fallow Sanctuary (needs a Rusted Cage Key from nearby Lost Ones)", 61.0, 22.0, 35, nil, "A Luddite's Guide to Caring for Your Demonic Pet", "Unverified: players report no hand-in quest for this one and the spot is not confirmed.")
Book("swamp", "Temple of Atal'Hakkar, upper terrace", 70.2, 51.9, 35, nil, "Sanguine Sorcery")
Book("hinterlands", "Shadra'Alor, troll altar compound", 35.8, 72.5, 40, nil, "Venomous Journeys")
Book("searing", "The Cauldron, Dark Iron work area", 38.1, 49.8, 43, nil, "A Mind of Metal")
Book("blasted", "Road rubble, no named place", 55.3, 32.2, 47, nil, "Conjurer's Codex")
Book("brm", "Inside Blackrock Mountain, central altar vault (29.1, 28.9)", nil, nil, 50, nil, "Stonewrought Design")
Book("brm", "Inside Blackrock Mountain, platform past Lothos Riftwaker (48.4, 63.6)", nil, nil, 50, nil, "Magma or Lava?")
Book("wpl", "Caer Darrow, upstairs near Scholomance", 69.2, 72.3, 50, nil, "Necromancy 101")
Book("wpl", "Felstone Field, second floor of the farmhouse", 38.3, 54.6, 50, nil, "Undead Potatoes")
Book("epl", "Light's Hope Chapel", 71.8, 48.2, 53, nil, "A Study of the Light")
Book("epl", "Stratholme gate", 26.6, 14.5, 53, nil, "Scourge: Undead Menace or Misunderstood?")
Book("epl", "Blackwood Lake, lake house", 47.3, 42.3, 53, nil, "The Knight and the Lady")
Book("orgrimmar", "Valley of Spirits, mural at Darkbriar Lodge", 38.6, 78.4, 1, "H", "The Lessons of Ta'zo")
Book("darkshore", "Ruins of Mathystra, stone stairs", 59.6, 22.2, 10, "A", "Nar'thalas Almanac, Vol. 74")
Book("barrens", "The Sludge Fen, control room atop the Venture Co. rig", 56.3, 8.8, 10, "H", "Arcanic Systems Manual")
Book("barrens", "Ratchet, upstairs in the engineering house", 62.7, 36.3, 10, nil, "Baxtan: On Destructive Magics")
Book("barrens", "Cavern of Mists, back chamber near Wailing Caverns", 46.0, 36.4, 10, "H", "Secrets of the Dreamers", "Some guides also give a second spot at (52.8, 54.7), if the first is empty.")
Book("stonetalon", "Grimtotem Post, barrel in a tent", 74.4, 85.7, 15, nil, "Fury of the Land")
Book("needles", "Darkcloud Pinnacle, largest hut", 34.4, 40.0, 25, nil, "Geomancy: The Stone-Cold Truth")
Book("desolace", "Thunder Axe Fortress, bench in the main hall", 55.1, 26.2, 30, nil, "Demons and You")
Book("dustwallow", "North of Witch Hill, east edge of the murloc camp", 57.1, 20.8, 35, nil, "RwlRwlRwlRwl!")
Book("tanaris", "Lost Rigger Cove, bookshelf in the pirate building", 72.6, 47.5, 40, nil, "Legends of the Tidesages")
Book("azshara", "Haldarr Encampment, satyr ruins", 20.4, 62.3, 48, nil, "Everyday Etiquette")
Book("felwood", "Timbermaw Hold, beside the bridge in the tunnel", 65.1, 3.2, 48, nil, "Northern Kalimdor: A Comprehensive Guide")
Book("winterspring", "Everlook, shelf behind the alchemy vendor", 60.4, 37.4, 53, nil, "Ka-Boom!")

---------------------------------------------------------------------------
-- Cozy Sleeping Bag (a chain of world clicks, no quest giver)
---------------------------------------------------------------------------
local BAGNOTE = "Level 14 or higher. Horde players report level 20 to 30 is safer because of the level 30 guards at the dam."
local function Step(zone, place, x, y, name, hint, fac, key, quest, extra)
    local t = { cat = "bag", zone = zone, x = x, y = y, lvl = 14, fac = fac, name = name, place = place, note = hint, quest = quest or name, key = key }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
Step("westfall", "Alexston Farmstead, wrecked cart. Click the Burned-Out Remains.", 37.1, 50.1, "1. ...and that note you found", BAGNOTE, "A", "bag:1", "...and that note you found", { qid = 79008 })
Step("barrens", "Burnt tower south of Camp Taurajo. Click the Burned-Out Remains.", 46.1, 74.3, "1. ...and that note you found", BAGNOTE, "H", "bag:1", "...and that note you found", { qid = 79007 })
Step("barrens", "Burnt tower south of Camp Taurajo. Click the Nailed Plank by the rubble, hand in the note and take Stepping Stones.", 46.1, 74.3, "2. Hand in the note", "Alliance: the note from Westfall sends you here. Hand it in, then go to Stonetalon.", "A", "bag:2", "Hand in the note")
Step("westfall", "Alexston Farmstead, wrecked cart. Click the Nailed Plank, hand in the note and take Stepping Stones.", 37.1, 50.1, "2. Hand in the note", "Horde: the note from the Barrens sends you here. Hand it in, then go to Stonetalon.", "H", "bag:2", "Hand in the note")
Step("stonetalon", "Abandoned camp northeast of Sun Rock Retreat. Click the Pocket Litter on the box.", 40.7, 52.4, "3. Stepping Stones", "Gives an Old Toolbox (12-slot bag). The optional quest Rekindle uses the Flint and Wood.", nil, "bag:3", "Stepping Stones", { qid = 79192 })
Step("stonetalon", "Jump from the hill north of the camp onto the Mound of Dirt.", 39.6, 49.8, "4. Scramble", nil, nil, "bag:4", "Scramble", { qid = 79980 })
Step("lochmodan", "Stonewrought Dam: drop onto the carved dwarf heads. The Eagle Figurine is on the easternmost one.", 49.4, 12.9, "5. Wet Job", "Alliance guards and tunnels here are level 30. Horde can reach Loch Modan through Arathi and Thandol Span.", nil, "bag:5", "Wet Job", { qid = 79974 })
Step("hillsbrad", "Thoradin's Wall, Hillsbrad side: use the cart, climb in and look right for the hanging Messenger Bag.", 87.4, 49.6, "6. Eagle's Fist", "Some guides place this room on the Arathi Highlands side of Thoradin's Wall. If the Hillsbrad side has nothing, check the other end.", nil, "bag:6", "Eagle's Fist", { qid = 79975 })
Step("hillsbrad", "Open the Hastily Rolled-Up Satchel below the Messenger Bag to get the Cozy Sleeping Bag.", 87.4, 49.6, "7. This Must Be The Place", "Reward: Cozy Sleeping Bag (resting in it gives +1% XP per minute, up to +3%) and Student Fodder. Since Nov 17 you can place it in more spots, but not while mounted.", nil, "bag:7", "This Must Be The Place", { item = "Cozy Sleeping Bag", qid = 79976 })

---------------------------------------------------------------------------
-- Companion pets (the ones with a known source) and the hidden ones
---------------------------------------------------------------------------
local function Pet(name, src, fac, zone, x, y, key, extra)
    local t = { cat = "pet", name = name, note = src, fac = fac, zone = zone, x = x, y = y, pet = name, key = key }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
for _, p in ipairs({ "Bombay", "Cornish Rex", "Orange Tabby", "Silver Tabby" }) do
    Pet(p, "Sold by Donni Anthania, Elwynn Forest.", "A", "elwynn")
end
Pet("White Kitten", "Sold by Xaphod Bizznox in Stonetalon Mountains (71.4, 99.4) for 60 silver, limited stock of one. Lil Timmy in Stormwind City may also sell it (not confirmed).", nil, "stonetalon", 71.4, 99.4)
Pet("Cockatiel", "Sold by Narkk, Stranglethorn Vale.", nil, "stv")
Pet("Senegal", "Sold by Narkk, Stranglethorn Vale.", nil, "stv")
Pet("Ancona Chicken", "Sold by Magus Tirth, Thousand Needles.", nil, "needles")
Pet("Cockroach", "Sold by Jeremiah Payson, Undercity.", "H", "undercity")
Pet("Wood Frog", "Sold by Flik, Thunder Bluff.", nil, "thunderbluff")
Pet("Tree Frog", "Sold by Flik, Thunder Bluff.", nil, "thunderbluff")
Pet("Hawk Owl", "Sold by Shylenai, Darnassus.", "A", "darnassus")
Pet("Great Horned Owl", "Sold by Shylenai, Darnassus.", "A", "darnassus")
Pet("Brown Prairie Dog", "Sold by Halpa, Thunder Bluff.", "H", "thunderbluff")
Pet("Snowshoe Rabbit", "Sold by Yarlyn Amberstill, Dun Morogh.", "A", "dunmorogh")
Pet("Black Kingsnake", "Sold by Xan'tish, Orgrimmar.", "H", "orgrimmar")
Pet("Brown Snake", "Sold by Xan'tish, Orgrimmar.", "H", "orgrimmar")
Pet("Crimson Snake", "Sold by Xan'tish, Orgrimmar.", "H", "orgrimmar")
Pet("Black Tabby", "Drops from Dalaran Spellscribes in Silverpine Forest (about 15%).", nil, "silverpine")
Pet("Siamese", "Drops from Cookie in the Deadmines (about 10%).", nil)
Pet("Green Wing Macaw", "Drops from Defias Pirates in the Deadmines (about 3%).", nil)
Pet("Sprite Darter Hatchling", "Quest 'Becoming a Parent' in Feralas.", "A", "feralas")
Pet("Worg Pup", "Quest 'Kibler's Exotic Pets' in Blackrock Spire.", nil)
Pet("Smolderweb Hatchling", "Quest 'En-Ay-Es-Tee-Why' in Blackrock Spire.", nil)
Pet("Mechanical Chicken", "Quest 'An OOX of Your Own' in Booty Bay.", nil)
Pet("Speedy", "Quest 'A Warden of the Alliance' or 'A Warden of the Horde'.", nil)
Pet("Mr. Wiggles", "Quest 'A Warden of the Alliance' or 'A Warden of the Horde'.", nil)
Pet("Whiskers the Rat", "Quest 'A Warden of the Alliance' or 'A Warden of the Horde'.", nil)
Pet("Spirit of Summer", "Quest 'A Light in Dark Places' in Orgrimmar.", "H", "orgrimmar")
for _, p in ipairs({ "Mechanical Squirrel", "Tiny Walking Bomb", "Lil' Smoky", "Lifelike Toad", "Tranquil Mechanical Yeti" }) do
    Pet(p, "Made by an Engineer.", nil)
end
Pet("Spectral Bear Cub", "Legacy reward: 25 Legacy points.", nil)
Pet("Musical Gustjumper", "Hidden pet. Zephras Isle (51.5, 72.1): stand by the frogs on the rock and type /sing, then pick up the frog that hops next to you and use it.", nil, "zephras", 51.5, 72.1)
Pet("Excitable Slime", "Hidden pet (Horde). Buy a Nutritious Slime Sludge from Boyle (56.2, 64.6), find the slime in the Undercity canal and /dance at it until it dances back and gives the quest WRIGGLE.", "H", "undercity", 56.2, 64.6, nil, { qid = 97583 })
Pet("Ta'shkal, Escaped Experiment", "Hunter tame on Mount Hyjal. Find the Corrupted Cat Figurine in the fel pools, then use the Lonely Lantern. Reported around Nov 21; check it in game.", nil, "hyjal", nil, nil, nil, { class = "HUNTER", lvl = 58 })
Pet("Shen'dorei Wisp", "Reward for finishing the Dawn Waker secret (Eluvi'tor at Altairus' lair, Zephras Isle). It arrives in your bags shortly after.", nil, "zephras", 58.1, 24.1)
-- vendor, drop and event pets that had been left out
Pet("Arctic Hare", "Rabbit Crate (Arctic), sold by Yarlyn Amberstill at Amberstill Ranch, Dun Morogh, for about 20 silver before reputation discounts.", nil, "dunmorogh")
Pet("Brown Rabbit", "Rabbit Crate (Brown), sold by Yarlyn Amberstill at Amberstill Ranch, Dun Morogh, for about 20 silver before reputation discounts.", nil, "dunmorogh")
Pet("Brown Ground Squirrel", "Brown Ground Squirrel Whistle, sold by Halpa in Thunder Bluff for 50 silver.", "H", "thunderbluff")
Pet("Red Ground Squirrel", "Red Ground Squirrel Whistle, sold by Halpa in Thunder Bluff for 50 silver.", "H", "thunderbluff")
Pet("Eagle Owl", "Sold by Shylenai in Darnassus for 50 silver.", "A", "darnassus")
Pet("Jungle Boa", "Sold by Xan'tish in Orgrimmar for 50 silver. She walks through the city.", "H", "orgrimmar")
Pet("Plagued Cockroach", "Sold by Jeremiah Payson in the Undercity for 50 silver.", "H", "undercity")
Pet("Undercity Cockroach", "Sold by Jeremiah Payson in the Undercity for 50 silver.", "H", "undercity")
Pet("Prairie Wolf Pup", "Prairie Wolf Pup Carrier, sold by Mayhoa Skyhoof in Orgrimmar for 60 silver. She walks the city and has limited stock.", "H", "orgrimmar")
Pet("Shadowgale Squirrel", "Sold by Vayn Moongaze at the entrance to the Nightclaw Druids' cave in Shadowgale Forest, Zephras Isle, for 50 silver. Needs Revered with the Nightclaw Druids.", nil, "zephras")
Pet("Corrupted Kitten", "Rare drop from the Ashen Acolytes at the cultist camp in southern Mount Hyjal.", nil, "hyjal")
Pet("Bronze Whelpling", "Madam Swyndle's rotating Black Market auctions at Powderfuse Port, Riverglades (item: Tiny Bronze Whelpling). Win the auction when it appears.", nil, "riverglades")
Pet("Flowery Lashling", "Madam Swyndle's rotating Black Market auctions at Powderfuse Port, Riverglades (item: Flowery Lashling Bud). Win the auction when it appears.", nil, "riverglades")
Pet("Hippogryph Hatchling", "Madam Swyndle's rotating Black Market auctions at Powderfuse Port, Riverglades. Win the auction when it appears.", nil, "riverglades")
Pet("Wilted Lashling", "Level 45 quest Feeding Time! in Blackmaw Hold: hand it in for a Regurgitated Seed Pod and open it for a chance at the Wilted Lashling Bud. Players report it is the November version of the pet; Frosty Lashling replaced it from December 1.", nil, nil)
Pet("Winter's Little Helper", "Feast of Winter Veil: Red Helper Box from a Gaily Wrapped Present under the tree in Ironforge or Orgrimmar. Presents open from December 25, at level 20.", nil, nil)
Pet("Father Winter's Helper", "Feast of Winter Veil: Green Helper Box from a Gaily Wrapped Present under the tree in Ironforge or Orgrimmar. Presents open from December 25, at level 20.", nil, nil)
Pet("Winter Reindeer", "Feast of Winter Veil: Jingling Bell from a Gaily Wrapped Present under the tree in Ironforge or Orgrimmar. Presents open from December 25, at level 20.", nil, nil)
Pet("Tiny Snowman", "Feast of Winter Veil: Snowman Kit from a Gaily Wrapped Present under the tree in Ironforge or Orgrimmar. Presents open from December 25, at level 20.", nil, nil)
Pet("Peddlefeet", "Love is in the Air: Truesilver Shafted Arrow, a chance from a Pledge or a Gift of Adoration.", nil, nil)
Pet("Jubling", "Darkmoon Faire: complete Spawn of Jubjub from Morja, then wait seven days for the egg (A Jubling's Tiny Home) to hatch.", nil, nil)
Pet("Bitter Baitling", "Stranglethorn Fishing Extravaganza: be among the first 250 players on your ruleset to finish Master Angler for an Extravagant Extravaganza Coin, then trade it to Jang in Booty Bay.", nil, "stv")
Pet("Prairie Chicken", "Hidden pet (Alliance, level 1). Farmer Saldean's farm in Westfall: buy the feed, /chicken at a chicken until it offers the quest CLUCK!, /cheer, hand over the feed and loot the egg.", "A", "westfall", 56.0, 31.2)
Pet("Wild Chicken", "Hidden pet. Mount Hyjal, west side (about 13 to 16, 45 to 56). Gather berries (13.5, 44.3), then the same /chicken chain as the Prairie Chicken. Hyjal Berries can also drop from Hyjal Bears and Deadwood Furbolgs (Dec 17 hotfix).", nil, "hyjal", 13.5, 44.3)
Pet("Weevil K. Neevil", "Quest from Amaryllis Webb, Swamp of Sorrows (about 25, 54). From level 25 (about 35 is easier). You catch three insects in other zones.", nil, "swamp", 25.0, 54.0)
Pet("Minimule", "Buy a Packmule Treat from your faction's supply officer: Tamelyn Aldridge in Redridge Mountains (Alliance) or Gishah in The Barrens (Horde). Needs Revered and 1,500 Merchant's Favor.", nil, nil)
Pet("Condor Hatchling", "Rare drop (a Shaking Egg) from Lord Condar in Loch Modan, in the eastern and southeastern parts.", nil, "lochmodan")
Pet("Tallstrider Hatchling", "Rare drop from the Strider Clutchmother in southern Darkshore.", nil, "darkshore")
Pet("Minfernal", "Rare elite Immolatus in Felwood. A group is recommended.", nil, "felwood")
Pet("Spawn of Grubthor", "Rare drop from Grubthor in Silithus. The pet needs level 50 to use.", nil, "silithus")
Pet("Frosty Lashling", "Blackmaw Hold: the repeatable quest Feeding Time! from the Flesh-Eating Lasher, using Fel-Tainted Flesh from Lagashi Satyrs. The drop rate is not confirmed.", nil, nil)
Pet("Mystmane", "Hunter bear tame on Zephras Isle, level 13. Reported by one guide; check it in game.", nil, "zephras", nil, nil, nil, { class = "HUNTER", lvl = 13 })
Pet("Baby Crocolisk", "Hidden pet (Alliance). Drops from Sewer Beast, a level 50 elite in the Stormwind canals. Needs a group.", "A", "stormwind")

-- more companion pets with known sources (exact drop sources are not listed by the guides, so these say where to look)
Pet("Tiny Crimson Whelp", "Drops from Red Whelps in the Wetlands (item: Tiny Crimson Whelpling).", nil, "wetlands")
Pet("Dark Whelp", "Drops from Searing Whelps, in the Badlands and Dustwallow Marsh (item: Dark Whelpling).", nil, "badlands")
Pet("Tiny Emerald Whelp", "Drops from Dreaming Whelps in the Swamp of Sorrows (item: Tiny Emerald Whelpling).", nil, "swamp")
Pet("Azure Whelp", "Drops in Winterspring. Exact source not listed yet.", nil, "winterspring")
Pet("Disgusting Oozeling", "Drops from oozes in mid to high level zones.", nil, nil)
Pet("Hyacinth Macaw", "Drops in Stranglethorn Vale.", nil, "stv")
Pet("Westfall Chicken", "Westfall and Tirisfal Glades: quests and emote triggers.", nil, "westfall")
Pet("Skybound Breezelet", "Drops on Zephras Isle.", nil, "zephras")
Pet("Zephyr Chick", "Drops on Zephras Isle.", nil, "zephras")
Pet("Rivergling Turtle", "Drops in the Riverglades.", nil, "riverglades")
Pet("Amber Strigid Hatchling", "Drops in the Riverglades.", nil, "riverglades")
Pet("Mossy Pebble-Prowler", "Drops in Shen'Dralas.", nil, nil)
Pet("Feathered Dream-Catcher", "Tailoring: learn the pattern and sew it.", nil, nil)

---------------------------------------------------------------------------
-- Secrets and extras
---------------------------------------------------------------------------
local function Secret(name, note, zone, x, y, extra)
    local t = { cat = "secret", name = name, note = note, zone = zone, x = x, y = y }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
Secret("Silver of the Waves", "Dive to the Discarded Fishing Toolbox (45.6, 43.4), loot the Monogrammed Silver Hair Clip, turn it in to Khara Deepwater (39.5, 39.2). Reward: Repurposed Hair Band.", "lochmodan", 45.6, 43.4, { quest = "Silver of the Waves", item = "Repurposed Hair Band" })
Secret("Early relics (Druid and Shaman)", "Horde only, level 5. Shen'dar Village on Zephras Isle: turn in Welcome to Shen'dar Village, take Meddlesome Mages from Illaya Amberwind. Reward: Idol of Shifting Tides (Druid) or Totem of Charged Flames (Shaman).", "zephras", nil, nil, { fac = "H", quest = "Meddlesome Mages", item = { "Idol of Shifting Tides", "Totem of Charged Flames" } })
-- Dawn Waker: a long secret that starts with a ring on Zephras Isle. Solved on Dec 10; steps follow the Wowhead guide (spots can be a little off)
local DW = "Dawn Waker "
Secret(DW .. "1: Ancient Heirloom (ring)", "Start of the whole secret. Skyborne characters get it from the quest Coming of Age in Thendal Village. Everyone else: loot it from the top floor of a building in Thendal Village (41.7, 23.4). Wear it to see elven spirits and hidden vaults. Boats to the isle leave from north Dalaran and from Mulgore.", "zephras", 41.7, 23.4, { item = "Ancient Heirloom" })
Secret(DW .. "2: Night Watchman's Torch", "Duskwood, both factions. Find a slain Night Watch Guard, take An Unfortunate End and hand it in at once for the torch. The guard moves: try Raven Hill (17.2, 54.4) or Brightwood Grove (66.0, 33.8). The torch burns about 5 minutes and goes out in combat or swimming.", "duskwood", 17.2, 54.4, { quest = "An Unfortunate End", item = "Night Watchman's Torch" })
Secret(DW .. "3: Ancient Hilt", "Zephras Isle. Back of the Ruins of Ban'aethal: light the torch to reveal the Ancient Hilt. The world boss Altairus is close by, so avoid it or wait until it sleeps.", "zephras", 58.1, 24.1, { item = "Ancient Hilt" })
Secret(DW .. "4: Eluvi'ana (the sword)", "Zephras Isle. Give the hilt to Ealaane Nimbuswalker (65.9, 74.4) and keep the hilt. Then find an Ancient Skyborne Blade (reported at 48.9, 72.7, at 50.4, 44.3, at 66.3, 43.2 and at 59.9, 82.2) and bring it back. Reward: Eluvi'ana, a green one-hand sword (item level 15, no stats). You can stop here if you only want the sword.", "zephras", 65.9, 74.4, { item = "Eluvi'ana" })
Secret(DW .. "5: Befouled Water Globe", "Alliance: gather 20 Mathystral Amulet Fragments from naga in north Darkshore, combine them and use the amulet at the Fathom Stone (58.9, 22.6) to summon Baron Marinous (level 21 elite). Turn the globe in to Onu in the Grove of the Ancients (43.6, 76.4), then ask Onu for the Befouled Water Globe. Horde: take Amongst the Ruins from Je'neu Sancrea (11.6, 34.2, Ashenvale), summon Baron Aquanis at the Fathom Stone in Blackfathom Deeps, turn the Strange Water Globe in, then ask for the Befouled Water Globe.", "darkshore", 58.9, 22.6, { lvl = 17, item = "Befouled Water Globe" })
Secret(DW .. "6: Highborne Spirit and Narassin's Tome", "Wear the ring and carry the globe. Speak to the Highborne Spirit at Zoram Strand, Ashenvale (15.7, 19.3). Then kill Athrikus Narassin at the top of the Tower of Althalaxx, Darkshore (56.4, 26.5) for the Azsharan Key, open Narassin's Strongbox for the tome and return it to the spirit. Around level 25 and up.", "darkshore", 56.4, 26.5, { lvl = 25, item = "Narassin's Tome" })
Secret(DW .. "7: Mordent Evenshade", "Evenshade's Overlook (about 35.0, 46.5). Bring the tome, the hilt, Eluvi'ana and the globe. He lists three cleansing materials: talk to him before you gather them. The Befouled Water Globe must also be in your bags for his dialogue to appear.", nil)
Secret(DW .. "8a: Star of Elune", "Shen'dralar Vault, Ruins of Isildien, southern Feralas (58.5, 71.6). Wear the ring. It takes four players, one at each hidden switch, pressing them at the same time: (58.5, 71.0), (57.3, 71.7), (59.7, 72.0) and (61.1, 73.6). Only the ring is needed, not the earlier steps. No solo way is known.", "feralas", 58.5, 71.6, { lvl = 45, item = "Star of Elune" })
Secret(DW .. "8b: Abyssal Mote", "Underwater Abyssal Chest in Azshara (66.0, 54.1). You only need your faction's Azshara chain up to The Name of the Beast (turn in the heads to Lord Arkkoroc), not the whole Azsharite chain. Bring water breathing: looting takes longer than your breath lasts.", "azshara", 66.0, 54.1, { lvl = 45, item = "Abyssal Mote" })
Secret(DW .. "8c: 20 Tears of Anguish", "Frozen Lake Kel'Theril, Winterspring (53.6, 43.2). Kill Anguished and Suffering Highborne (about level 55); talk to Mordent first. Drops are not guaranteed.", "winterspring", 53.6, 43.2, { lvl = 55, item = "Tears of Anguish" })
Secret(DW .. "9: Cleanse the globe (Mount Hyjal)", "Shrine of Coalescence, Mount Hyjal (72.7, 37.2). Use the globe with the Star, the Mote and the tears to make the Cleansed Water Globe, then go back to Mordent Evenshade. Level 60 area.", "hyjal", 72.7, 37.2, { lvl = 60, item = "Cleansed Water Globe" })
Secret(DW .. "10: Prince Tortheldrin (Dire Maul)", "Talk to him once. Then prepare the Arcanum of Binding: buy or gather a Libram of Binding, a Pristine Black Diamond, 2 Large Brilliant Shards and an Arcane Crystal. Get a Crescent Key from Pusillin in Dire Maul East to enter the library in Dire Maul North, and finish Elven Legends there.", nil, nil, nil, { lvl = 60 })
Secret(DW .. "11: Arcanum of Binding", "Dire Maul North: turn in the Libram of Binding quest to Lorekeeper Lydros for the Arcanum of Binding. Use it on the Ancient Hilt, then talk to Prince Tortheldrin again for a Scrawled Note. It points to Altairus's breath on Zephras Isle.", nil, nil, nil, { lvl = 60, item = "Arcanum of Binding" })
Secret(DW .. "12: Forging Eluvi'tor (Altairus)", "Zephras Isle, Altairus' lair (58.1, 24.1), a larger group with a tank. Put the bound hilt on the ground in front of Altairus before the pull. He uses his breath once; it has to hit the hilt. Then one player channels Eluvi'ana on the hilt while another channels Quel'Serrar (about 10 seconds). Eluvi'tor appears for nearby players who have the bound hilt. Reward: Eluvi'tor and the Shen'dorei Wisp pet. Players report the steps can be fiddly.", "zephras", 58.1, 24.1, { lvl = 60, item = "Eluvi'tor" })
Secret("Lyn the Ignored", "Secret boss, needs a group. Shadowfang Keep: kill Archmage Arugal and click the book for the Black Tome. At Ambermill's Leyline Focus make the Tome of Dalaran. In the City of Dalaran dungeon kill Atrexis, take the sewer to the purple rune and use the Tome.", nil, nil, nil, { item = "Tome of Dalaran" })
Secret("Alcaz Operative Disguise", "Secret toy in Alcaz Prison. Do not kill the first boss, The Questioner. Mason Connery at the end needs his key. Take the Document Box to Moonbrook Inn in Westfall (about 43.4, 67.8) and deliver it in Stormwind, Orgrimmar or Booty Bay. Combine 6 Fractured Insignia fragments; the disguise lasts 10 minutes.", nil, nil, nil, { item = "Alcaz Operative Disguise" })
Secret("Primeval Elemental's chamber", "A hidden room in The Drowned City. Kill the Undying Offering trolls to summon the Primeval Elemental.", nil)
Secret("Scarlet Banner", "A cosmetic banner. Collect four Echoes, then use them on the statues in the Scarlet Monastery Library.", nil, nil, nil, { item = "Scarlet Banner" })
Secret("Traveler's Symbols", "A sign toy in Blackrock Depths, reached by a jumping route (quest Ever After). The reward also includes Premo's Uniform and Student Fodder.", nil, nil, nil, { item = "Traveler's Symbols" })
Secret("Scarlet Hearthstone (reported)", "A toy that may drop from High General Abbendis at Tyr's Hand. Players report it; the drop chance is unknown.", nil, nil, nil, { item = "Scarlet Hearthstone" })
-- toys that had been left out (they are moved to the Toys group below)
Secret("Everlasting Silvermoon Shimmerwine", "Toy: a bottle that never runs dry. Quest A Taste of Home in Dalaran (the dungeon), level 44 and up.", nil, nil, nil, { item = "Everlasting Silvermoon Shimmerwine", lvl = 44 })
Secret("Dwarven Tradeskill Signpost", "Toy for Alliance players. Quest A Quick Craft in Ironforge, once you are Honored with the Azeroth Commerce Authority.", "ironforge", nil, nil, { item = "Dwarven Tradeskill Signpost", fac = "A" })
Secret("Orcish Tradeskill Signpost", "Toy for Horde players. Quest A Quick Craft in Orgrimmar, once you are Honored with Durotar Supply and Logistics.", "orgrimmar", nil, nil, { item = "Orcish Tradeskill Signpost", fac = "H" })
Secret("Unleashed Swarm", "Toy that drops from Lapress, a level 60 rare elite in Silithus.", "silithus", nil, nil, { item = "Unleashed Swarm", lvl = 60 })
Secret("Piccolo of the Flaming Fire", "Toy that drops from Hearthsinger Forresten in Stratholme. You need level 53 to use it.", nil, nil, nil, { item = "Piccolo of the Flaming Fire", lvl = 53 })
Secret("Orb of Deception", "Toy and a world drop from level 50 and higher monsters. You need level 54 to use it.", nil, nil, nil, { item = "Orb of Deception", lvl = 50 })
Secret("World Enlarger", "Engineering toy. The schematic drops in Blackrock Depths; only a Gnomish Engineer with Engineering 250 can use it.", nil, nil, nil, { item = "World Enlarger" })
Secret("Steam Tonk Controller", "Engineering toy (skill 275 to craft). Buy the schematic for 40 Darkmoon Prize Tickets at the Darkmoon Faire.", nil, nil, nil, { item = "Steam Tonk Controller" })
Secret("Snowmaster 9000", "Engineering toy (skill 190 to use). The schematic comes from a Winter Veil gift.", nil, nil, nil, { item = "Snowmaster 9000" })
Secret("Centaur Banner Deployment Device", "Engineering toy (skill 190). The schematic is sold by the Magram quartermaster at Honored or the Gelkis quartermaster at Exalted, in Desolace.", "desolace", nil, nil, { item = "Centaur Banner Deployment Device" })
Secret("Elune's Lantern", "Toy from the Lunar Festival quest Elune's Blessing. Level 40 and up, and you need a group to kill Omen.", nil, nil, nil, { item = "Elune's Lantern", lvl = 40 })
-- Feast of Winter Veil (December 15 to January 2)
Secret("Wand of Holiday Cheer", "Winter Veil toy. Open the Festive Gift (level 10) under the tree in Ironforge or Orgrimmar. Presents open from December 25 to January 2.", nil, nil, nil, { item = "Wand of Holiday Cheer" })
Secret("Mechanical Greench", "Winter Veil toy. Open the Ticking Present (level 40) under the tree in Ironforge or Orgrimmar. It can hold 5 Preserved Holly instead. Presents open from December 25 to January 2.", nil, nil, nil, { item = "Mechanical Greench", lvl = 40 })
Secret("Red Winter Hat", "Cosmetic hat, Winter Veil only (now wearable by every class). A rare drop from monsters during the event; best odds from the dungeon bosses Archmage Arugal (Shadowfang Keep), War Master Voone (Lower Blackrock Spire), Emperor Dagran Thaurissan (Blackrock Depths), Mutanus the Devourer (Wailing Caverns), Twilight Lord Kelris (Blackfathom Deeps) and Cannon Master Willey (Stratholme).", nil, nil, nil, { item = "Red Winter Hat" })
Secret("Green Winter Hat", "Cosmetic hat, Winter Veil only (now wearable by every class). A rare drop from monsters during the event; best odds from the dungeon bosses Edwin VanCleef (The Deadmines), Lorgus Jett (Blackfathom Deeps), Mutanus the Devourer (Wailing Caverns), Darkmaster Gandling (Scholomance), Goraluk Anvil (Upper Blackrock Spire) and Prince Tortheldrin (Dire Maul West).", nil, nil, nil, { item = "Green Winter Hat" })
Secret("Winter Veil seasonal vendor items", "Tailoring patterns Green Winter Clothes (50s) and Red Winter Clothes, and the Leatherworking pattern Winter Boots (50s), from the seasonal vendor in Ironforge or Orgrimmar. The Winter Veil Disguise Kit is a quest reward that arrives by mail later. The Abominable Greench (level 36 elite, Alterac Mountains) drops Stolen Treats for You're a Mean One (starts at level 30).", nil, nil, nil, { item = { "Pattern: Green Winter Clothes", "Pattern: Red Winter Clothes", "Pattern: Winter Boots", "Winter Veil Disguise Kit" } })
-- Barrow Deeps secret chain, found Dec 18
Secret("Sonya's Darkened Glaive (Barrow Deeps, Quel'Shalla chain)", "Found Dec 18. Sonya Darkhallow, the last main boss of the Barrow Deeps raid, can drop Sonya's Darkened Glaive (a one-hand sword with -11 Stamina). Equip it and show it to Maerion Thaelemaches in Mount Hyjal, then to Lorekeeper Lydros in the Dire Maul library, then return to Maerion. Last step: kill the secret ninth boss Umbrinoth in the raid with the glaive equipped, to charge it. The result is Quel'Shalla, the Perfect Darkness: still the Stamina penalty, but adds Critical Strike, Attack Power and a demon-slaying on-hit effect, and it can replace Quel'Serra.", nil, nil, nil, { lvl = 60 })
Secret("Linken's Boots of Iron (reported)", "Heavy boots in the Drowned City. The drop source is disputed, so check it in game.", nil, nil, nil, { item = "Linken's Boots of Iron" })
Secret("Hyjal Postal Clasp", "Level 56, +5% running and swimming speed. Same chain as the Hyjal Postal Satchel: take Mending Communications from Sebelia near the Summit of Eternity (about 70.8, 51.4), deliver the mail around Everlook in Winterspring, and finish Top of the Post.", "hyjal", 70.8, 51.4, { lvl = 56, item = "Hyjal Postal Clasp" })
Secret("Study the Well (unsolved)", "Podcast board, episode 8, points at a well on Mount Hyjal. The numbers on it are disputed and nobody has solved it.", "hyjal")
Secret("Strahnbrad mystery", "Solved (level 25). Outside the Strahnbrad forge, Alterac Mountains: hit both bellows with fire damage to wake a fire elemental. Reward: an Ancient Fire Elemental fight (Horde confirmed) and a caster cloak. Datamined Dec 1 and not seen on live servers yet in other lists: a Singed Note, dropped by Syndicate Wizards or Argus Shadow Mages, starts a chain that rewards the Brilliant Cloak.", "alterac", nil, nil, { item = "Brilliant Cloak" })
Secret("Embrace of the Viper", "Druids: wear all five pieces of the Wailing Caverns 'of the Fang' set (one from each boss) to turn into a serpent.", nil)
Secret("Blessing of Kalimdor", "Collect two pieces of the Barrens rare set (Humar the Pridelord, Swiftmane, Takk the Leaper): +5% movement speed in the Barrens and Stonetalon. The Tidal Charm (longer naga stun) also drops from these rares. Spawn spots are unconfirmed.", "barrens")
Secret("Savory Whimsyfin Delight", "Recipe drops from random mobs (for example Great Goretusks in Redridge). Cook it and eat it for an orc ninja or pirate outfit.", "redridge")
Secret("Riverglades black market goblin", "A goblin tent at Powderfuse Port in the Riverglades. The vendor sells Gift of Galloping (15 days, +10% mounted speed, 150 gold) and caps prices on rare crafting materials.", nil)
Secret("The Stone Key (unsolved)", "A long unsolved trail. Burnt pages start at Thoradin's Wall and lead through the Undercity sewers, with clues in the Blasted Lands, Un'Goro and Blackrock Mountain, to a Stone Key in the Riverglades (Burnt Page, then Keystone Fragment, then Stone Key). Nobody has found the lock yet.", "hillsbrad")
Secret("Among the Faithful", "Zephras Isle, level 5 and up. Hide behind the right wardrobe and let the priests finish talking. It is a seven-quest chain from Shen'dar to Valanaar. The reward is not listed.", "zephras", nil, nil, { lvl = 5 })
Secret("Hidden Blade (podcast clue)", "Decode five Darnassian words from the podcast board. There is no playable route yet and the weapon's source is unknown. Tick it if Blizzard reveals more.", nil)
Secret("Galestrider mounts (Zephras Isle)", "Genn Fairweather on Zephras Isle sells Galestriders: 20 gold at level 40, or 200 gold for the swift one at level 60.", "zephras")
Secret("Pack Kodo", "Level 60, Journeyman Riding, Exalted with your faction's supply reputation and 6,000 Merchant's Favor.", nil, nil, nil, { lvl = 60 })
Secret("Hyjal legendary questline", "The legendary questline (six vessels and the Bough of the World Tree, tied to Hyjal) has no details yet. Tick it when you find out more.", nil)

---------------------------------------------------------------------------
-- Bags and storage: free and quest bags worth picking up (more slots, usually for no gold)
---------------------------------------------------------------------------
local function BagQ(zone, bag, slots, quest, fac, lvl, note, x, y, extra)
    local t = { cat = "bagq", zone = zone, x = x, y = y, lvl = lvl, fac = fac, name = ("%s (%s slots)"):format(bag, slots),
        quest = quest, item = bag, note = (quest and ("Quest '" .. quest .. "'. ") or "") .. (note or ""), key = "bagq:" .. slug(bag) }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
-- starter bags (6 slots)
BagQ("elwynn", "Book Bag", 6, "Book Return", "A", 1, "Human start. Marshal Dughan, Northshire.", 42.2, 65.8)
BagQ("dunmorogh", "Canvas Latchbag", 6, "Grund and Gozwin", "A", 4, "Dwarf and Gnome start. Grund Drokda.", 28.6, 67.4)
BagQ("teldrassil", "Soft Saber Sack", 6, "Soft Saber Pelts", "A", 4, "Night Elf start. Aldia.", 55.4, 57.2)
BagQ("tirisfal", "Collecting Basket", 6, "Sticks and Bones", "H", 4, "Undead start. Deathguard Bartholomew.", 58.4, 51.4)
BagQ("durotar", "Handmade Leather Bag", 6, "Carry Your Weight", "H", 4, "Orc and Troll start. Furl Scornbrow.", 49.8, 40.4)
BagQ("mulgore", "Scorched Leather Pouch", 6, "Grace of An'she and Mu'sha", "H", 1, "Tauren start. Seer Graytongue at Camp Narache.")
BagQ("zephras", "Simple Leather Satchel", 6, "The Problem With Prideclaws", nil, 4, "Zephras Isle start. Indari Sunseam (44.6, 44.4).")
-- early quest bags (6 to 10 slots)
BagQ("westfall", "Old Blanchy's Feed Pouch", 8, "Poor Old Blanchy", nil, 8, "Very early in Westfall.")
BagQ("westfall", "Captain Sander's Booty Bag", 8, "Captain Sander's Hidden Treasure", nil, 10, "A murloc-dropped map and four clues lead to Captain Sander's Locker. Bind on pickup, unique.")
BagQ("duskwood", "Wizbang's Gunnysack", 8, "Buzzbox 525", nil, 15, "Darkshire. Unique.")
BagQ("barrens", "Scuffed Shipping Crate", 8, "Parts and Pieces", nil, 10, "Bind on pickup.")
BagQ("barrens", "Old Moneybag", 6, "Miner's Fortune", nil, 10, "Unique.")
BagQ("duskwood", "Shipwright's Satchel", 6, "Making Do", "A", 20, "Darkshire. A reagent bag.")
BagQ("wetlands", "Ooze-covered Bag", 10, "Digging Through the Ooze", nil, 20)
BagQ("barrens", "Deviate Hide Pack", 10, "Deviate Hides", nil, 17, "Handed in from the Wailing Caverns hides.")
BagQ("lochmodan", "Hunting Satchel", 10, "Vyrin's Revenge", nil, 12, "Hunters also get an ammo sack or quiver from this quest.")
BagQ("duskwood", "Gunnysack of the Night Watch", 10, "The Night Watch", nil, 20, "Hunters can take the Bandolier or Quiver of the Night Watch instead.")
BagQ("teldrassil", "Ban'ethil Quiver", 10, "Escaping Ban'ethil", "A", 9, "Bind on pickup. A quiver, so it is for hunters.", nil, nil, { class = "HUNTER", npc = 2850 })
BagQ(nil, "Jewelry Box", 6, "Blueleaf Tubers", nil, 30, "Razorfen Kraul. Unique.")
-- 12 slots and up
BagQ("mulgore", "Spidersilk Pouch", 12, "Stronger than Steel", "H", 30, "You can take a Spidersilk Sack (10-slot reagent bag) instead.")
BagQ("ironforge", "Thawpelt Sack", 14, "The Platinum Discs", "A", 30, "Handed in at Ironforge for the Alliance.")
BagQ("thunderbluff", "Thawpelt Sack", 14, "The Platinum Discs", "H", 30, "The same bag as the Ironforge one.")
BagQ("stv", "Explorer's Knapsack", 14, "Cortello's Riddle", nil, 35)
BagQ("blasted", "Demon Hide Sack", 16, "You Are Rakh'likh, Demon", nil, 48)
BagQ(nil, "Cenarion Herb Bag", "herb", nil, nil, nil, "The pattern is back in Mishta's shop (Dec 7 hotfix). Exact slot count not confirmed.", nil, nil, { name = "Cenarion Herb Bag (pattern)" })
BagQ("tanaris", "Red Bag", 16, "Beach Bot", nil, 40, "Unique.")
BagQ("hyjal", "Hyjal Postal Satchel", 18, "Top of the Post", nil, 50)
BagQ("hyjal", "Barkskin Satchel", 18, nil, nil, 50, "Bought from Dala Fairmaw once you are Honored with Barkskin Burrow. Bind on pickup, unique.")
BagQ(nil, "Darkmoon Storage Box", 14, nil, nil, 30, "Bought at the Darkmoon Faire for 50 Darkmoon Prize Tickets. Unique.")
BagQ("riverglades", "Matriarch Quiver", 14, "A Hunter's Quiver", nil, 40, "A quiver, so it is for hunters.", nil, nil, { class = "HUNTER", npc = 2850 })
BagQ(nil, "Onyxia Hide Backpack", 18, nil, nil, 60, "Drops from Onyxia.")
BagQ(nil, "Wayfarer's Knapsack", 16, nil, nil, 55, "Drops from Ribbly Screwspigot in Blackrock Depths. Unique.")
BagQ(nil, "Big Bauble Bag", 22, "The Wild King Must Die", nil, 60, "The biggest normal bag right now. Bind on pickup, unique. Reward for the last of three quests from Jereman, a raven who moves around the Hyjal Summit raid: The Gods of the Summit (explore the Verdant Labyrinth, the Undergrove and the Southern Peaks), The Darkness Below (defeat Nythus the Dreambound), then The Wild King Must Die (defeat The Wild King). Killed him before the December 17 hotfix added the bag? Speak to Rix Xizzix, the Lost and Found vendor in Booty Bay (28.6, 74.8).")
-- bags that drop from one monster, or come from class quests and events
BagQ("elwynn", "Gnoll Hide Sack", 8, nil, nil, nil, "Drops from Fedfennel in Elwynn Forest. Unique.")
BagQ("westfall", "Large Rucksack", 10, nil, nil, nil, "Drops from Foe Reaper 4000 in Westfall.")
BagQ(nil, "Murloc Skin Bag", 10, nil, nil, nil, "Drops from Gelihast in Blackfathom Deeps. Unique.")
BagQ(nil, "Snakeskin Bag", 10, nil, nil, nil, "Drops from Lady Anacondra in the Wailing Caverns. Bind on pickup, unique.")
BagQ(nil, "Fel Steed Saddlebags", 10, nil, nil, nil, "Drops from Fel Steed in Shadowfang Keep. Bind on pickup, unique.")
BagQ("stv", "Sturdy Lunchbox", 12, nil, nil, nil, "Drops from the Venture Co. Foreman in Stranglethorn Vale. The Horde Cozy Sleeping Bag chain also gives one.")
BagQ(nil, "Pumpkin Bag", 16, nil, nil, 50, "Drops from level 50 and higher monsters during Hallow's End.")
BagQ(nil, "Supply Bag", 18, "Superior Armaments of Battle", nil, nil, "Bind on pickup. A reward of the Superior Armaments of Battle quests.")
BagQ(nil, "Ribbly's Bandolier", 16, nil, nil, 55, "An ammo pouch for Hunters. Drops from Ribbly Screwspigot in Blackrock Depths, next to the Wayfarer's Knapsack.", nil, nil, { class = "HUNTER" })
BagQ(nil, "Ribbly's Quiver", 16, nil, nil, 55, "A quiver for Hunters. Drops from Ribbly Screwspigot in Blackrock Depths, next to the Wayfarer's Knapsack.", nil, nil, { class = "HUNTER" })
BagQ(nil, "Small Soul Pouch", 12, "The Binding", nil, nil, "A soul shard bag, for Warlocks. Reward of the Warlock class quest The Binding.", nil, nil, { class = "WARLOCK" })
BagQ(nil, "Box of Souls", 16, "The Binding", nil, nil, "A bigger soul shard bag, for Warlocks. Reward of the later Warlock class quest.", nil, nil, { class = "WARLOCK" })

---------------------------------------------------------------------------
-- Professions and unlocks (the new Forever profession systems; details from player guides, so a little can be off)
---------------------------------------------------------------------------
local function Prof(name, note, zone, x, y, extra)
    local t = { cat = "prof", name = name, note = note, zone = zone, x = x, y = y }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
Prof("Your first camp object", "Each profession has three camp objects. The first one comes from a trainer or camp NPC at skill 20.", nil, nil, nil, { lvl = 5 })
Prof("Advanced camp objects (blueprints)", "The later camp objects drop as Blueprint recipes from dungeon bosses. Which bosses is not confirmed yet.", nil, nil, nil, { lvl = 20 })
Prof("Alliance profession camp (Three Corners)", "The Azeroth Commerce Authority camp at Three Corners in Redridge Mountains, between Elwynn Forest and Lakeshire.", "redridge", nil, nil, { fac = "A", lvl = 10 })
Prof("Horde profession camp (Barrens)", "The Durotar Supply and Logistics camp in The Barrens, just outside Crossroads.", "barrens", nil, nil, { fac = "H", lvl = 10 })
Prof("Cooking: upgraded campfires", "A Basic Campfire holds 3 camp objects. Learn the upgraded campfires that hold 5 and 10.", nil, nil, nil, { lvl = 10 })
Prof("Alchemy Lab", "Alchemy places an Alchemy Lab as its camp object.", nil, nil, nil, { lvl = 10 })
Prof("Leatherworking Tanning Rack", "Leatherworking places a Tanning Rack. The advanced recipes need it.", nil, nil, nil, { lvl = 10 })
Prof("Craftsman's Writs (one-time quests)", "Craftsman's Writs are now one-time quests with bigger reputation rewards (Dec 8 hotfix). Two new one-time quests: You're Hired! (3,000 reputation) and Special Deliveries (4,000 reputation). Who gives them is not confirmed yet.", nil, nil, nil, { lvl = 10 })
Prof("Waylaid Crates (Merchant's Favor)", "Hand in the materials a crate asks for to earn Merchant's Favor. The Journeyman Herbs crate wants 10 each of Stranglekelp, Bruiseweed, Wild Steelbloom, Grave Moss and Kingsblood.", nil, nil, nil, { lvl = 20 })
Prof("Favor vendor rewards", "Recipes cost 30 Favor at skill 25 up to 360 at skill 300. Packmule Treat 1,500 Favor. Reins of the Pack Kodo 6,000 Favor. A tabard at Exalted.", nil, nil, nil, { lvl = 20, item = { "Packmule Treat", "Reins of the Pack Kodo" } })
Prof("Skill 300 certifications", "At skill 300, 1,000 Favor each, for Tailoring, Blacksmithing, Enchanting, Alchemy, Leatherworking and Engineering. Each gives a title.", nil, nil, nil, { lvl = 40 })
Prof("Legacy: Bountiful Harvest", "Legacy professions tree. More Scarce materials from Mining, Herbalism and Skinning.", nil, nil, nil, { lvl = 10 })
Prof("Legacy: Master Chef", "Legacy professions tree. Cooking can give extra results.", nil, nil, nil, { lvl = 10 })
Prof("Skinning trainer", "Helene Peltskinner in Elwynn Forest.", "elwynn", nil, nil, { lvl = 5 })
Prof("Herbalism trainers (Zephras Isle)", "Herbalism trainers are on Zephras Isle. You learn the Incense Candle at skill 20.", "zephras", nil, nil, { lvl = 5 })
Prof("First Aid trainers (Zephras Isle)", "Two First Aid trainers on Zephras Isle. Healing potions now come from First Aid. Train at 50, buy the book at 125, finish Triage at 225.", "zephras", nil, nil, { lvl = 5 })
Prof("Tauren Cultivation (racial)", "Grow herbs without Herbalism. Your level must equal the herb's skill requirement divided by 5; herbs above 300 need level 60. Works on Mageroyal since Nov 17. The Seed Hybridizer is back (Nov 19) with a failure chance, and Scarce Herb Seeds do not go in it.", nil, nil, nil, { fac = "H", lvl = 10 })
Prof("Dwarf Find Treasure (racial)", "Tracks treasure chests near you.", nil, nil, nil, { fac = "A", lvl = 1 })
Prof("Gnome Engineering specialization (racial)", "More reliable engineering devices.", nil, nil, nil, { fac = "A", lvl = 10 })

---------------------------------------------------------------------------
-- Toys and disguises: Toy Box items and transformations, with the chain that earns each one
---------------------------------------------------------------------------
-- Replica Dartol's Rod of Transformation (Alliance, Ashenvale). Older guides said to abandon the chain to keep the Furbolg
-- disguise; Forever now gives the replica toy as a final reward. Spots are from player guides (some from Classic data).
local ROD = "Replica Dartol's Rod of Transformation"
local function RodStep(n, place, x, y, name, hint, extra)
    local t = { cat = "toy", zone = "ashenvale", x = x, y = y, lvl = 18, fac = "A", name = "Dartol's Rod " .. n .. ": " .. name,
        place = place, note = hint, key = "toy:rod:" .. n, quest = "Raene's Cleansing" }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
RodStep(1, "Astranaar, Raene Wolfrunner", 36.6, 49.6, "Start with Raene", "Level 18 and up. Raene's Cleansing is an eleven-part chain. Several parts share the same quest name, so check the objective.")
RodStep(2, "Lake Falathim, Teronis' Corpse", 20.3, 42.3, "Teronis' Corpse", "Search the corpse for a Glowing Gem. It is a random drop, so it can take a few tries.")
RodStep(3, "Moonwell east of Iris Lake, Shael'dryn", 53.5, 46.2, "Shael'dryn", "Give her the Glowing Gem.")
RodStep(4, "Worn Chest near the Felwood border", 54.4, 35.4, "The Iron Shaft", "Treants drop the Wooden Key that opens the Worn Chest. Inside is the Iron Shaft.")
RodStep(5, "Rusty Chest, appears after Rotting Slimes die", 70.0, 75.0, "The Iron Pommel", "Kill the Rotting Slimes in the area; a Rusty Chest appears. Inside is the Iron Pommel.")
RodStep(6, "Hidden shrine in the mountains", 56.4, 49.2, "The hidden shrine", "Enchant the rebuilt rod at the shrine, then interact with it again to get the next quest.")
RodStep(7, "Mystral Lake, Krolg", 50.8, 75.1, "Krolg", "Take the temporary rod back to Raene, then use it to speak with Krolg near Mystral Lake.")
RodStep(8, "Bloodtooth camp", 54.7, 79.6, "Ran Bloodtooth", "Kill four Bloodtooth Guards and Ran Bloodtooth (a tough elite) and loot his skull.")
RodStep(9, "Astranaar, Raene Wolfrunner", 36.6, 49.6, "Hand in", "Bring the skull and the quest rod back to Raene. The reward is the " .. ROD .. " (turns you into a Furbolg for 3 minutes, 1 minute cooldown), as well as the usual rewards.", { item = ROD })

---------------------------------------------------------------------------
-- Gear and perks: secrets and rewards that help you play (many are tied to a class)
---------------------------------------------------------------------------
local function Perk(name, note, zone, x, y, extra)
    local t = { cat = "perk", name = name, note = note, zone = zone, x = x, y = y }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    add(t)
end
Perk("Night Watchman's Torch", "Take it from the fallen watchman on the main road in Duskwood. It gives light from your bags.", "duskwood", nil, nil, { item = "Night Watchman's Torch", lvl = 20 })
Perk("Coldflame Saber (Mage)", "Shadowfang Keep: combine the Blade of Silverlaine with the Scroll of the Saber. +7 Intellect and 32 spell power. Still being worked out by players.", nil, nil, nil, { class = "MAGE", lvl = 22, item = "Coldflame Saber" })
Perk("Wolfsbane (Horde Paladin)", "A 13-step chain that starts in Tirisfal Glades, runs through two dungeons and ends at Old Fire-Eye on the Blackfathom coast. Reward: a two-hand sword.", "tirisfal", nil, nil, { class = "PALADIN", fac = "H", lvl = 18 })
Perk("Highway Robbery", "Starts in Desolace, ends at the Booty Bay inn and a rowboat below Thandol Span. Pick one: Determined Band, Traveled Gloves or Soldier's Visor.", nil, nil, nil, { lvl = 30 })
Perk("Cloak of the Divine Storm (Alliance Paladin)", "Quest chain from Darkshore to Demon Fall Canyon. Rare Holy cloak.", "darkshore", nil, nil, { class = "PALADIN", fac = "A", lvl = 22, item = "Cloak of the Divine Storm" })
Perk("Rogue secret quests", "Three hidden Rogue quests, in Shadowfang Keep, Scarlet Monastery and Zul'Farrak, each with a rare upgrade.", nil, nil, nil, { class = "ROGUE", lvl = 23 })
Perk("In Dreams (Tirion Fordring)", "Long chain through Thondroril River, Stratholme and Hearthglen. Four final rewards to choose from.", nil, nil, nil, { lvl = 52 })
Perk("The Battle of Darrowshire", "Darrowshire town square. You need Pamela's doll and Chromie's relics. Gear rewards.", nil, nil, nil, { lvl = 50 })
Perk("Linken's Adventure", "A floating raft in Un'Goro to Fire Plume Ridge. Upgraded rare rewards.", nil, nil, nil, { lvl = 47 })
Perk("The Missing Diplomat", "Cathedral Square, Duskwood, Menethil Harbor and Theramore. Reward: Jaina's Signet Ring.", nil, nil, nil, { fac = "A", lvl = 28, item = "Jaina's Signet Ring" })
Perk("Save the Princess: Blackrock Depths rings", "Blackrock Depths. Magni's Will, Thrall's Resolve or a +18 spell power ring.", nil, nil, nil, { lvl = 48 })
Perk("Skull of Impending Doom", "Starts in the Badlands (Theldurin), through Uldaman and three elites. A level 60 PvP off-hand.", "badlands", nil, nil, { lvl = 30 })
Perk("The Legend of Stalvan", "Darkshire, Moonbrook, Goldshire, Stormwind and Eastvale. Reward: Ring of Ruin.", nil, nil, nil, { fac = "A", lvl = 22, item = "Ring of Ruin" })
Perk("Mor'Ladim, Sven's Revenge and The Embalmer", "Duskwood graveyard chains. Archeus, Ladimore Heirloom Ring, Darkshire Shoulderguards and the Torch of Holy Flame.", "duskwood", nil, nil, { fac = "A", lvl = 24 })
Perk("Taldramir (not playable yet)", "An official clue for Spring 2027. Not playable yet.", nil, nil, nil, { lvl = 1 })
Perk("Campfire blueprints (Journeyman and Expert)", "Cooking recipes you get at Cooking skill 90 and 200. They are also sold on the auction house. They unlock the bigger campfires.", nil, nil, nil, { lvl = 10 })
Perk("Blackmaw Pouch", "Drops in Blackmaw Hold. Turn it in to Ekkal in Azshara for Timbermaw Hold reputation.", "azshara", nil, nil, { lvl = 48 })
Perk("Krol'dok Battlegear", "Krol'dok Stronghold. Five plate pieces; wearing the set turns you into an ogre.", nil, nil, nil, { lvl = 40 })
Perk("Witherbark gong (Arathi Highlands)", "Level 35, both factions. Witherbark trolls in the cave behind Witherbark Village (southernmost Arathi) drop the Witherbark Mallet (about 7 to 11%). Keep it in your bags and hit the gong deep in the cave: two Witherbark Champions and a Witherbark Goliath (very hard hitting elite, bring a group) spawn. The Goliath can drop Goliath's Wristguards, which start a one-time quest from your bags for a large chunk of XP. Also drops Formula: Enchant Gloves - Skinning and Waylaid Crates.", "arathi", 67.5, 80.9, { lvl = 35, item = "Goliath's Wristguards" })
Perk("Chain of the Scarlet Crusade (hidden bonus)", "Six mail pieces from Scarlet Monastery: Scarlet Gauntlets, Chestpiece, Belt, Leggings, Boots and Wristguards (most are bind on equip, so the auction house has them). Wearing all six unlocks a hidden bonus: after you die you can self-resurrect from a Scarlet Guardian prompt with about 5 to 10% health. Players disagree on the cooldown (every 9 minutes or once per instance), so check it in game.", nil, nil, nil, { lvl = 30 })
Perk("Rare-spawn pets", "Some rare enemies drop a companion or a toy, one per rare: the Sewer Beast in the Stormwind canals, Immolatus in Felwood, Grubthor in Silithus, Lord Condar in Loch Modan and the Strider Clutchmother in Darkshore (each is also listed as a pet). A silithid swarm toy is reported too. The full list is not confirmed.", nil, nil, nil, { lvl = 1 })
Perk("Unsolved mysteries", "Open questions players are still chasing, such as the island south of Land's End. Nothing is confirmed.", nil, nil, nil, { lvl = 1 })
Perk("Ruins of Lordaeron bosses", "Summon them at the glowing knight statue. Viktor comes from a ruined house fireplace. Caster gear and the Scepter of the Abandoned.", nil, nil, nil, { lvl = 15 })
Perk("Thunder Applejack", "Alliance. Find four Shiny Red Apples and the unmarked still in Elwynn Forest.", "elwynn", nil, nil, { fac = "A", item = "Thunder Applejack" })
Perk("Whispering Horror (XP)", "Hidden quest. A Whispering Horror drops in Tirisfal Glades; hand it in for experience.", "tirisfal", nil, nil, { lvl = 5 })
Perk("Malignant Root", "Hidden quest. Rotheap Innards come from the Nightveiled Rotheap in the Wetlands. Reward: a ring.", "wetlands", nil, nil, { lvl = 20, item = "Malignant Root" })
Perk("Graverobber's Shovel and Rockslicer", "Level 20s dungeons. The shovel digs graves; the Rockslicer mines 30 veins. How to start is still unknown.", nil, nil, nil, { lvl = 20 })
Perk("The Bloody Map", "Horde, level 31. Track the Dragonmaw from Hammerfall to the Excavation Site in the Wetlands. You get the map and a gear choice.", "arathi", nil, nil, { fac = "H", lvl = 31 })
Perk("Partners in Crime", "The Deadmines. First Mate Band comes from Mr. Smite and starts a two-ring set (+22 Strength). The level 60 ring is not found yet.", nil, nil, nil, { lvl = 18 })
Perk("Drunken Dwarf Tavern", "Climb the mountain to the tavern in Dun Algaz. Food and Aetherstill Spirits; the cellar is not solved yet.", "dunmorogh")
Perk("Brother Zendraas", "Zephras Isle, Shrine of Akir vendor. 24 Al'Aketh armor pieces for Windstones. Players say it has been missing since the October 10 beta build.", "zephras")
-- Class secrets and class-only rewards (these only show for that class; spots and steps from player guides, so a little can be off)
Perk("Ghost Saber (Hunter tame)", "Ruins of Mathystra, north Darkshore (about 57-61, 15-25). Click the small Cat Figurines on the ground; each click has a low chance to spawn the Ghost Saber. Tame it at level 19-20 (cat family). It stays see-through. About 10 figurines on average.", "darkshore", 59.0, 20.0, { class = "HUNTER", lvl = 19, npc = 3619 })
Perk("Coldrasp (Hunter tame)", "Rare spectral blue wolf, level 12. Whispering Forest, Tirisfal Glades, near the fairy ring (about 19.5, 65.4). You must be level 12 to tame him. Respawn is long (2.5 to 9 hours), so check back.", "tirisfal", 19.5, 65.4, { class = "HUNTER", lvl = 12 })
Perk("Ghostfang (Hunter tame)", "Rare icy blue cat, level 10. Dun Morogh, on the hill before the tunnel to the Wetlands. Sightings near (74, 64), (80, 46), (79, 43) and (82, 55). Respawns about every 30 minutes.", "dunmorogh", 77.0, 52.0, { class = "HUNTER", lvl = 10 })
Perk("Ghostmaw (Hunter tame, unconfirmed)", "A level 42 elite crocolisk reported in the Riverglades on the river north and west of Rog'Mar. Whether it can be tamed is not confirmed yet.", "riverglades", nil, nil, { class = "HUNTER", lvl = 42 })
Perk("Horn of Xelthos (Rogue)", "Rogues only, level 20. Shadowfang Keep quest that starts the Rogue spy story. Reward: Pyrewood Signet Ring. Do this first, it leads to The Eye of Bhossca.", nil, nil, nil, { class = "ROGUE", lvl = 20, item = "Pyrewood Signet Ring" })
Perk("The Eye of Bhossca (Rogue)", "Rogues only, solo, level 25-30. Letters from 'C' arrive by mail while you are in a major city. Dead Drop: cabin near Pyrewood Village (47.1, 71.1). Steps: 1) get the Scarlet Initiate's Uniform from the Supply Locker in the Scarlet Monastery stables (Pick Lock); 2) in the Graveyard pickpocket a Scarlet Scryer for the Scryer's Key; 3) open the Personal Letterbox in the Library for the Confidential Message; 4) sit on the two correct benches in the Graveyard to raise the Stone Coffer and take the Reliquary Key (a guard protects it); 5) open the Padlocked Reliquary in the Gallery of Treasures for the Eye of Bhossca; 6) put the Eye in the Dead Drop, collect the Payment letter in a city, return for the Ruby-Adorned Blade and 75 silver. Stealth breaks the uniform.", "silverpine", 47.1, 71.1, { class = "ROGUE", lvl = 25, item = "Eye of Bhossca" })
Perk("Whirlwind weapon (Warrior)", "Warriors only, level 30. Start with The Islander from your class trainer, then Klannoc Macleod on Fray Island in the Barrens. Win The Affray (teaches Berserker Stance), gather Liferoot, Bloodscalp Tusks and the Essence of the Exile from Bath'rah the Windwatcher in the Alterac Mountains, then defeat the level 40 elite Cyclonian. Reward: Whirlwind Axe, Sword or Warhammer (item level 40).", "barrens", nil, nil, { class = "WARRIOR", lvl = 30 })
Perk("Shaman weapon chain", "Shamans only, level 30, after Call of Air. Alliance: Eldrun Stormbreaker in Ironforge. Horde: Thousand Needles. Kill Charlga Razorflank in Razorfen Kraul (Elemental Aid), collect Twisted Totems in four zones, do the elite group event Heed My Call in Thousand Needles, and hand in the Eye of the Tempest to Bath'rah. Reward: Rage of the Storm, Lightning's Grasp or Tidebringer's Claw (item level 40). Alliance also get Elementalist's Guard.", "needles", nil, nil, { class = "SHAMAN", lvl = 30 })
Perk("Verigan's Fist (Alliance Paladin)", "Alliance Paladins, level 20. The Tome of Valor from Daphne Stilwell in Westfall, then Duthorian Rall in Stormwind and Jordan Stilwell outside Ironforge. Gather four materials, three of them from the Deadmines, Shadowfang Keep and Blackfathom Deeps. Reward: Verigan's Fist (item level 31).", "westfall", nil, nil, { class = "PALADIN", fac = "A", lvl = 20 })
Perk("Mage wand chain", "Mages only, level 30. Journey to the Marsh with Tabetha in Dustwallow Marsh: get a Jade, a Bolt Charged Bramble and 10 Witherbark Totem Sticks, and fetch a book from the Scarlet Monastery Library (needs a group). Reward: Icefury, Nether Force or Ragefire Wand (item level 40).", "dustwallow", nil, nil, { class = "MAGE", lvl = 30 })
Perk("Staff of Soran'ruk (Warlock)", "Warlocks only. The Orb of Soran'ruk class quest, made stronger in Forever. Reward: Staff of Soran'ruk. The steps are not well documented yet.", nil, nil, nil, { class = "WARLOCK", item = "Staff of Soran'ruk" })
Perk("Windbough Wand (Skyborne Mage)", "Alliance Skyborne Mages, level 10. Quest Boughs in the Wind from Belann Windwood on Zephras Isle. Reward: Windbough Wand (6-11 arcane damage, +1 Intellect).", "zephras", nil, nil, { class = "MAGE", fac = "A", lvl = 10, item = "Windbough Wand" })
Perk("Stormforged Protector (Skyborne Warrior)", "Skyborne Warriors, level 10. Quest The Skybreaker Bulwark from Seena Skybreaker on Zephras Isle. Reward: the Stormforged Protector shield.", "zephras", nil, nil, { class = "WARRIOR", lvl = 10, item = "Stormforged Protector" })
Perk("Battle mage sword (Mage, unsolved)", "A sword a Mage can fight in melee with: standing in melee range while wielding it pays the Mage. Testers showed it in September but nobody has found where it comes from yet.", nil, nil, nil, { class = "MAGE" })
Perk("Horde Paladin quest rewards", "New Horde Paladin quests: Murlocs at the Gates (7, Breton Samuels) gives Skullthumper or Driftwood Smasher; Making Repairs (8, Jorin Croge) gives the Salvaged Wooden Tower Shield; Seeking the Kor Gem (20) gives the Purified Kor Gem; The Moonsilver Blade (20) gives a two-hand sword; A Lesson in Divinity (12) gives the Symbol of Life.", nil, nil, nil, { class = "PALADIN", fac = "H", lvl = 7 })
Perk("Fire Sapta and Torch (Shaman)", "Alliance Shaman, Call of Fire (level 10, 5 steps). Rewards: Fire Sapta, the Torch of the Eternal Flame and your fire totem.", nil, nil, nil, { class = "SHAMAN", fac = "A", lvl = 10, item = "Torch of the Eternal Flame" })
Perk("Epic mount (Warlock)", "Level 60: Dreadsteed. The class quests are in Dire Maul and need reagents that cost hundreds of gold.", nil, nil, nil, { class = "WARLOCK", lvl = 60 })
Perk("Epic mount (Alliance Paladin)", "Level 60: Charger. Starts with Lord Grayson Shadowbreaker in Stormwind and runs through Judgment and Redemption. It needs expensive reagents.", "stormwind", nil, nil, { class = "PALADIN", fac = "A", lvl = 60 })
Perk("Epic mount (Horde Paladin)", "A new Forsaken Paladin journey that starts at Bandarion Keep in Tirisfal Glades (Rediscovering the Light, Aramis Hammerhand at Deathknell). Blizzard says it ends in an epic mount at level 60 for Retribution.", "tirisfal", nil, nil, { class = "PALADIN", fac = "H", lvl = 60 })
Perk("Kyle's Gone Missing!", "A Mulgore quest brought back from the 2007 Make-A-Wish. It is live in Forever. You find Tender Strider Meat and use it to lure Kyle home. The giver and the reward are not confirmed yet.", "mulgore", nil, nil, { fac = "H" })
Perk("Legacy reward: Replica Ironforge Air Rifle (toy)", "Earn 15 Legacy points. Points are shared across your whole account: reach levels 25, 45 and 60 on each class, crafting skill 150, 225 and 300, PvP ranks, Dungeon Spelunker tiers, raid conquests and exploration. Reward track and amounts come from beta data and may change.", nil, nil, nil, { item = "Replica Ironforge Air Rifle", acct = true })
Perk("Legacy reward: Spectral Bear Tabard", "Earn 40 Legacy points (account-wide). The bear mount is at 55 and the cub pet at 25.", nil, nil, nil, { item = "Spectral Bear Tabard", acct = true })
Perk("Legacy reward: Spectral Bear (mount)", "Earn 55 Legacy points (account-wide), then you need level 60 and Journeyman Riding on the character that rides it. 100% ground speed.", nil, nil, nil, { lvl = 60, item = "Reins of the Spectral Bear", acct = true })
Perk("Your first mount (riding training)", "Apprentice Riding at level 40 costs 100 gold and comes with a mount of your race. Journeyman Riding at level 60 costs 1,000 gold. Extra colors of the basic mount are 20 gold each. Humans: see the free Black Stallion entry.", nil, nil, nil, { lvl = 40 })
Perk("Mounts with no known source yet", "Listed in the game files but nobody has found how to get them: Regal Galestrider and Swift Regal Galestrider, Striped Dawnsaber, the Black, Dark, Green and Purple Skeletal Horses, Ochre Skeletal Warhorse, Lavender Kodo, White Kodo and Venomhide Ravasaur. Tick it when you find one.", nil, nil, nil, {})
Perk("Bloodmaster's Ring (Horde, Riverglades)", "Level 40 or higher. Jezap Jinglesprocket in Bolder'ok (65.6, 21.4): pay 1 gold and win nine fights, six against elites (about 2,390 reputation with the Bolder'ok Clan). The last fight, against Chub'chob, gives a choice of three epic rings: Bloodmaster's Ring (casters and healers), Bloodsport Band (melee and Hunters) or Ogre Horn Ring (tanks). To unlock Clugfist's quests, start with Krom'rosh in Rog'mar.", "riverglades", 65.6, 21.4, { fac = "H", lvl = 40 })
Perk("Broken Tooth (Hunter tame)", "A rare cat in the Badlands with a 1.0 second attack speed, which makes it good against casters. Respawn is about 7 to 8 hours, so expect competition for it.", "badlands", nil, nil, { class = "HUNTER", npc = 2850 })
-- Fishing gear you have to find (the plain poles and baubles are sold by vendors, so they are not listed)
Perk("Blump Family Fishing Pole (Alliance)", "+3 fishing. Quest The Family and the Fishing Pole from Gubber Blump in Auberdine, Darkshore.", "darkshore", nil, nil, { fac = "A", item = "Blump Family Fishing Pole" })
Perk("Nat Pagle's Extreme Angler FC-5000 (Horde)", "+25 fishing, needs fishing skill 100. Quest Snapjaws, Mon! from Katoom the Angler in The Hinterlands.", "hinterlands", nil, nil, { fac = "H", item = "Nat Pagle's Extreme Angler FC-5000" })
Perk("Big Iron Fishing Pole", "+20 fishing, needs fishing skill 100 and level 25. Pick it up from the Shellfish Traps in Desolace. It can be traded.", "desolace", nil, nil, { lvl = 25, item = "Big Iron Fishing Pole" })
Perk("Ravaged Fishing Pole (reported)", "+15 fishing. Reported to drop from the rare Lord Angler in Dustwallow Marsh. Only one guide lists it, so check it in game.", "dustwallow", nil, nil, { item = "Ravaged Fishing Pole" })
Perk("Nat Pagle's quest (Angler Extreme)", "Level 35 and fishing 225. Nat Pagle at Tidefury Cove in Dustwallow Marsh. Bring four fish: Feralas Ahi (Feralas), Misty Reed Mahi Mahi (Swamp of Sorrows), Sar'theris Striker (Desolace) and Savage Coast Blue Sailfin (Stranglethorn Vale).", "dustwallow", nil, nil, { lvl = 35 })
Perk("Stranglethorn Fishing Extravaganza", "Sundays, 2 to 4 PM region time, off Stranglethorn Vale. Rare catches pay out even if you do not win: Lucky Fishing Hat (+5), Nat Pagle's Extreme Anglin' Boots (+5) and High Test Eternium Fishing Line (+5, a permanent pole upgrade). The winner gets the Master Angler title and the Arcanite Fishing Pole (+35, fishing skill 300). Jang sells the Master Angler's Fishing Hat and the Hook of the Master Angler trinket for one coin.", "stv", nil, nil, { item = { "Lucky Fishing Hat", "Nat Pagle's Extreme Anglin' Boots", "High Test Eternium Fishing Line", "Arcanite Fishing Pole", "Master Angler's Fishing Hat", "Hook of the Master Angler" } })
Perk("Wide-Brimmed Fishing Hat (source unknown)", "A new fishing hat that adds a +25 lure every 10 minutes. Nobody has found where it comes from yet.", nil, nil, nil, { item = "Wide-Brimmed Fishing Hat" })
Perk("Flesh Eating Worm (lure)", "+75 fishing lure, needs fishing skill 100. Drops from the Rotted One in Duskwood.", "duskwood", nil, nil, { item = "Flesh Eating Worm" })
Perk("Tightly Sealed Trunk (fishing drop)", "Comes up about 3 to 8 percent of open-water casts in Westfall, Silverpine Forest and the Barrens. Holds cloth, leather and potions.", nil, nil, nil, { item = "Tightly Sealed Trunk" })
Perk("Free first mount: Black Stallion (Human)", "Level 40. Learn Apprentice Riding from Randal Hunter in Elwynn Forest, but do NOT take the 'Your First Horse' quest there. Pick that quest up in Menethil Harbor in the Wetlands (the Black Stallion seller there is Unger Statforth) and the Black Stallion shows up as a free choice. Reported by players; check it in game.", "wetlands", nil, nil, { fac = "A", lvl = 40 })
Perk("Free class mount (Alliance Paladin)", "Level 40 quest The Tome of Nobility. It starts at the Mystic Ward in Ironforge or the Cathedral of Light in Stormwind. Reward: your Paladin mount, free, and since Nov 25 also Journeyman Riding.\nRiding: if you skipped Apprentice Riding, you now get it the first time you mount your class mount after the quests. If you finished the epic mount quests before Nov 25, the trainers Danitha Morr (Bandarion Keep), Lord Grayson Shadowbreaker (Stormwind Cathedral), Zevrost (Cleft of Shadow, Orgrimmar) or Ursula Deline (Slaughtered Lamb, Stormwind) give you Journeyman Riding free.", nil, nil, nil, { class = "PALADIN", fac = "A", lvl = 40 })
Perk("Free class mount (Warlock)", "Level 40 quest from Strahad Farsan in Ratchet, both factions. Reward: your Warlock mount, free, and since Nov 25 also Journeyman Riding.\nRiding: if you skipped Apprentice Riding, you now get it the first time you mount your class mount after the quests. If you finished the epic mount quests before Nov 25, the trainers Danitha Morr (Bandarion Keep), Lord Grayson Shadowbreaker (Stormwind Cathedral), Zevrost (Cleft of Shadow, Orgrimmar) or Ursula Deline (Slaughtered Lamb, Stormwind) give you Journeyman Riding free. The level 60 Dreadsteed of Xoroth quest gives Journeyman Riding too.", "barrens", nil, nil, { class = "WARLOCK", lvl = 40 })
Perk("Free class mount (Horde Paladin)", "Summon Warhorse at level 40 and Summon Forsaken Charger at level 60 come from class quests. The Forsaken charger quest is Justice and Retribution (the 12/8 patch notes name it). Other starting points are not confirmed yet. Riding: if you skipped Apprentice Riding, you now get it the first time you mount your class mount after the quests. If you finished the epic mount quests before Nov 25, the trainers Danitha Morr (Bandarion Keep), Lord Grayson Shadowbreaker (Stormwind Cathedral), Zevrost (Cleft of Shadow, Orgrimmar) or Ursula Deline (Slaughtered Lamb, Stormwind) give you Journeyman Riding free.", nil, nil, nil, { class = "PALADIN", fac = "H", lvl = 40 })
-- Class-only quest rewards and abilities (from player guides, some from the beta; rewards and levels can be a little off)
Perk("Warrior starter weapon chain", "Level 10 class quest at your race's warrior trainer. The chain ends with a choice of axe, dagger, mace or sword.", nil, nil, nil, { class = "WARRIOR", lvl = 10 })
Perk("Fire Hardened armor (Alliance Warrior)", "Levels 20 to 30. Start with Yorus Barleybrew; the chain leads to Fire Hardened armor.", nil, nil, nil, { class = "WARRIOR", fac = "A", lvl = 20 })
Perk("Brutal armor (Horde Warrior)", "Levels 20 to 30. Speak with Ruga, win the trial at the Field of Giants, and earn Brutal armor.", nil, nil, nil, { class = "WARRIOR", fac = "H", lvl = 20 })
Perk("Ability: Slam (Warrior)", "New in Forever: rank 1 at level 20, then ranks 2 to 5 at 30, 38, 46 and 54. Where it is taught is not confirmed.", nil, nil, nil, { class = "WARRIOR", lvl = 20 })
Perk("Blade of Cunning (Rogue)", "Level 10 class quest chain (Seek out SI:7, Simple Subterfugin', The Apple Falls, Therzok or Mennet Carkad depending on your race). It ends with the Blade of Cunning.", nil, nil, nil, { class = "ROGUE", lvl = 10, item = "Blade of Cunning" })
Perk("Ability: one-handed axes (Rogue)", "Rogues can now use one-handed axes in Forever.", nil, nil, nil, { class = "ROGUE" })
Perk("Mage starter staff or orb", "Level 10 class quest (Speak with Jennea or Bink for Alliance, Anastasia or Un'thuwa for Horde). It ends with an orb or staff. A robe chain follows at levels 15 to 26.", nil, nil, nil, { class = "MAGE", lvl = 10 })
Perk("Ability: Comprehend Scroll (Mage)", "New at level 6. It lets a mage read scrolls. Where it is taught is not confirmed.", nil, nil, nil, { class = "MAGE", lvl = 6 })
Perk("Ability: Frostfire Bolt (Mage)", "New at level 40, with higher ranks at 50 and 60. Where it is taught is not confirmed.", nil, nil, nil, { class = "MAGE", lvl = 40 })
Perk("Ability: Teleport Dalaran (Alliance Mage)", "New at level 50 and only for Alliance races. The class trainer does not sell it and the source is unknown.", nil, nil, nil, { class = "MAGE", fac = "A", lvl = 50 })
Perk("Priest robes (Garments quests)", "Level 4 robe chain: Garments of the Light for Humans and Dwarves, Garments of the Moon for Night Elves. Other races have their own robe quests.", nil, nil, nil, { class = "PRIEST", lvl = 4 })
Perk("Priest racial spell quests", "Level 10: Desperate Prayer, Hex of Weakness, Touch of Weakness or Returning Home depending on your race. Level 20: Arcane Feedback, Elune's Grace, Shadowguard, A Lack of Fear or Devouring Plague. Fear Ward is for all priests at 20.", nil, nil, nil, { class = "PRIEST", lvl = 10 })
Perk("Ability: Shadow Word: Death (Priest)", "New in Forever, with ranks at levels 32, 40, 48 and 56.", nil, nil, nil, { class = "PRIEST", lvl = 32 })
Perk("Ability: Penance and Prayer of Mending (Priest)", "New talents. Penance: rank 1 at level 30, then 40, 50 and 60. Prayer of Mending: rank 1 at level 40, then 50 and 60.", nil, nil, nil, { class = "PRIEST", lvl = 30 })
Perk("Druid forms (Bear, Aquatic, Cat)", "Bear Form (level 10, Moonglade, Great Bear Spirit), Aquatic Form (level 16, A Lesson to Learn) and Cat Form (level 20, The Great Cat Spirit in Moonglade).", nil, nil, nil, { class = "DRUID", lvl = 10 })
Perk("Cure Poison (Druid)", "Level 14 quest Lessons Anew, ending with Power over Poison.", nil, nil, nil, { class = "DRUID", lvl = 14 })
Perk("Ability: Nature's Grasp and Omen of Clarity (Druid)", "These are now trainable skills instead of talents: Nature's Grasp at level 10, Omen of Clarity at level 20.", nil, nil, nil, { class = "DRUID", lvl = 10 })
Perk("Hunter first pet (Taming the Beast)", "Level 10 quests Taming the Beast and Training the Beast: tame three beasts with a Taming Rod, then finish training your first pet. Skyborne hunters use Quel'ana Quickgale and Valanaar on Zephras Isle (beta).", nil, nil, nil, { class = "HUNTER", lvl = 10 })
Perk("Ability: Aimed Shot (Hunter)", "Now taught by your class trainer instead of a talent: level 20, with ranks up to level 60. The cast time is 2 seconds.", nil, nil, nil, { class = "HUNTER", lvl = 20 })
Perk("Warhorse quest (Alliance Paladin)", "Level 40 quest The Tome of Nobility. Reward: your Warhorse.", nil, nil, nil, { class = "PALADIN", fac = "A", lvl = 40 })
Perk("Ability: Holy Strike and Seal of Fury (Paladin)", "New in Forever. Holy Strike from level 6 and Seal of Fury from level 10, with ranks up to the high levels. Where they are taught is not confirmed.", nil, nil, nil, { class = "PALADIN", lvl = 6 })
Perk("Ability: Consecration (Paladin)", "Now taught by your class trainer instead of a talent, at level 20.", nil, nil, nil, { class = "PALADIN", lvl = 20 })
Perk("Shaman totem quests", "Call of Earth (level 4), Call of Fire (10), Call of Water (20) and Call of Air (30). Each gives your totem of that element. Dwarf and Skyborne shamans have their own versions (beta).", nil, nil, nil, { class = "SHAMAN", lvl = 4 })
Perk("Ability: Call of the Elements, Ancestors and Spirits (Shaman)", "New totem calls at levels 20, 30 and 40. Where they are taught is not confirmed.", nil, nil, nil, { class = "SHAMAN", lvl = 20 })
Perk("Warlock demon quests", "Imp at level 1 to 4, Voidwalker at 10 (The Binding), Succubus at 20 (Devourer of Souls), Felhunter at 30 (Seeking Strahad) and Felsteed at 40. Each quest gives you that demon.", nil, nil, nil, { class = "WARLOCK", lvl = 1 })
Perk("Warlock robe and orb chains", "Levels 31 to 40: In Search of Menara Voidrender (robe chain) and Knowledge of the Orb of Orahil (orb reward).", nil, nil, nil, { class = "WARLOCK", lvl = 31 })
-- Endgame: level 50 to 60 class rewards and class armor sets (from player guides; some details can be a little off)
Perk("Sunken Temple class quest (level 50)", "A chain that ends in the Sunken Temple, for every class except Horde Paladins and Alliance Shamans. Items to bring: voodoo feathers from troll guardians, an item from Morphaz, or Putrid Vine for Druids. Reward: 12,400 XP and a choice of three rare class items.", nil, nil, nil, { lvl = 50 })
Perk("Rhok'delar, Longbow of the Ancient Keepers (Hunter)", "Level 60 class quest An Introduction from Vartrus the Ancient. You collect the bow's parts, which drop in Molten Core. Reward: an epic bow.", nil, nil, nil, { class = "HUNTER", lvl = 60, item = "Rhok'delar, Longbow of the Ancient Keepers" })
Perk("Skyfury Helm and Gauntlets (Shaman)", "Level 60 class quest The Darkreaver Menace. It ends with a spirit event in Scholomance. Reward: Skyfury Helm and Skyfury Gauntlets (epic).", nil, nil, nil, { class = "SHAMAN", lvl = 60 })
Perk("Inferno and Ritual of Doom (Warlock)", "Level 50 to 60 class quests: Inferno starts with Niby the Almighty in Felwood, Ritual of Doom with Daio the Decrepit in the Blasted Lands.", nil, nil, nil, { class = "WARLOCK", lvl = 50 })
Perk("Tier 0 set: Magister's Regalia (Mage)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "MAGE", lvl = 52 })
Perk("Tier 0 set: Vestments of the Devout (Priest)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "PRIEST", lvl = 52 })
Perk("Tier 0 set: Dreadmist Raiment (Warlock)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "WARLOCK", lvl = 52 })
Perk("Tier 0 set: Shadowcraft Armor (Rogue)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "ROGUE", lvl = 52 })
Perk("Tier 0 set: Wildheart Raiment (Druid)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "DRUID", lvl = 52 })
Perk("Tier 0 set: Beaststalker Armor (Hunter)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "HUNTER", lvl = 52 })
Perk("Tier 0 set: The Elements (Shaman)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "SHAMAN", lvl = 52 })
Perk("Tier 0 set: Lightforge Armor (Paladin)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "PALADIN", lvl = 52 })
Perk("Tier 0 set: Battlegear of Valor (Warrior)", "Dungeon Set 1, levels 52 to 58. Pieces drop in Blackrock Spire, Scholomance and Stratholme. Helm from Darkmaster Gandling, legs from Baron Rivendare, chest from General Drakkisath; the other slots drop across the three dungeons.", nil, nil, nil, { class = "WARRIOR", lvl = 52 })
Perk("Tier 0.5 set: Feralheart Raiment (Druid)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. Druids have the most spec choices at each turn-in.", nil, nil, nil, { class = "DRUID", lvl = 58 })
Perk("Tier 0.5 set: Beastmaster Armor (Hunter)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. One spec version.", nil, nil, nil, { class = "HUNTER", lvl = 58 })
Perk("Tier 0.5 set: Sorcerer's Regalia (Mage)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. One spec version.", nil, nil, nil, { class = "MAGE", lvl = 58 })
Perk("Tier 0.5 set: Soulforge Armor (Paladin)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. Three spec versions to choose from.", nil, nil, nil, { class = "PALADIN", lvl = 58 })
Perk("Tier 0.5 set: Vestments of the Virtuous (Priest)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. Two spec versions to choose from.", nil, nil, nil, { class = "PRIEST", lvl = 58 })
Perk("Tier 0.5 set: Darkmantle Armor (Rogue)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. One spec version.", nil, nil, nil, { class = "ROGUE", lvl = 58 })
Perk("Tier 0.5 set: The Five Thunders (Shaman)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. Three spec versions to choose from.", nil, nil, nil, { class = "SHAMAN", lvl = 58 })
Perk("Tier 0.5 set: Deathmist Raiment (Warlock)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. One spec version.", nil, nil, nil, { class = "WARLOCK", lvl = 58 })
Perk("Tier 0.5 set: Battlegear of Heroism (Warrior)", "Dungeon Set 2, level 58 and up. It is a quest reward: turn in all eight Tier 0 pieces over four stages, starting with An Earnest Proposition (Deliana in Ironforge or Mokvar in Orgrimmar) and ending with Lord Valthalak in Upper Blackrock Spire. Two spec versions to choose from.", nil, nil, nil, { class = "WARRIOR", lvl = 58 })

---------------------------------------------------------------------------
-- Tidy-up pass: toys and disguises live together, and "Gear and perks" is split into readable groups.
-- Keys were made when each entry was added, so anything you ticked or tracked stays ticked.
---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- Mounts: every mount the game knows, with where it comes from (MountData.lua)
---------------------------------------------------------------------------
do
    local byName = {}
    for k, z in pairs(Z) do byName[z[1]:lower()] = k end
    -- which drop-down group a mount sits in: its race by the kind of animal, else class, raid or battleground
    local function MountGroup(name, cls)
        local n = name:lower()
        if cls ~= "" then return "Class mounts" end
        if n:find("qiraji") or n:find("razzashi") or n:find("zulian") or n:find("deathcharger") or n:find("frostwolf howler") or n:find("stormpike") then return "Raids and battlegrounds" end
        if n:find("skeletal") then return "Undead" end
        if n:find("horse") or n:find("stallion") or n:find("mare") or n:find("steed") or n:find("palomino") then return "Human" end
        if n:find("ram") then return "Dwarf" end
        if n:find("saber") or n:find("tiger") or n:find("dawnsaber") then return "Night Elf" end
        if n:find("mechanostrider") or n:find("battlestrider") then return "Gnome" end
        if n:find("wolf") then return "Orc" end
        if n:find("raptor") then return "Troll" end
        if n:find("kodo") then return "Tauren" end
        if n:find("galestrider") then return "Zephras Isle" end
        return "Other mounts"
    end
    ns.MOUNT_GROUP_ORDER = { "Human", "Dwarf", "Night Elf", "Gnome", "Orc", "Undead", "Tauren", "Troll", "Class mounts", "Raids and battlegrounds", "Zephras Isle", "Other mounts" }
    for _, m in ipairs(ns.MountData or {}) do
        local spell, name, item, side, lvl, how, cls = m[1], m[2], m[3], m[4], m[5], m[6], m[7]
        local zone
        local zn = how:match(" in ([^%.]+)%.$")
        if zn then zone = byName[zn:lower()] end
        local t = { cat = "mount", key = "mount:" .. spell, name = name, note = how, zone = zone, spell = spell, mountItem = item, mgrp = MountGroup(name, cls),
            fac = side ~= "" and side or nil, class = cls ~= "" and cls or nil, lvl = lvl > 0 and lvl or nil }
        -- a mount you buy: point the arrow at the vendor
        local v = ns.VendorFor and ns.VendorFor(item, side)
        if v then
            t.map, t.x, t.y = v[3], v[4], v[5]
            for k, zz in pairs(Z) do if zz[2] == v[3] then t.zone = k break end end
        end
        add(t)
    end
end

do
    local TOYS = {
        "Alcaz Operative Disguise", "Traveler's Symbols", "Scarlet Hearthstone (reported)", "Scarlet Banner",
        "Savory Whimsyfin Delight", "Krol'dok Battlegear", "Legacy reward: Replica Ironforge Air Rifle (toy)",
        "Everlasting Silvermoon Shimmerwine", "Dwarven Tradeskill Signpost", "Orcish Tradeskill Signpost", "Unleashed Swarm",
        "Piccolo of the Flaming Fire", "Orb of Deception", "World Enlarger", "Steam Tonk Controller", "Snowmaster 9000",
        "Centaur Banner Deployment Device", "Elune's Lantern", "Wand of Holiday Cheer", "Mechanical Greench",
    }
    local UNPLAYABLE = { "Taldramir (not playable yet)" }
    local GROUPS = {
        ["Epic chains"] = { "In Dreams (Tirion Fordring)", "The Battle of Darrowshire", "Linken's Adventure", "The Missing Diplomat",
            "Save the Princess: Blackrock Depths rings", "Skull of Impending Doom", "The Legend of Stalvan",
            "Mor'Ladim, Sven's Revenge and The Embalmer", "Highway Robbery", "Bloodmaster's Ring (Horde, Riverglades)" },
        ["Hidden finds"] = { "Thunder Applejack", "Whispering Horror (XP)", "Malignant Root", "Graverobber's Shovel and Rockslicer",
            "The Bloody Map", "Partners in Crime", "Drunken Dwarf Tavern", "Brother Zendraas", "Ruins of Lordaeron bosses",
            "Blackmaw Pouch", "Campfire blueprints (Journeyman and Expert)", "Rare-spawn pets", "Unsolved mysteries",
            "Kyle's Gone Missing!", "Night Watchman's Torch", "Tidal Charm",
            "Witherbark gong (Arathi Highlands)", "Chain of the Scarlet Crusade (hidden bonus)" },
    }
    local function find(name) for _, e in ipairs(E) do if e.name == name then return e end end end
    for _, n in ipairs(TOYS) do local e = find(n) if e then e.cat = "toy" end end
    for _, n in ipairs(UNPLAYABLE) do local e = find(n) if e then e.cat = "secret" end end
    for g, list in pairs(GROUPS) do
        for _, n in ipairs(list) do local e = find(n) if e then e.grp = g end end
    end
end

---------------------------------------------------------------------------
-- Nothing is listed without a known source: an entry that only says nobody knows where it comes from is left out
---------------------------------------------------------------------------
do
    local MARKS = { "no source is listed", "nobody has found where it comes from", "nobody has found how to get", "source is unknown", "no known source" }
    local kept, hidden = {}, 0
    for _, e in ipairs(E) do
        local text = ((e.note or "") .. " " .. (e.name or "")):lower()
        local none = false
        for _, m in ipairs(MARKS) do if text:find(m, 1, true) then none = true break end end
        if e.name == "Hidden Blade (podcast clue)" or e.name == "Ability: Teleport Dalaran (Alliance Mage)" then none = true end
        if none then hidden = hidden + 1 else kept[#kept + 1] = e end
    end
    for i = #E, 1, -1 do E[i] = nil end
    for i, e in ipairs(kept) do E[i] = e end
    ns.HiddenNoSource = hidden
end
