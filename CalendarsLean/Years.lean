/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture.Calendar.Easter
import Scripture.Calendar.Known
/-! What the rules do over many years: the lengths of the Hebrew year, and how calendars drift apart. -/
namespace CalendarsLean
open Scripture Scripture.Calendar

/-- **The Hebrew year**: it has only 6 lengths, 353 to 355 days or 383 to 385 days in a leap year, and its New Year never
    falls on a Sunday, a Wednesday or a Friday. -/
theorem hebrew_year (y : Nat) (h : 2 ≤ y) :
    (if Hebrew.leap y then Hebrew.yearLength y ∈ [383, 384, 385] else Hebrew.yearLength y ∈ [353, 354, 355]) ∧
    Hebrew.weekday (Hebrew.newYear y) ∉ [0, 3, 5] := by
  have l := Hebrew.year_lengths y h
  have w := Hebrew.new_year_weekday y h
  constructor
  · split at l <;> simp_all
  · simp only [List.mem_cons, List.not_mem_nil, or_false]; omega

/-- **33 for 32**: 33 years of the counted Islamic calendar are 6, 7 or 8 days longer than 32 Gregorian years, whichever
    years are taken. So the Islamic year goes once through all seasons in about 33 years. -/
theorem thirty_three_for_thirty_two (y z : Nat) (h : 1 ≤ y) :
    let islam := tabular.start (y + 33) - tabular.start y
    let west := gregorian.start (z + 32) - gregorian.start z
    west + 6 ≤ islam ∧ islam ≤ west + 8 := by
  simp only [tabular, islamic, Islamic.start, gregorian, Gregorian.start, fridayEpoch]
  omega

/-- **3 days in 400 years**: 400 Julian years are 146,100 days and 400 Gregorian years 146,097, whichever years are taken. -/
theorem three_days_in_four_centuries (y : Nat) :
    julian.start (y + 400) = julian.start y + 146100 ∧ gregorian.start (y + 400) = gregorian.start y + 146097 := by
  simp only [julian, Julian.start, gregorian, Gregorian.start]
  omega

/-- 30 years of the counted Islamic calendar always have 10,631 days. -/
theorem thirty_islamic_years (y : Nat) (h : 1 ≤ y) : tabular.start (y + 30) = tabular.start y + 10631 :=
  thirty_years fridayEpoch 3 y h

/-- By both church rules Easter is a Sunday from 22 March to 25 April (22 to 56 days after February): the Western rule in
    the Gregorian calendar, the Eastern rule in the Julian one. -/
theorem easter_range (y : Nat) :
    ((Western.easter y + 1) % 7 = 0 ∧ Western.february y + 22 ≤ Western.easter y ∧ Western.easter y ≤ Western.february y + 56) ∧
    ((Eastern.easter y + 1) % 7 = 0 ∧ Eastern.february y + 22 ≤ Eastern.easter y ∧ Eastern.easter y ≤ Eastern.february y + 56) :=
  ⟨Western.easter_range y, Eastern.easter_range y⟩

/-- The official new years of Saudi Arabia (Umm al-Qura) that this repo quotes, as Gregorian dates. They are not calculated here. -/
def official : List (Nat × Date) := [
  (1420, ⟨1999, 4, 17⟩), (1423, ⟨2002, 3, 15⟩), (1446, ⟨2024, 7, 7⟩), (1447, ⟨2025, 6, 26⟩), (1448, ⟨2026, 6, 16⟩)]

/-- The official new years quoted here fall on the counted day (1420 and 1423) or 1 day before it (1446 to 1448). -/
theorem official_is_near : ∀ r ∈ official,
    tabular.start r.1 = gregorian.toDay r.2 ∨ tabular.start r.1 = gregorian.toDay r.2 + 1 := by decide +kernel

end CalendarsLean
