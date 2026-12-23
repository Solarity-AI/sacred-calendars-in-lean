/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture.Calendar.Hebrew
import Scripture.Calendar.Islamic
import Scripture.Calendar.Print
/-! The 10 calendars that can be calculated, with the names the site shows. -/
namespace CalendarsLean
open Scripture Scripture.Calendar

structure Named where
  id        : String
  name      : String
  /-- Who uses it, and for what. -/
  users     : String
  /-- When its day begins, as far as a day number cannot show it. -/
  dayStart  : String
  cal       : Cal
  /-- The month names of a year with 12 parts and of a year with 13, in the calendar's order. -/
  names12   : List String
  names13   : List String := []

def romanNames : List String :=
  ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]

def persianNames : List String :=
  ["Frawardin", "Ardibehesht", "Khordad", "Tir", "Amordad", "Shahrivar", "Mihr", "Aban", "Adar", "Dae", "Bahman", "Asfandarmad", "Gatha days"]

def calendars : List Named := [
  { id := "gregorian", name := "Gregorian", users := "Western churches, and civil life almost everywhere", dayStart := "midnight",
    cal := gregorian, names12 := romanNames },
  { id := "julian", name := "Julian", users := "Orthodox churches, for Easter and in part for fixed feasts", dayStart := "evening, in church use",
    cal := julian, names12 := romanNames },
  { id := "revised-julian", name := "Revised Julian", users := "Some Orthodox churches, for fixed feasts", dayStart := "evening, in church use",
    cal := revisedJulian, names12 := romanNames },
  { id := "hebrew", name := "Hebrew", users := "Judaism", dayStart := "evening", cal := hebrew,
    names12 := ["Tishri", "Heshvan", "Kislev", "Tevet", "Shevat", "Adar", "Nisan", "Iyar", "Sivan", "Tammuz", "Av", "Elul"],
    names13 := ["Tishri", "Heshvan", "Kislev", "Tevet", "Shevat", "Adar I", "Adar II", "Nisan", "Iyar", "Sivan", "Tammuz", "Av", "Elul"] },
  { id := "islamic", name := "Islamic, counted", users := "Islam, for tables and conversion; most communities keep feasts by the observed or the official calendar", dayStart := "sunset",
    cal := tabular,
    names12 := ["Muharram", "Safar", "Rabi al-Awwal", "Rabi al-Thani", "Jumada al-Ula", "Jumada al-Akhira", "Rajab", "Shaban",
      "Ramadan", "Shawwal", "Dhu al-Qada", "Dhu al-Hijja"] },
  { id := "saka", name := "Saka, Indian national", users := "India, civil use beside the Hindu calendars", dayStart := "midnight, in civil use", cal := saka,
    names12 := ["Chaitra", "Vaisakha", "Jyaishtha", "Ashadha", "Shravana", "Bhadra", "Ashvina", "Kartika", "Agrahayana", "Pausha", "Magha", "Phalguna"] },
  { id := "thai", name := "Thai solar, Buddhist era", users := "Thailand, civil use with the Buddhist era", dayStart := "midnight, in civil use", cal := thai,
    names12 := romanNames },
  { id := "qadimi", name := "Zoroastrian, Qadimi", users := "Zoroastrians, some communities", dayStart := "dawn", cal := qadimi,
    names12 := [], names13 := persianNames },
  { id := "shahanshahi", name := "Zoroastrian, Shahanshahi", users := "Zoroastrians, most Parsis", dayStart := "dawn", cal := shahanshahi,
    names12 := [], names13 := persianNames },
  { id := "fasli", name := "Zoroastrian, Fasli", users := "Zoroastrians, some communities", dayStart := "dawn", cal := fasli,
    names12 := [], names13 := persianNames }]

/-- The names of a year's months, by how many it has. -/
def Named.monthNames (c : Named) (count : Nat) : List String := if count = 13 then c.names13 else c.names12

/-- A date in words: 12 Tevet 5787. -/
def Named.print (c : Named) (d : Date) : String :=
  s!"{d.day} {(c.monthNames (c.cal.months d.year).length).getD (d.month - 1) ""} {d.year}"

end CalendarsLean
