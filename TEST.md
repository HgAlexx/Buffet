# In-Game Parsing Test Items

Use this list to exercise Buffet's tooltip parser across food, drinks, potions, bandages, conjured items, and special cases. Tooltip values and wording can vary by client version and character level, so verify against the in-game tooltip.

## Basic cases

| Item ID | Item | What to check |
| --- | --- | --- |
| [117](https://www.wowhead.com/item=117) | Tough Jerky | Health-only food; Retail game data reports a total of 0 health (Wowhead: `Restores (0 * 18 / 5) health over 18 sec`), so `health=0` is expected there. Use it on Classic or for wording only. |
| [159](https://www.wowhead.com/item=159) | Refreshing Spring Water | Mana-only drink; Retail tooltip uses percentage-over-time wording |
| [2680](https://www.wowhead.com/item=2680) | Spiced Wolf Meat | Health food with a well-fed effect |
| [118](https://www.wowhead.com/item=118) | Minor Healing Potion | Health potion; Classic has a value range |
| [2455](https://www.wowhead.com/item=2455) | Minor Mana Potion | Mana potion; Classic has a value range |
| [2581](https://www.wowhead.com/item=2581) | Heavy Linen Bandage | Bandage wording: “heals … damage” |
| [5512](https://www.wowhead.com/item=5512) | Healthstone | Conjured healing; fixed life in Classic, percentage in Retail |
| [2459](https://www.wowhead.com/item=2459) | Swiftness Potion | Negative control: no health or mana restoration |

## Classic-focused cases

| Item ID | Item | What to check |
| --- | --- | --- |
| [5349](https://www.wowhead.com/classic/item=5349), [5350](https://www.wowhead.com/classic/item=5350) | Conjured Muffin, Conjured Water | Conjured health food and mana drink |
| [5514](https://www.wowhead.com/classic/item=5514) | Mana Agate | Conjured mana gem; range midpoint |
| [2456](https://www.wowhead.com/classic/item=2456) | Minor Rejuvenation Potion | Mana then health; two ranges, expected midpoint 120 each on Classic |
| [18253](https://www.wowhead.com/classic/item=18253) | Major Rejuvenation Potion | One shared range for health and mana; expected midpoint 1,600 each on Classic |
| [19994](https://www.wowhead.com/classic/item=19994), [19997](https://www.wowhead.com/classic/item=19997) | Harvest Fruit, Harvest Nectar | Health and mana percentage-per-second effects |
| [20388](https://www.wowhead.com/classic/item=20388) | Lollipop | Both health and mana: 3% per second for 25 seconds |
| [19062](https://www.wowhead.com/classic/item=19062) | Warsong Gulch Field Ration | Different health/mana values; restricted outside Warsong Gulch |
| [12662](https://www.wowhead.com/classic/item=12662), [20520](https://www.wowhead.com/classic/item=20520) | Demonic Rune, Dark Rune | Special rune handling and priority |

## Retail-focused cases

| Item ID | Item | What to check |
| --- | --- | --- |
| [113509](https://www.wowhead.com/item=113509) | Conjured Mana Bun | Conjured food with separate health and mana percentages |
| [36799](https://www.wowhead.com/item=36799) | Mana Gem | Conjured percentage-based mana restoration |
| [212239](https://www.wowhead.com/item=212239) | Algari Mana Potion | Flat mana potion |
| [212242](https://www.wowhead.com/item=212242) | Cavedweller’s Delight | Different health and mana amounts in one potion |
| [207039](https://www.wowhead.com/item=207039) | Potion of Withering Dreams | Toxic potion; “consume … instantly heal” wording |
| [258138](https://www.wowhead.com/item=258138) | Potent Healing Potion | 50% health with a 175,000 health cap |
| [124669](https://www.wowhead.com/item=124669) | Darkmoon Daggermaw | Combined health/mana; large numbers when the tooltip displays millions |
| [41166](https://www.wowhead.com/item=41166), [42545](https://www.wowhead.com/item=42545) | Runic Healing/Mana Injector | Compare the engineer bonus with a non-engineer |
| [2456](https://www.wowhead.com/item=2456) | Minor Rejuvenation Potion | Retail mana-first wording; useful combined-value test |

## Running the tests

1. Link or load the item in-game, then run `/buffet debug item:117` (replace `117` with the test ID). The debug command scans and prints parsed values without relying on the item cache.
2. To test bag scanning and macro selection, put the item in your bags, run `/buffet clear`, wait for the scan, then run `/buffet availables` and `/buffet bests`.
3. Runes use a special bag-scanning path; check them with `/buffet availables` rather than relying on `/buffet debug`.
4. For restricted items such as the Warsong Gulch Field Ration, test in and outside the required location.
5. For engineer injectors, repeat the test on characters with and without Engineering.

