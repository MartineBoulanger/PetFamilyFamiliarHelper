# Pet Family Familiar Helper

A World of Warcraft Retail addon that shows which pet families still need a win against each opponent. Target a trainer or type `/pffh` to check your progress before choosing a team.

## Reading the tracker

The overview shows five achievements at a time, each with a progress bar and a completion percentage. Use the mouse wheel or scrollbar to browse the list. Select an achievement to open its grid.

- **Rows** show opponents. For Family Brawler, each row represents a PvP win instead.
- **Columns** show the ten pet families. A bright icon means the win is recorded. A faded icon means that combination is still open.
- **Totals** show wins per family. A green check mark means that family’s achievement is complete. Hover over a total to see the in-game achievement tooltip.

Some achievements require fewer wins than there are opponents. For example, Family Familiar requires 12 wins per family across 15 trainers. If a column already has a green check mark, you can skip its remaining faded icons.

Select **Back** to return to the same place in the list.

## Installation

1. Download and extract the ZIP. If you downloaded the source from GitHub, rename the extracted addon folder to `PetFamilyFamiliarHelper`.
2. Place the folder in `World of Warcraft/_retail_/Interface/AddOns/`.
3. Check that the file path ends in `AddOns/PetFamilyFamiliarHelper/PetFamilyFamiliarHelper.toc`. If you see two nested addon folders, move the inner one up a level.
4. Start WoW and enable **Pet Family Familiar Helper** in the AddOns menu.

## Commands and controls

| Action                                 | Result                                                             |
| -------------------------------------- | ------------------------------------------------------------------ |
| `/pffh`                                | Open or close the tracker                                          |
| `/pffh options`                        | Open the addon settings                                            |
| `/ffh`                                 | Same as `/pffh` when the addon FamilyFamiliarHelper is not enabled |
| Drag the title bar                     | Move the window                                                    |
| Left-click the minimap button          | Open or close the tracker                                          |
| Right-click the minimap button         | Open settings                                                      |
| Shift + right-click the minimap button | Reset the tracker window to the center of the screen               |
| Drag the minimap button                | Move it around the minimap                                         |

The minimap button is optional and hidden by default. Enable it with `/pffh options`.

## Settings

By default, targeting a relevant opponent outside combat opens the tracker if you still need wins. You can turn this off or limit it to once per opponent until you select a different eligible opponent.

You can also require Shift to move the window, keep it open when pressing Escape, or hide overview tooltips. Settings and window position are shared across characters and saved between sessions.

## Supported achievements

| Group           | Achievements                                                                             |
| --------------- | ---------------------------------------------------------------------------------------- |
| Original series | Family Familiar, Family Fighter, Family Brawler, Family Battler, Family Exorcist         |
| Dragon Isles    | Family Familiar of Dragon Isles, Family Battler of Zaralek Cavern                        |
| Khaz Algar      | Family Battler of Khaz Algar, Family Battler of Undermine                                |
| Earlier regions | Family Battler of Northrend, Eastern Kingdoms, Kalimdor, Outland, Cataclysm and Pandaria |

The addon lists 14 achievements on Retail 12.1.5 and 12.1.7. Family Battler of Pandaria becomes the 15th on Retail 12.2.0 and later.

## Reporting issues

When opening a GitHub issue, include your WoW version, addon version, game language and steps to reproduce the problem. For incorrect progress, include the achievement, opponent and pet family so the result can be checked against the in-game achievement panel.

## Credits

Developed by **FwenTheHunter**. This is an independent project.
