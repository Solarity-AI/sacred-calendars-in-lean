/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import CalendarsLean.generated.Topics
import CalendarsLean.RoundTrip
import CalendarsLean.Shown
import CalendarsLean.Years
/-! Everything the site shows. The dates in the tables are computed by the code the theorems are about. -/
namespace CalendarsLean
open Scripture Scripture.Calendar

/-- The new year that falls in this Gregorian year: the 1st day of the calendar's year running on 31 December. -/
def newYearIn (c : Cal) (year : Nat) : Nat := c.start (c.yearOf (gregorian.toDay ⟨year, 12, 31⟩))

def calendarTable : Table where
  id := "calendars"
  title := "The 10 calculated calendars"
  note := "The same day, 12 September 2026, in each of them. A day that begins in the evening or at dawn is shown by its daylight."
  columns := ["Calendar", "Used by", "The day begins at", "12 September 2026"]
  rows := calendars.map fun c => [c.name, c.users, c.dayStart, c.print (c.cal.ofDay (gregorian.toDay ⟨2026, 9, 12⟩))]

def newYearTable : Table where
  id := "new-years"
  title := "New year's days from 2026 to 2030"
  note := "In Gregorian dates. When 2 new years fall in 1 Gregorian year, the table shows the later one."
  columns := "Calendar" :: (List.range' 2026 5).map toString
  rows := calendars.map fun c => c.name :: (List.range' 2026 5).map fun y => printed (newYearIn c.cal y)

def easterTable : Table where
  id := "easter"
  title := "The 2 Easter Sundays from 2026 to 2035"
  note := "Both in Gregorian dates. The Eastern rule takes 21 March and the full moon from the Julian calendar."
  columns := ["Year", "Western rule", "Eastern rule", "Weeks between them"]
  rows := (List.range' 2026 10).map fun y =>
    [toString y, isoDate (Western.easter y), isoDate (Eastern.easter y), toString ((Eastern.easter y - Western.easter y) / 7)]

def officialTable : Table where
  id := "official-islamic"
  title := "Islamic new year: counted and official"
  note := "The counted calendar is a table of 30 years. The official calendar of Saudi Arabia (Umm al-Qura) follows the moon as astronomers calculate it, and is quoted here. Neither is the calendar of those who wait for the crescent to be seen."
  columns := ["Year", "Counted", "Official, as published", "Counted day is later by"]
  rows := official.map fun r =>
    let late := tabular.start r.1 - gregorian.toDay r.2
    [toString r.1, isoDate (tabular.start r.1), isoDate (gregorian.toDay r.2), s!"{late} {if late = 1 then "day" else "days"}"]

def repo : Repo := { canon, texts, schools, topics, tables := [calendarTable, newYearTable, easterTable, officialTable] }

end CalendarsLean
