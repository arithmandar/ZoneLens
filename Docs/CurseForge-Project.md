# Zone Lens

See a zone's suggested level range and gathering skill requirements without
leaving the world map.

Zone Lens is a lightweight addon for **WoW Forever**. Hover over a zone on
Blizzard's built-in world map to see its name, suggested level range, and the
skill you need for Herbalism, Mining, Skinning and Fishing there. It also
works while viewing a zone's own map.

## Features

- Displays suggested levels in a tooltip as you hover over a zone.
- Colors each level according to its difficulty relative to your character.
- Shows the Herbalism, Mining, Skinning and Fishing skill needed in each
  zone, colored green or red against your own skills.
- Lets you show or hide each gathering profession in the options panel;
  all are enabled by default.
- Hides tooltips on zone maps after 2 seconds by default. The options panel
  lets you change this to 1–5 seconds; continent map tooltips stay visible
  while hovered.
- Shows the Fishing requirement for capital cities, and notes harder waters
  within a zone.
- Uses the zone names provided by your game client.
- Uses the game's level range when available, with fallback ranges for
  original-world zones, Zephras Isle, and Riverglades.

## A note on level ranges

Fallback ranges are approximate guides, not guarantees of creature or quest
levels. Cities and zones without reliable range data do not show a level
line. Shen'dralas and Mount Hyjal are not currently in the fallback table.

## A note on gathering skills

- **Herbalism and Mining** show the lowest and highest herb or ore vein found
  in the zone.
- **Skinning** is worked out from the zone's level range: 1 skill up to level
  10, (level - 10) x 10 for levels 11-20, and level x 5 above that.
- **Fishing** shows the skill needed to fish there and the skill at which
  fish no longer get away. Harder waters, such as Jaguero Isle in
  Stranglethorn Vale, follow in parentheses.

Values are based on Wowhead's WoW Forever profession guides. Riverglades uses
community-recorded data and may change. Shen'dralas and Mount Hyjal do not have
Herbalism, Mining or Fishing data yet.

## Installation

Install with the CurseForge app, or extract the `ZoneLens` folder into
`World of Warcraft\_forever_\Interface\AddOns`. The `ZoneLens.toc` file
should be directly inside that folder. If you installed the earlier
`ZoneLevels` folder, remove it to avoid loading both copies. Restart the game
or use `/reload`, then open the world map and hover over a zone.
