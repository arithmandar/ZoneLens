# Zone Lens

A lightweight WoW Forever addon that shows a zone's suggested level range and
Fishing skill requirement when you hover over it on Blizzard's world map. It also works when viewing a zone map
itself. The name comes from the game and is localized by the client.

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
tooltip; Shen'dralas and Mount Hyjal are not currently in the fallback table.
Each end of the range uses the game's difficulty color for that level relative
to your character's current level.

- Original-world ranges: [Warcraft Wiki: Zones by level (original)](https://warcraft.wiki.gg/wiki/Zones_by_level_(original)).
- Forever zones: [Zephras Isle](https://warcraft.wiki.gg/wiki/Zephras_Isle) and [Riverglades](https://warcraft.wiki.gg/wiki/Riverglades).
- Map IDs: [OpenMap Forever level data](https://github.com/openmap-world/openmap/blob/main/OpenMap/Data/Forever/Levels.lua).

## Fishing skill

The tooltip also shows the Fishing skill needed to fish in a zone and the skill
at which fish no longer get away, such as `Fishing 130-225`. Capital cities
show their Fishing requirement even though they have no level range. If some
waters in a zone are harder, their threshold follows in parentheses, for
example Jaguero Isle in Stranglethorn Vale, Jademir Lake in Feralas, and three
spots in Azshara.

When your character knows Fishing, each value is green if your effective skill
(including pole, lure and gear bonuses) meets it, and red if it does not.
Riverglades, Shen'dralas and Mount Hyjal have no Fishing data yet.

- Fishing values: [Wowhead: Fishing requirements by zone in Forever](https://www.wowhead.com/forever/guide/professions/fishing/overview-leveling).

## Development

Run `lua tests\ZoneLensTest.lua` from the addon folder. The tests mock the
WoW UI; an in-game check is still needed for actual map behavior and layout.

## License

Zone Lens is licensed under the GNU General Public License, version 2 or
any later version (GPL-2.0-or-later). See [LICENSE](LICENSE) and
[NOTICE](NOTICE).
