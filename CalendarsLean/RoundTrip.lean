/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import CalendarsLean.Calendars
/-! Any date goes to any other calendar and back, and a day has 1 date only. -/
namespace CalendarsLean
open Scripture Scripture.Calendar

/-- **There and back.** A date of any calendar of the list, taken to any other and back, is the same date, from the day on
    which the other calendar begins. -/
theorem there_and_back (a : Named) (_ : a ∈ calendars) (b : Named) (_ : b ∈ calendars) (d : Date)
    (valid : a.cal.valid d = true) (begun : b.cal.start b.cal.first ≤ a.cal.toDay d) :
    b.cal.convert a.cal (a.cal.convert b.cal d) = d := a.cal.round_trip b.cal d valid begun

/-- The year with which each calendar of the list begins here. -/
theorem first_years : ∀ c ∈ calendars,
    c.cal.first = if c.id = "hebrew" then 2 else if c.id = "thai" then 2484 else 1 := by decide +kernel

/-- 1 January 1941 is the latest day on which a calendar of the list begins (the Thai one, with its present new year). -/
theorem all_begun : ∀ c ∈ calendars, c.cal.start c.cal.first ≤ gregorian.toDay ⟨1941, 1, 1⟩ := by decide +kernel

/-- From 1 January 1941 on, the way there and back works between any 2 of the 10 calendars. -/
theorem from_1941 (a : Named) (ha : a ∈ calendars) (b : Named) (hb : b ∈ calendars) (d : Date)
    (valid : a.cal.valid d = true) (late : gregorian.toDay ⟨1941, 1, 1⟩ ≤ a.cal.toDay d) :
    b.cal.convert a.cal (a.cal.convert b.cal d) = d :=
  there_and_back a ha b hb d valid (Nat.le_trans (all_begun b hb) late)

/-- 2 different days never have the same date in a calendar. -/
theorem one_date_each (c : Named) (_ : c ∈ calendars) (m n : Nat) (hm : c.cal.start c.cal.first ≤ m)
    (hn : c.cal.start c.cal.first ≤ n) (same : c.cal.ofDay m = c.cal.ofDay n) : m = n := by
  rw [← (c.cal.toDay_ofDay m hm).1, ← (c.cal.toDay_ofDay n hn).1, same]

/-- Every date written on the site has a month name: each list of names is as long as the year has parts. -/
theorem names_fit : ∀ c ∈ calendars, ∀ k < 25, let ms := c.cal.months ((c.cal.ofDay 2461042).year + k)
    (c.monthNames ms.length).length = ms.length := by decide +kernel

end CalendarsLean
