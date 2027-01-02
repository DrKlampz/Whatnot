# Changelog

## 0.5.18

- Changed: the "is close by" notice is now only for library books you are missing. Mounts, quest givers, quest chains, pets, toys and gear no longer set it off. They are all still in the list, and anything you track still shows on the map and the arrow.
- Fixed: the list window came up empty after the character, Show and Sort pickers (a tooltip on the pickers broke building the rest of the window). Everything shows again.

## 0.5.17

- New: the tracker window has a small x in its corner. It hides the tracker and everything you track keeps showing on the map, minimap and arrow. Bring the tracker back with the Tracker button in the list or the "Show the tracker" option.

## 0.5.16

- Changed: "Waypoint type" is now just the game waypoint arrow or None. The other arrow choices are gone, and a saved choice of one of them becomes the game waypoint.

## 0.5.15

- New: the choices inside the Show, Sort and character drop-downs now have tooltips saying what each one does.
- New: every row in the options window (checkboxes, sliders, choices, color swatches, buttons and text boxes, including the Look tabs) has a hover tooltip. Whatnot's own options explain what they do; the look settings get a plain line on how to use the control.

## 0.5.14

- New: every control in the list window now has a hover tooltip: the character picker, Show and Sort, the two filter tick boxes, Closest to me, My alts, Track all shown, Untrack all shown, Add my own, Go to next, Tracker, Options, the progress bar and the close buttons. In My alts, hover a character to see their counts for each kind. Entries already had tooltips.

## v0.5.13

- Changed: the Mounts list is now grouped into drop-downs: Human, Dwarf, Night Elf, Gnome, Orc, Undead, Tauren, Troll, class mounts, raid and battleground mounts, and Zephras Isle. Click a group to open or close it; each shows how many you have. They start closed.
- Changed: anything with no known source is no longer listed, in any category (33 mounts plus 5 other entries: the "Mounts with no known source yet" note, the Hidden Blade clue, the battle mage sword, the wide-brimmed fishing hat and the Alliance Mage Dalaran teleport). They come back when a source is found.

## v0.5.12

- New: a Mounts list. Every mount in the game, with where to get it (vendor and town, drop, quest), whether it is for your faction and class, and the riding level it needs. Whatnot ticks the ones you already have and shows "Mounts: 12 of 60" so you can see how many are left; it also works for your other characters in the alts window.
- Changed: hovering a mount, book, toy or any other item in the list now shows the game's own tooltip for that item (or the spell, for class mounts), then Whatnot's lines under it (where to get it, who finished it, your progress).
- New: anything a vendor sells now shows its price in the tooltip (with the vendor and town), and mounts you can buy point the Go arrow at that vendor.
- Fixed: the Mounts section of Gear and perks listed other classes' mount quests (a warrior saw Paladin and Warlock rows). It now shows only yours, and the separate "Riding you missed" row is folded into the Paladin and Warlock mount entries. The Forsaken Paladin epic mount row is now called "Epic mount (Horde Paladin)".

## v0.5.11

- New: Winter Veil (December 15 to January 2): the Wand of Holiday Cheer and Mechanical Greench toys, the Red and Green Winter Hats (with the dungeon bosses that drop them best), and the seasonal vendor patterns, Disguise Kit and Greench quest.
- Updated: the Barrow Deeps secret (Sonya's Darkened Glaive and Quel'Shalla) now lists the whole chain: Maerion Thaelemaches in Hyjal, Lorekeeper Lydros in Dire Maul, then the secret boss Umbrinoth.
- New: the Witherbark gong in Arathi (mallet, Goliath and Goliath's Wristguards quest) and the hidden self-resurrect bonus of the Scarlet Crusade mail set.
- Fixed: characters with two-part names (like Dr Flamel) are now handled in the update check, so you are never mistaken for someone else, and the issue report's Discord text shows your whole name.

## v0.5.10

- Updated: the three whelp pets (Tiny Crimson, Dark and Tiny Emerald) now say which creatures drop them, from the latest ForeverDB data.

## v0.5.9

- Fixed: the Whirlwind weapon (Warrior) entry now ticks itself when you have finished the Whirlwind Weapon quest. It was never linked to the quest, so you had to tick it by hand.
- New: the Big Bauble Bag (22 slots) in Bags and storage. It is the reward for The Wild King Must Die, the last of three quests from Jereman in the Hyjal Summit raid, added by the December 17 hotfix. If you killed the Wild King before the hotfix, Rix Xizzix in Booty Bay hands you the bag. It ticks itself once the bag is in your bags or bank.
- New: twelve more bags in Bags and storage that had been left out: Gnoll Hide Sack, Large Rucksack, Murloc Skin Bag, Snakeskin Bag, Fel Steed Saddlebags, Sturdy Lunchbox, Pumpkin Bag, Supply Bag, Ribbly's Bandolier and Quiver (Hunters), and the Small Soul Pouch and Box of Souls (Warlocks).
- New: 22 pets that had been left out: Arctic Hare, Brown Rabbit, Brown and Red Ground Squirrel, Eagle Owl, Jungle Boa, Plagued and Undercity Cockroach, Prairie Wolf Pup, Shadowgale Squirrel, Corrupted Kitten, Bronze Whelpling, Flowery Lashling, Hippogryph Hatchling, Wilted Lashling, the four Winter Veil present pets, Peddlefeet, Jubling and Bitter Baitling.
- New: eleven toys that had been left out (Everlasting Silvermoon Shimmerwine, the Dwarven and Orcish Tradeskill Signposts, Unleashed Swarm, Piccolo of the Flaming Fire, Orb of Deception, World Enlarger, Steam Tonk Controller, Snowmaster 9000, Centaur Banner Deployment Device and Elune's Lantern), and the new Barrow Deeps secret chain (Sonya's Darkened Glaive and Quel'Shalla).

## v0.5.8

- Fixed: "Nearest first" (and the Closest to me button) only measured things in the zone you are standing in; everything in other zones was left in guide order. It now measures the straight-line distance across the continent, so the nearest zones come first, and things on another continent come last.
- Fixed: a book you tick no longer vanishes at once while "Hide finished" is on. It stays in the list, greyed, until you reopen the window or change the filter, so a mis-click can be undone.
- Changed: with "Hide finished" off, finished entries now sort to the bottom of "Nearest first", and far-away things say "other continent" instead of a huge number of kilometers.
- Changed: ticking something off that you were tracking now stops tracking it, so a finished book no longer stays on the map and keeps the arrow.

## v0.5.7

- Updated: the Dawn Waker secret was solved on December 10, so the last steps are now in the list: the Arcanum of Binding in Dire Maul North, Prince Tortheldrin's note, and forging Eluvi'tor at Altairus' lair on Zephras Isle with a group. Earlier steps were corrected too: the Star of Elune takes four players (not five), the Abyssal Mote only needs the chain up to The Name of the Beast, and Mordent needs the Befouled Water Globe in your bags.
- New: the Shen'dorei Wisp pet, the reward at the end of the Dawn Waker secret.
- Updated: Kyle's Gone Missing! now says what the quest asks for (find Tender Strider Meat and use it to lure Kyle home).
- Updated: the 25-book library reward needs character level 30 (it was listed as 35), and Truthseeker's Bow needs level 40.
- New: the hidden pets that were missing: Prairie Chicken, Wild Chicken, Weevil K. Neevil, Minimule, Condor Hatchling, Tallstrider Hatchling, Minfernal, Spawn of Grubthor and Frosty Lashling, each with how to get it.
- Updated: the White Kitten is sold by Xaphod Bizznox in Stonetalon Mountains (71.4, 99.4), limited stock, for both factions. Lil Timmy in Stormwind is not confirmed.
- Updated: the Strahnbrad mystery is marked solved (level 25, Ancient Fire Elemental fight and a caster cloak). The rare-spawn pets entry now names the rares.
- Updated: notes on Ataeric: On Arcane Curiosities (some guides say it is not confirmed yet) and a second spot for Secrets of the Dreamers.

## v0.5.6

- Fixed: the top of the window was crammed. The title, the faction note ("Horde (detected)"), Closest to me, My alts and the character picker were all squeezed onto one line and the faction note sat on top of My alts. The buttons and the character picker now have their own row, the faction note is on the title row, and everything below moved down to fit.

## v0.5.5

- Fixed: the shared Welcome and What's new windows now wear the same look as every other window (faction colors, crest, close button) instead of a plain dark box. They are also listed with the other windows in the look options.

## v0.5.4

- New: Update check: each addon now tells you in chat, once, when a newer version is out. Players running it share their version with guildmates and group members, and anyone with an older copy is told. Nothing is sent to any website.

## v0.5.3

- Fixed: pets you own were not being found at all on this game (it showed 3 of 41 when the pet journal had 11). Whatnot now reads the pet journal, so every owned pet ticks itself.

## v0.5.2

- Fixed: the Excitable Slime pet kept showing as something you still need after you had already unlocked it. It is now ticked off from its quest (WRIGGLE) being done.
- Fixed: the same kind of miss for other things that come from a single quest (starter bags such as Book Bag and Collecting Basket, Silver of the Waves, Dawn Waker 2, Hyjal Postal Satchel and more, 24 in all). They now tick themselves from the game's own finished-quest record, even for quests you finished before installing Whatnot.

## v0.5.1

- New: a "Closest to me" button in the window. It finds the nearest thing you still need, whether or not you were tracking it, starts tracking it and points the waypoint at it.
- New: a "My alts" button that opens all your characters side by side with how many books, pets, secrets and bag steps each has done. The character list at the top also shows each one's total progress.

## v0.5.0

- New: Whatnot now tells you when a book, pet, toy or other collectable you do not have yet is close by, with a chat line, a message in the middle of the screen and the sound, so you can grab it while you are there. It warns once per thing and again only after you have walked away and come back.
- New: under Options and looks > Notices you can choose what it warns about (everything, books, pets and toys, only what you track), how close counts (40 to 350 yards), turn the screen message off, or have it point the waypoint at the thing
- New: Riding you missed (paladins and warlocks can get Journeyman Riding free from Danitha Morr, Lord Grayson Shadowbreaker, Zevrost or Ursula Deline; Apprentice Riding now comes with the class mount; Skyborne riding discount) and Craftsman's Writs, from the Dec 8 hotfixes
- Changed: the class mount entries name the epic mount quests the patch notes mention
- New: one welcome window and one What's new window for all of the add-ons (type /myaddons or /whatsnew to open them again), and a one-window health overview in the issue log
- New: every window now wears your faction's look out of the box (red for Horde, blue for Alliance, with the faction crest) with the plain X close button, and window looks are synced between windows by default
- New: much more artwork to pick from under Options and looks > Artwork: crests, dividers, banners and edge borders in fret, cloud, Celtic, scroll, flourish, geometric and circuit-board styles
- New: Options and looks sliders for extra window width and height (windows are a little roomier by default), and for how far the edge ornaments stop short of the corner pieces; they fade out toward their ends
- Fixed: windows no longer show through each other, the divider under the title no longer cuts through the controls below it, long option labels no longer run into the next row, and the docked Options and Look tabs no longer sit on the title banner

## v0.4.11

- Changed: "Oddities" is now "Toys and disguises" and holds the toys and disguises (Alcaz disguise, Traveler's Symbols, Scarlet Hearthstone and Banner, Whimsyfin Delight, Krol'dok Battlegear, the Ironforge Air Rifle) so it is no longer empty for Horde
- Changed: "Gear and perks" has new groups, Epic chains and Hidden finds, and rows drop wording the group header already says, so names are no longer cut off
- Fixed: duplicate entries removed (Riverglades black market, Hidden Blade, Tidal Charm, the Rogue poisons and Comprehend Scroll lines); Ta'shkal and Mystmane now show only for Hunters

- New: campfire blueprints, the Blackmaw Pouch, Krol'dok Battlegear, the Tidal Charm, the rare-spawn pets, the Mystmane hunter bear, and an Unsolved mysteries entry

## v0.4.10

- New: more hidden quests and unlocks: Highway Robbery, Cloak of the Divine Storm, the Rogue secret quests, and the classic epic chains (In Dreams, Darrowshire, Linken's Adventure, The Missing Diplomat, the Blackrock Depths rings, Skull of Impending Doom, Stalvan, and the Duskwood graveyard chains), plus the two unplayable clues, Hidden Blade and Taldramir

## v0.4.9

- New: a Professions and unlocks list: camp objects and the faction camps, Waylaid Crates and the Favor vendor, skill 300 certifications, Legacy perks, trainers, racials, the Rogue poisons questline and the Mage Comprehend Scroll
- New: the Cozy Sleeping Bag chain now has its "hand in the note" step at the other faction's plank, so it is 7 steps. The tracker, arrow and waypoint follow you from step to step on their own, and the arrow warns you if you are under level 30 for the Loch Modan dam
- New: more secrets (Primeval Elemental's chamber, Riverglades Black Market, Scarlet Banner, Traveler's Symbols, Hyjal Postal Clasp, Study the Well), the Ta'shkal hunter tame, the Cenarion Herb Bag pattern, and the Singed Note chain for the Strahnbrad mystery
- Changed: the tracker is wider, rows grow to fit their text, and it shows the short version (hints stay in the hover tooltip). The Sort button is hidden on the sleeping bag chain, which is always in guide order
- Updated notes from the Nov and Dec hotfixes: the sleeping bag works in more spots but not while mounted, the Paladin and Warlock class mounts also give Journeyman Riding, and Tauren Cultivation works on Mageroyal

## v0.4.8

- Fixed: typing a color code in the color picker's box and pressing Apply gave an error on this client; it now sets the color
- New: 24 more corner pieces to choose from under Options and looks > Artwork > Corner pieces: Chinese fret, cloud and wave, Celtic knots, scrollwork, flourishes and geometric styles

## v0.4.7

- Fixed: the list window failed to build on first open (blank list, wrong height, shared look not applied) because the Horde/Alliance note was anchored to the character picker incorrectly. Build and draw errors are now reported in /issues

## v0.4.6

- New: the issue window (/issues) has a "Copy for Discord" button: it puts the issues in a message ready to paste into a Discord DM (add-ons cannot reach Discord themselves). Routine records such as a throttled auction house or a sound that played are filed under Notes, not counted as issues

## v0.4.5

- Changed: the Look options window is roomier, so the controls no longer crowd each other

## v0.4.4

- New: crests for the window watermark. Pick one from the watermark/emblem list in the Look options: the Horde and Alliance crests, the Alliance lion, Kirin Tor, a Horde symbol, and a crest for every race (Human, Dwarf, Night Elf, Gnome, Draenei, Worgen, Orc, Troll, Tauren, Forsaken, Blood Elf, Goblin, Pandaren). The race and faction crests always show in their own colors

## v0.4.3

- Fixed the top right of the window: the faction note ("Horde (detected)") drew on top of the character picker whenever the window look moved the title. It is now fixed to the left of the picker
- Fixed: finished quests were never read correctly. When the game listed them as a plain list of quest numbers, the add-on took each number's place in the list as the quest number, so it checked quests 1 to 355 whatever you had done, and your finished quests never ticked anything (books and gear included). It now reads the real quest numbers

## v0.4.2

- Fixed: talking to an NPC could throw "attempted to index a table that cannot be indexed with secret keys". When the game hides the NPC's name, Whatnot now treats it as no name instead of using it
- The issue log now keeps notes (things that are not problems) apart from issues, under a Notes button

## v0.4.1

- Gear and perks can now be split by section: the Show menu lists General, Fishing, Mounts, Legacy rewards, All classes and each class under it, and picking one shows only that section. Gear and perks always lists every class (it no longer hides other classes), and each entry shows which of your characters have finished it, in the row and the tooltip
- Fixed the top right of the window: the faction note no longer sits on top of the character picker, it is next to the title now

## v0.4.0

- Curiohound is now **Whatnot**. Same add-on, new name: the folder is Whatnot, the commands are /whatnot and /wn (/ch still works), and your list, ticks and settings are kept in a new saved file called Whatnot. To keep progress from Curiohound, copy `Curiohound.lua` to `Whatnot.lua` in WTF\Account\(your account)\SavedVariables and change the first word inside the file from CuriohoundDB to WhatnotDB, then delete the old Curiohound folder
- New Oddities category with the Replica Dartol's Rod of Transformation chain (Alliance, Ashenvale)
- Gear and perks is grouped under headers: General, Fishing, Mounts, Legacy rewards, All classes, then each class
- An empty list now tells you when the faction filter is the reason

## v0.3.9

- Fixed an error in Shadowfang Keep: the game can return a list of finished quests it will not let an add-on walk through, and the librarian check now copes with that

## v0.3.8

- Fixed: characters with two-part names (like "Dr Flamel") all shared one set of progress. Each character now keeps its own
- Progress is per character; only things that unlock for the whole account (the Legacy reward toy, tabard and bear mount) are shared

- A character picker at the top of the window: look at any of your characters' collections, each with its own progress, tracking and bars (read-only for the others)

## v0.3.7

- Redrawn anarchy symbol with a hand-brushed, worn look

## v0.3.6

- Gear and perks now lists class-only quest rewards and abilities for every class: starter weapons, class armor quests, demon and totem quests, druid forms, new abilities, Rhok'delar, the Skyfury set, the Sunken Temple quest, and the Tier 0 and Tier 0.5 armor sets for all nine classes

## v0.3.5

- New background symbols: sword, crossed swords, shield, sun and paw print
- The background symbol can now be rotated and mirrored

## v0.3.4

- New background symbols: Celtic cross, anarchy, peace sign, skull and crossbones, radiation, atom, infinity, lightning bolt, anchor, Helm of Awe, valknut, Eye of Providence, triskele and fleur-de-lis
- The background symbol can now be moved left, right, up and down, and resized
- Picking a color for a piece of artwork now turns its own-color option on, so the color changes at once

## v0.3.3
- Every piece of artwork (corners, crest, edge pattern, title banner, divider, middle emblem) can now have its own color. New "Your file" emblem slots show your own faction, race and city images from the Media folder.

## v0.3.2
- More emblems: religious, Wiccan, Pagan, Druid, Satanic and occult symbols from many faiths, and the names are tidied.
- The artwork can have a color of its own (Artwork section): corners, crest, edges, banner, divider and the middle emblem.
- The close button in the top right can be restyled (the game's X, boxed, plain, red, filled or hidden) with its own size and color.
- The game-icon emblems (faction crests, race and city icons) are removed; looks that used them show your class emblem.
- Fixed the list preview staying open after a pick; the divider under the title no longer runs through the search row.

## v0.3.1
- Emblem list: Pinnacle star, Sunburst, Crown, Crossed swords, Flame and Compass rose; the game's own race sigils and city banners (Stormwind, Orgrimmar and the rest); religious symbols (cross, Celtic cross, Star of David, crescent and star, Wheel of Dharma, yin and yang, ankh, lotus, hamsa, triquetra, torii gate).
- Pointing at an entry in the emblem, corner, crest, edge, banner and divider lists shows a small preview of it.
- The Horde and Alliance crests use the game's round PvP emblem; the title banner is centered with the title.

## v0.3.0
- Gradients: pick both colors, each end's opacity, vertical, horizontal, diagonal, middle-out or center-to-borders, over or instead of the background texture; plus a theme with its own emblem, corners, crest and edge for every talent spec, and a "My spec" automatic theme.
- Look profiles: save your look under a name and switch between saved looks at any time; every character remembers which profile it wears (Look panel, top).
- World of Warcraft flavored art, all optional: nine class themes (Warrior to Druid) with an original emblem, corner pieces, crest and colors for each class, plus a "My class (automatic art)" theme that picks yours; Blue and gold kingdom, Red and iron war camp, Moonlit grove and Plaguelands themes; new spiked corners, horn, crescent and skull crests, and an iron spike edge. The emblem in the middle of the window can also show your class or your talent tree using the game's own icons. Find them in the window options under Colors > Theme and Artwork.
- More optional artwork for the window box: ornament strips along the edges (rope, chain, pearls, runes, vine), a banner behind the title (ribbon, riveted plaque, scroll, jeweled plate), a divider with an ornament under the title, and a faint emblem in the middle of the window (compass rose, shield, laurel wreath, star, runic rings). All in the new Artwork section of the window options; the eight art themes now use them, and the crest sits above the top edge.
- New optional artwork in the window look: seven textured backgrounds (wood planks, aged paper, arcane starfield, runed slate, riveted iron, damask tapestry, dragon scales), five carved corner pieces (filigree, vines, runes, iron plates, arcane sigil), four crests for the top edge (winged, jeweled, scrollwork, crown), and eight ready-made art themes (Arcane library, Dwarven forge, Elven glade, Old tome, Runestone, Royal court, Dragonscale, Oak lodge). Pick them in the window options (Colors > Theme, Background, Border > Corner artwork and Crest). Everything is off until you choose it and syncs between your add-ons like the rest of the look.
- The minimap button now uses the add-on's own icon instead of a stock game icon.
- Issue recorder: Ctrl-click the minimap button (or type /issues) to see any errors or blocked actions this add-on logged, with a built-in self-test.
- A better tooltip on every entry: icon and name, a colored type and status line, class, faction and level, then Where, Quest and item, How to get it (long steps split into short lines), Reward, and library or chain progress.
- A small spinning 3D model appears beside the tooltip for pets and tames, so you can see what one looks like before you chase it. It works for the Ghost Saber and Broken Tooth now, and for any companion pet once you have owned it. Others say 'not available yet' until their creature ids are added.
- Fishing gear you have to find: the Blump pole, Nat Pagle's FC-5000, the Big Iron pole, the Stranglethorn Fishing Extravaganza hats, boots, line and Arcanite pole, Nat Pagle's quest, and more lures and drops.
- More to collect: the Legacy reward track (air rifle toy, tabard, Spectral Bear mount), how your first mount works, the mounts nobody has found a source for yet, the Horde Riverglades ring and the Broken Tooth hunter tame.
- More collectibles: 13 more companion pets with known sources (whelps, Zephras and Riverglades pets, Engineering and Tailoring pets), the unsolved Stone Key trail, Among the Faithful, the Hidden Blade clue, the Zephras Galestriders and the Pack Kodo.
- More class secrets: the Skyborne Mage wand and Warrior shield, the unsolved Mage battle sword, the new Horde Paladin quest rewards, the Alliance Shaman fire quest, the level 60 epic mounts for Warlock and Paladin, and Kyle's Gone Missing in Mulgore.
- New: class secrets and class-only rewards in Gear and perks, shown only for that class. Hunter ghost tames (Ghost Saber from the cat figurines, Coldrasp, Ghostfang, Ghostmaw), the Rogue Eye of Bhossca chain, the Warrior, Shaman, Mage, Warlock and Alliance Paladin weapon quests, and the free class mounts.
- New: how to get your first mount for free as a Human (pick up the 'Your First Horse' quest in Menethil Harbor instead of Elwynn Forest to get the Black Stallion).
- New: the full Dawn Waker secret, step by step. It starts with the Ancient Heirloom ring on Zephras Isle (Thendal Village), then the Night Watchman's Torch, the hilt, the sword Eluvi'ana, the Befouled Water Globe, the Highborne Spirit and Narassin's Tome, the three cleansing materials, the Hyjal ritual and Prince Tortheldrin. Each step has its spot, level and notes, and is ticked automatically when the item is in your bags.
- New: the Dawn Waker secret that starts with the Ancient Heirloom ring on Zephras Isle is now a full step-by-step chain under Secrets: the ring, the Duskwood torch, the hilt, Eluvi'ana, the water globe, the Highborne Spirit and tome, Mordent Evenshade, the three cleansing materials, the Hyjal ritual and Prince Tortheldrin, each with its spot, level and what to carry. Ashenvale added as a zone.
- The tooltip on each list entry now shows far more: what kind of collectible it is, where it is (zone, spot and map coordinates), the level and faction it needs, the quest and item behind it, how to get it, what it rewards, and for library books how many are handed in, the next library reward and who to hand it to.
- Removed the add-on-to-add-on theming hooks and cross-add-on names from the window look code; the shared look sync between your add-ons works the same.
- Books in your bags are now matched by name ignoring punctuation and capitals, and a book that leaves your bags right after a quest was handed in counts as turned in, not only at the librarian. Curiohound also records what is in your bags and what you hand in (saved data: bagDump, turnLog, bagLog) so odd names can be sorted out.
- The "Pulse the flair" option now also pulses the edge finish (soft, bevel, double line and glow), not just the corner studs.

## v0.2.4
- Look sync: the first time your add-ons meet, they now all take on the same look right away instead of waiting for you to change something.

## v0.2.3
- Your custom look is now shared with your other add-ons: change colors, background, border or opacity in one and the rest follow (the newest change wins). It is on by default; untick "Sync my look with my other add-ons" in the Look window to turn it off.
- The tracker is hidden while the world map is open (switch it back on in Options > Tracker).
- The main window now sits above the tracker, so the tracker no longer draws over the book list.

## v0.2.2
- Every library book is now linked to its hand-in quest by name, so turning one in (or having done it before) ticks that exact book.

## v0.2.1
- Linked the CurseForge and Wago projects. Library books are now matched to your finished quests, the library line shows how many books you have turned in, and the scan records details to help match old turn-ins.

## v0.2.0
- First public release: library books, Cozy Sleeping Bag chain, early big bags, perks, pets and secrets, with auto-detected progress, an on-screen tracker with travel hints, and map and minimap pins.
