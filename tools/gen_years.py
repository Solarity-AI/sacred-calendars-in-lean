#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Write docs/years.json, the years docs/today.html looks up, as Lean prints them. Run `lake build` first.

  python3 tools/gen_years.py           # write
  python3 tools/gen_years.py --check   # fail when the file is out of date (CI)
"""
import json
import subprocess
import sys

from config import ROOT, sync


def main() -> int:
    out = subprocess.run(["lake", "env", "lean", "--run", "tools/years.lean"], cwd=ROOT, capture_output=True, check=True).stdout.decode("utf-8")
    json.loads(out)
    return sync({ROOT / "docs/years.json": out}, "--check" in sys.argv, "years of the today page")


if __name__ == "__main__":
    sys.exit(main())
