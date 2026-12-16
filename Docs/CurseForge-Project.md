# Zone Lens

See a zone's suggested level range and gathering skill requirements without
leaving the world map.

Zone Lens is a lightweight addon for **WoW Forever**. Hover over a zone on
Blizzard's built-in world map to see its name and suggested level range. It
also works while viewing a zone's own map.

## Features

- Displays suggested levels in a tooltip as you hover over a zone.
- Colors each level according to its difficulty relative to your character.
- Shows the Herbalism, Mining, Skinning and Fishing skill needed in each
  zone, colored against your own skills.
- Uses the zone names provided by your game client.
- Uses the game's level range when available, with fallback ranges for
  original-world zones, Zephras Isle, and Riverglades.

## A note on level ranges

Fallback ranges are approximate guides, not guarantees of creature or quest
levels. Cities and zones without reliable range data do not show a level
line. Shen'dralas and Mount Hyjal are not currently in the fallback table.

## Installation

Install with the CurseForge app, or extract the `ZoneLens` folder into
`World of Warcraft\_forever_\Interface\AddOns`. The `ZoneLens.toc` file
should be directly inside that folder. If you installed the earlier
`ZoneLevels` folder, remove it to avoid loading both copies. Restart the game
or use `/reload`, then open the world map and hover over a zone.
