<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

The text of this repo is not scripture. It is a list of 42 calendar rules in our own words, so that readings and proofs can point to a rule. It is pinned: `tools/ci.d/pins.sh` compares its SHA-256 hash with this page, and `tools/pin.py` compares it with `data/SHA256SUMS`.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/rules.tsv | 42 rules under 10 headings, English | Written for this repo from the pages below | [Solarity AI Use License](../LICENSE) | 3ea99148fec9bc18fd41939c3e80a3db1861ca0504a5596b18727cf652e1f43a |

Each rule is 1 line, `<calendar> 1:<number>`, a tab, then the rule. 8 of the headings cover the 10 calculated calendars (the 3 Zoroastrian ones share 1); the Hindu and the Buddhist lunisolar calendars are only described.

Rule zoroastrian 1:5 names the crowning of 632. The Fasli year is counted today as the Gregorian year less 630, so its year 1 begins on 21 March 631 and the crowning falls in its year 2 ([Wikipedia: Zoroastrian calendar](https://en.wikipedia.org/wiki/Zoroastrian_calendar)).

## The source of each rule

| Rules | Taken from |
| --- | --- |
| gregorian 1:1, 1:2, 1:5 | [Wikipedia: Gregorian calendar](https://en.wikipedia.org/wiki/Gregorian_calendar) |
| gregorian 1:3 | [Wikipedia: Date of Easter](https://en.wikipedia.org/wiki/Date_of_Easter) |
| gregorian 1:4 | [Wikipedia: Anno Domini](https://en.wikipedia.org/wiki/Anno_Domini) |
| gregorian 1:5 | [Catholic Encyclopedia: Advent](https://www.newadvent.org/cathen/01165a.htm) |
| julian 1:1, 1:3 | [Wikipedia: Julian calendar](https://en.wikipedia.org/wiki/Julian_calendar) |
| julian 1:2 | [OrthodoxWiki: Paschalion](https://orthodoxwiki.org/Paschalion) |
| revised-julian 1:1, 1:2 | [Wikipedia: Revised Julian calendar](https://en.wikipedia.org/wiki/Revised_Julian_calendar) |
| hebrew 1:1, 1:3, 1:4, 1:7, 1:8 | [Wikipedia: Hebrew calendar](https://en.wikipedia.org/wiki/Hebrew_calendar) |
| hebrew 1:2 | [Mishneh Torah, New Month 6 (Sefaria)](https://www.sefaria.org/Mishneh_Torah%2C_Sanctification_of_the_New_Month.6?lang=en) |
| hebrew 1:5 | [Jewish Encyclopedia: Calendar](https://jewishencyclopedia.com/articles/3921-calendar) |
| hebrew 1:6 | [Jewish Encyclopedia: Day](https://jewishencyclopedia.com/articles/5007-day) |
| hebrew 1:7 | [Wikipedia: Rosh Hashanah](https://en.wikipedia.org/wiki/Rosh_Hashanah) |
| islamic 1:1, 1:2, 1:3, 1:4 | [R.H. van Gent: variants of the tabular Islamic calendar](https://webspace.science.uu.nl/~gent0113/islam/islam_tabcal_variants.htm) |
| islamic 1:4, 1:5, 1:6 | [Wikipedia: Islamic calendar](https://en.wikipedia.org/wiki/Islamic_calendar) |
| islamic 1:7 | [Wikipedia: Islamic holidays](https://en.wikipedia.org/wiki/Islamic_holidays) |
| saka 1:1, 1:2, 1:3 | [Wikipedia: Indian national calendar](https://en.wikipedia.org/wiki/Indian_national_calendar) |
| hindu-lunisolar 1:1 | [Drik Panchang FAQ: Purnimanta and Amanta](https://www.drikpanchang.com/faq/faq-ans8.html) |
| hindu-lunisolar 1:2, 1:3 | [Sewell and Dikshit: The Indian Calendar (1896)](https://archive.org/stream/indiancalendarwi00seweuoft/indiancalendarwi00seweuoft_djvu.txt) |
| thai 1:1, 1:2 | [Wikipedia: Thai solar calendar](https://en.wikipedia.org/wiki/Thai_solar_calendar) |
| buddhist-lunisolar 1:1 | [Wikipedia: Buddhist calendar](https://en.wikipedia.org/wiki/Buddhist_calendar) |
| buddhist-lunisolar 1:2 | [Wikipedia: Vesak](https://en.wikipedia.org/wiki/Vesak) |
| buddhist-lunisolar 1:3 | [Wikipedia: Tibetan calendar](https://en.wikipedia.org/wiki/Tibetan_calendar) |
| zoroastrian 1:1, 1:2, 1:5 | [Heritage Institute: Zoroastrian calendar](https://www.heritageinstitute.com/zoroastrianism/calendar/index.htm) |
| zoroastrian 1:3, 1:4 | [avesta.org: Zoroastrian calendars](https://www.avesta.org/zcal.html) |
| zoroastrian 1:6 | [Wikipedia: Zoroastrian calendar](https://en.wikipedia.org/wiki/Zoroastrian_calendar) |

The pages were read on 2026-12-21. No 2nd reader has compared the rules with them yet.

## The published dates in the proofs

`published_dates` checks 26 dates and `published_easter_dates` 14 against the rules; both are in [Scripture/Calendar/Known.lean](../Scripture/Calendar/Known.lean).

| Dates | Taken from |
| --- | --- |
| 6 Hebrew new years, 5784 to 5789, and 2 Passovers | [Hebcal converter](https://www.hebcal.com/converter) |
| 6 dates of the counted Islamic calendar, years 1 and 1446 to 1448 | [Aladhan calendar service](https://aladhan.com/islamic-calendar-api), method MATHEMATICAL |
| 5 Zoroastrian new years, 1276 and 1370 | [Zoroastrian calendar, Wikipedia](https://en.wikipedia.org/wiki/Zoroastrian_calendar) |
| 1 Chaitra 1879 of the Saka calendar | [Indian national calendar, Wikipedia](https://en.wikipedia.org/wiki/Indian_national_calendar) |
| 1 January 2484 of the Thai calendar | [Thai solar calendar, Wikipedia](https://en.wikipedia.org/wiki/Thai_solar_calendar) |
| 5 Julian dates, 1690 to 2006 | [Old Style and New Style dates](https://en.wikipedia.org/wiki/Old_Style_and_New_Style_dates) and [October Revolution](https://en.wikipedia.org/wiki/October_Revolution), Wikipedia; [Paschalion, OrthodoxWiki](https://orthodoxwiki.org/Paschalion) |
| Western and Eastern Easter, 2024 to 2030 | [Easter, Wikipedia](https://en.wikipedia.org/wiki/Easter) and [Orthodox Church in America](https://www.oca.org/fs/paschal-cycle) |

## Official dates that are quoted, not calculated

The Saudi calendar (Umm al-Qura) follows the calculated moon. `official_is_near` compares 5 of its new years with the counted calendar: 1420 and 1423 from [R.H. van Gent](https://webspace.science.uu.nl/~gent0113/islam/ummalqura_rules.htm), 1446 to 1448 from the [Aladhan calendar service](https://aladhan.com/islamic-calendar-api), method UAQ.

These 5 lie within 1 day of the counted ones; in other years it can be 2 days. Against the new years 1343 to 1500 of the [hijridate](https://pypi.org/project/hijridate/) package, the counted day is 1 day earlier in 2 years, the same in 67, 1 day later in 86 and 2 days later in 3 (1402, 1410 and 1418).

That page of van Gent also gives 1 Muharram 1392 as 16 March 1972. The Aladhan service gives 16 February 1972, which is also the counted day, so the month on that page looks like a slip and the date is left out.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
