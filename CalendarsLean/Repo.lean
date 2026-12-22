/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import CalendarsLean.generated.Topics
import Scripture.Calendar.Known
/-! Everything the site shows. The proofs, their tables and the today page follow in part 2. -/
namespace CalendarsLean
open Scripture

def repo : Repo := { canon, texts, schools, topics, tables := [] }

end CalendarsLean
