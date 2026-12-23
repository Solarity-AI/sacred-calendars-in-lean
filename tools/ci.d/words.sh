#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# README and the today page name the Islamic table that Lean counts by: its leap years and its 1st day.
set -eu
exec python3 - <<'PY'
import re
import sys
from pathlib import Path

lean = Path("Scripture/Calendar/Islamic.lean").read_text(encoding="utf-8")
shift = re.search(r"def tabular : Cal := islamic fridayEpoch (\d+)", lean).group(1)
years = re.search(rf"\(Islamic\.leap {shift}\)\) = \[([\d, ]+)\]", lean).group(1).split(", ")
day = re.search(r"/-- Friday (.+?) in the Julian calendar.*\ndef fridayEpoch", lean).group(1)
words = [f"years {', '.join(years[:-1])} and {years[-1]}", f"{day} in the Julian calendar"]
bad = [(p, w) for p in ("README.md", "docs/today.html") for w in words if w not in Path(p).read_text(encoding="utf-8")]
for p, w in bad:
    print(f"❌ {p}: does not say \"{w}\"")
if not bad:
    print("✅ README and the today page name the leap years and the 1st day of the Islamic table")
sys.exit(1 if bad else 0)
PY
