/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import CalendarsLean.Calendars
/-!
  The years that `docs/today.html` looks up, printed from the same definitions the theorems are about:
  for each calendar the 1st day of each year and the lengths of its months. `lake env lean --run tools/years.lean` prints them.
-/
namespace CalendarsLean
open Scripture Scripture.Calendar

/-- The page covers 1 January 2026 to 31 December 2050. -/
def firstDay : Nat := gregorian.toDay ⟨2026, 1, 1⟩
def lastDay : Nat := gregorian.toDay ⟨2050, 12, 31⟩

/-- The years of a calendar that hold a day of the page. -/
def yearsShown (c : Cal) : List Nat := List.range' (c.yearOf firstDay) (c.yearOf lastDay + 1 - c.yearOf firstDay)

/-- The years the page holds follow each other without a gap and reach from its 1st day to its last. -/
theorem years_cover : ∀ c ∈ calendars,
    c.cal.start (c.cal.yearOf firstDay) ≤ firstDay ∧ lastDay < c.cal.start (c.cal.yearOf lastDay + 1) ∧
    (yearsShown c.cal).all (fun y => Nat.beq (c.cal.start y + (c.cal.months y).sum) (c.cal.start (y + 1))) = true := by
  decide +kernel

/-- 60 days, the 1st of each month from 2026 to 2030. The page compares its own answers with Lean's on these days. -/
def testDays : List Nat := (List.range 60).map fun k => gregorian.toDay ⟨2026 + k / 12, k % 12 + 1, 1⟩

def listed (xs : List String) : String := "[" ++ ", ".intercalate xs ++ "]"
def quoted (s : String) : String := "\"" ++ s ++ "\""

def calendarJson (c : Named) : String :=
  "{" ++ ", ".intercalate [
    s!"\"id\": {quoted c.id}", s!"\"name\": {quoted c.name}", s!"\"users\": {quoted c.users}", s!"\"dayStart\": {quoted c.dayStart}",
    s!"\"names\": {listed ([c.names12, c.names13].map fun ns => listed (ns.map quoted))}",
    s!"\"years\": {listed ((yearsShown c.cal).map fun y => s!"[{y}, {c.cal.start y}, {listed ((c.cal.months y).map toString)}]")}"] ++ "}"

def testJson (n : Nat) : String := s!"[{n}, {listed (calendars.map fun c => quoted (c.print (c.cal.ofDay n)))}]"

def yearsJson : String :=
  "{\"first\": " ++ toString firstDay ++ ", \"last\": " ++ toString lastDay ++ ",\n\"calendars\": [\n" ++
    ",\n".intercalate (calendars.map calendarJson) ++ "\n],\n\"tests\": [\n" ++ ",\n".intercalate (testDays.map testJson) ++ "\n]}"

end CalendarsLean
