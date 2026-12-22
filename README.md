<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Sacred Calendars in Lean

**Live site: https://solarity-ai.github.io/sacred-calendars-in-lean/**

60 cited readings on how Judaism, Christianity, Islam, Hinduism, Buddhism and Zoroastrianism keep time, side by side on 7 topics, beside 42 calendar rules in our own words. Lean 4 (a proof language in which a machine checks every step) checks the arithmetic of the calendars against 40 published dates.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

> **Calendar rules only.** No scripture is printed here; the 42 rules are in our own words. Calendars that follow the seen or calculated moon (the observed Islamic one, Umm al-Qura, the Hindu and the Buddhist lunisolar ones) are described, not calculated.

## Start

```sh
git clone https://github.com/Solarity-AI/sacred-calendars-in-lean && cd sacred-calendars-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File |
| --- | --- | --- |
| A Shahanshahi date falls exactly 30 days after the same Qadimi date, in every year | `Scripture.Calendar.shahanshahi_offset` | [Scripture/Calendar/Solar.lean](Scripture/Calendar/Solar.lean) |
| The rules give 26 published dates of 8 calendars | `Scripture.Calendar.published_dates` | [Scripture/Calendar/Known.lean](Scripture/Calendar/Known.lean) |
| The rules give 14 published Easter Sundays, 7 Western and 7 Eastern | `Scripture.Calendar.published_easter_dates` | [Scripture/Calendar/Known.lean](Scripture/Calendar/Known.lean) |

| Not proven | Why |
| --- | --- |
| Which calendar a community should keep | Lean checks the arithmetic of each rule; the readings stand side by side, with no verdict |
| The dates of the observed Islamic calendar | A month that begins when the crescent is seen cannot be counted ahead; the counted calendar can differ by a day or 2 |
| The dates of the official Saudi calendar (Umm al-Qura) | It follows the moon as astronomers calculate it |
| The dates of the Hindu lunisolar calendars | They need the places of the sun and the moon at sunrise, and differ by region |
| The dates of the Buddhist lunisolar calendars | They are not calculated here; the Tibetan ones skip and double days by several systems |
| That the calendars follow the sun and the moon in the sky | Every rule here is a count of days; the sky is not part of the proofs |
| That these rules were kept in every century | Dates before a rule was in use, such as the Thai new year before 1941, are counted back from the rule of today |
| At which hour the date changes | A day is 1 number here; the hour its date begins at is shown in words only |
| That a paraphrase or a rule in our own words matches its source | Lean cannot read the source; each one links to it and waits for a 2nd reader |

All 5 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics, among them how a month begins, where the year starts and at which hour a day opens. Each topic holds readings of all 7 schools (Sunni and Shia Islam count as 2), in our own words, with a link to the source. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

`lake exe scripture text rules` prints the 42 rules as Lean holds them.

## What is inside

| Part | Where |
| --- | --- |
| The 42 rules, their hash and the source of each | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The calendar rules in Lean | [Scripture/Calendar](Scripture/Calendar) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
