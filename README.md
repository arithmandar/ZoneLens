# Zone Lens

A lightweight WoW Forever addon that shows a zone's suggested level range and
gathering skill requirements when you hover over it on Blizzard's world map.
It also works when viewing a zone map itself. The name comes from the game and
is localized by the client.

On a zone map, the tooltip disappears after two seconds by default. Change its
duration from one to five seconds in the Zone Lens option panel. Move off the
map and back, or hover over another zone, to show it again. Continent map
tooltips stay visible while hovered.

For example, hovering over Stranglethorn Vale shows:

```text
Stranglethorn Vale
Level 30-45
Herbalism 85-210
Mining 65-230
Skinning 150-225
Fishing 130-225 (some waters: 300)
```

## Installation

Copy this folder as `ZoneLens` to
`World of Warcraft\_forever_\Interface\AddOns\ZoneLens`, with
`ZoneLens.toc` directly inside it. If you installed the earlier `ZoneLevels`
folder, remove it to avoid loading both copies. Restart the game or run
`/reload`, open the world map, and hover over a zone.

The interface number targets Forever 1.60.1. If your client has a newer build,
the addon may need an updated interface number in the TOC.

## Level ranges

The addon uses the client's range when available. Forever currently may return
zeroes, so the addon falls back to approximate ranges for original-world zones,
Zephras Isle, and Riverglades. These are guides, not guaranteed creature or
quest levels. Cities and zones without reliable range data show no level
line; Shen'dralas and Mount Hyjal are not currently in the fallback table.
Each end of the range uses the game's difficulty color for that level relative
to your character's current level.

- Original-world ranges: [Warcraft Wiki: Zones by level (original)](https://warcraft.wiki.gg/wiki/Zones_by_level_(original)).
- Forever zones: [Zephras Isle](https://warcraft.wiki.gg/wiki/Zephras_Isle) and [Riverglades](https://warcraft.wiki.gg/wiki/Riverglades).
- Map IDs: [OpenMap Forever level data](https://github.com/openmap-world/openmap/blob/main/OpenMap/Data/Forever/Levels.lua).

## Gathering skills

Below the level range, the tooltip lists the skill needed for each gathering
profession, in this order. Each can be turned off in the Zone Lens option
panel; all are enabled by default.

- Herbalism: the lowest and highest herb that grows in the zone.
- Mining: the lowest and highest ore vein in the zone.
- Skinning: worked out from the zone's level range. Creatures up to level 10
  need 1 skill, levels 11-20 need (level - 10) x 10, and higher levels need
  level x 5.
- Fishing: the skill needed to fish there and the skill at which fish no
  longer get away, such as `Fishing 130-225`. Harder waters follow in
  parentheses: Jaguero Isle in Stranglethorn Vale, Jademir Lake in Feralas,
  and three spots in Azshara.

A profession is left out when the zone has nothing to gather for it. Capital
cities have no level range, so they show only Fishing, plus Mining in Thunder
Bluff, when those professions are enabled. If no enabled information is
available, no tooltip is shown. When your character knows a profession, each
value is green if your effective skill (including tool, lure and gear bonuses)
meets it, and red if it does not.

Shen'dralas and Mount Hyjal have no Herbalism, Mining or Fishing data yet.

Wowhead's guides do not list Riverglades yet, so its values come from community
data and may change:

- Herbalism and Mining: herbs and veins recorded by
  [ForeverDB](https://www.foreverdb.app/en/forever/zones/riverglades/gathering),
  with the skill for each taken from Wowhead's guides below.
- Fishing: the 225 threshold is listed by
  [WoW Forever](https://wowforever.info/professions/fishing), which groups
  Riverglades with zones such as Stranglethorn Vale. The minimum of 130 is the
  value Wowhead gives for that group.

Sources for the other zones:

- Herbalism: [Wowhead: Herbalism in Forever](https://www.wowhead.com/forever/guide/professions/herbalism/overview-leveling).
- Mining: [Wowhead: Mining in Forever](https://www.wowhead.com/forever/guide/professions/mining/overview-leveling). Felwood veins come from [ForeverWoW's mining page](https://foreverwow.com/professions/mining/), which lists Wowhead's Forever records.
- Skinning: [Wowhead: Skinning in Forever](https://www.wowhead.com/forever/guide/professions/skinning/overview-leveling).
- Fishing: [Wowhead: Fishing requirements by zone in Forever](https://www.wowhead.com/forever/guide/professions/fishing/overview-leveling).

## Development

Translations are in `Locales`, one file per locale, loaded through
`Locales/Locales.xml`. `enUS.lua` provides the fallback strings and must load
before the other locale files.

Run `lua tests\ZoneLensTest.lua` from the addon folder with Lua 5.1. The tests mock the
WoW UI; an in-game check is still needed for actual map behavior and layout.

## License

Zone Lens is licensed under the GNU General Public License, version 2 or
any later version (GPL-2.0-or-later). See [LICENSE](LICENSE) and
[NOTICE](NOTICE).
