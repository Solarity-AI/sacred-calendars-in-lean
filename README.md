<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Sacred Calendars in Lean

**Live demo:** https://solarity-ai.github.io/sacred-calendars-in-lean/ · **[Today in 10 calendars](https://solarity-ai.github.io/sacred-calendars-in-lean/today.html)**

10 calendars with fixed rules, from Jewish, Christian, Islamic, Indian, Buddhist and Zoroastrian use, as arithmetic, with facts that Lean 4 (a proof language in which a machine checks every step) proves about them. 1 page shows any day from 2026 to 2050 in all 10. Beside them, 60 cited readings on 7 topics tell how each tradition keeps time.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

> **Calendar rules only.** No scripture is printed here; the 42 rules are in our own words. Calendars that follow the seen or calculated moon (the observed Islamic one, Umm al-Qura, the Hindu and the Buddhist lunisolar ones) are described, not calculated.

## Start

```sh
git clone https://github.com/Solarity-AI/sacred-calendars-in-lean && cd sacred-calendars-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## The 4 headline proofs

1. **There and back.** A date of any of the 10 calendars, taken to any other and back, is the same date, from the day on which the other calendar begins. Each begins here with its year 1, the Hebrew one with year 2 and the Thai one with year 2484 (1941). From 1941 on, that holds between any 2 of them. [RoundTrip.lean](CalendarsLean/RoundTrip.lean)

2. **The Hebrew year.** From year 2 on it has only 6 lengths, 353 to 355 or 383 to 385 days, and its New Year never falls on a Sunday, a Wednesday or a Friday. [Years.lean](CalendarsLean/Years.lean)

3. **33 for 32.** 33 years of the counted Islamic calendar are only 6, 7 or 8 days longer than 32 Gregorian years, so its months wander through all seasons. [Years.lean](CalendarsLean/Years.lean)

4. **3 days in 400 years.** 400 Julian years are exactly 3 days longer than 400 Gregorian ones, so the 2 calendars keep drifting apart. [Years.lean](CalendarsLean/Years.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| A date of any of the 10 calendars, taken to any other and back, is the same date, from the day on which the other calendar begins | `there_and_back` | [CalendarsLean/RoundTrip.lean](CalendarsLean/RoundTrip.lean) | proven |
| From year 2 on, the Hebrew year has only 6 lengths, 353 to 355 days or 383 to 385 days in a leap year, and its New Year never falls on a Sunday, a Wednesday or a Friday | `hebrew_year` | [CalendarsLean/Years.lean](CalendarsLean/Years.lean) | proven |
| 33 years of the counted Islamic calendar are 6, 7 or 8 days longer than 32 Gregorian years, whichever years are taken | `thirty_three_for_thirty_two` | [CalendarsLean/Years.lean](CalendarsLean/Years.lean) | proven |
| 400 Julian years are exactly 3 days longer than 400 Gregorian years, whichever years are taken | `three_days_in_four_centuries` | [CalendarsLean/Years.lean](CalendarsLean/Years.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which calendar a community should keep | Lean checks the arithmetic of each rule; the readings stand side by side, with no verdict | not proven |
| The dates of the observed Islamic calendar | A month that begins when the crescent is seen cannot be counted ahead; the counted calendar can differ by a day or 2 | not proven |
| The dates of the official Saudi calendar (Umm al-Qura) | It follows the moon as astronomers calculate it; 5 published new years are quoted. Against those of the hijridate package for 1343 to 1500, the counted new year falls between 1 day before and 2 days after | not proven |
| The dates of the Hindu lunisolar calendars | They need the places of the sun and the moon at sunrise, and differ by region | not proven |
| The dates of the Buddhist lunisolar calendars | They are not calculated here; the Tibetan ones skip and double days by several systems | not proven |
| That the calendars follow the sun and the moon in the sky | Every rule here is a count of days; the sky is not part of the proofs | not proven |
| That these rules were kept in every century | Dates before a rule was in use, such as Gregorian dates before 1582, are counted back from the rule of today; the Thai calendar has no dates here before 1941 | not proven |
| At which hour the date changes | A day is 1 number here; the hour its date begins at is shown in words only | not proven |
| That the page in the browser makes no mistake | Lean prints its years, and the page compares itself with 60 days that Lean worked out; the script itself is not proven | not proven |
| That a paraphrase or a rule in our own words matches its source | Lean cannot read the source; each one links to it and waits for a 2nd reader | not proven |

All 16 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The 10 calendars

| Calendar | Used by | Rule |
| --- | --- | --- |
| Gregorian, Julian, Revised Julian | Civil use and the churches | Solar, with 3 rules for leap years |
| Hebrew | Judaism | Lunar months, 7 added months in 19 years |
| Islamic, counted (tabular) | Islam, mostly for tables and conversion | Lunar months, 11 leap days in 30 years (years 2, 5, 7, 10, 13, 16, 18, 21, 24, 26 and 29), from 16 July 622 in the Julian calendar |
| Saka, Indian national | India, for civil use | Solar, tied to the Gregorian leap year |
| Thai solar, Buddhist era | Thailand | Gregorian, with the year 543 higher |
| Qadimi, Shahanshahi, Fasli | Zoroastrian communities | 365 days; only Fasli adds a leap day |

`lake exe scripture text rules` prints the 42 rules as Lean holds them.

## The readings

7 topics, among them how a month begins, where the year starts and at which hour a day opens. Each topic holds readings of all 7 schools (Sunni and Shia Islam count as 2), in our own words, with a link to the source. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

## What is inside

| Part | Where |
| --- | --- |
| The 42 rules, their hash and the source of each | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The proofs | [CalendarsLean](CalendarsLean) and [Scripture/Calendar](Scripture/Calendar) |
| The years of the today page, printed by Lean | [docs/years.json](docs/years.json) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
