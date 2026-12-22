// SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
// SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
// Shows 1 day in every calendar. The years come from docs/years.json, printed by Lean; this script only looks a day up in them.
"use strict";
const $ = (id) => document.getElementById(id);
const DAY = 86400000, EPOCH = 2440588; // the day number of 1 January 1970

function el(tag, cls, ...kids) {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  e.append(...kids);
  return e;
}
const toNumber = (iso) => Date.parse(`${iso}T00:00:00Z`) / DAY + EPOCH;
const toIso = (n) => new Date((n - EPOCH) * DAY).toISOString().slice(0, 10);
const long = (n) => new Date((n - EPOCH) * DAY).toLocaleDateString("en-US", { weekday: "long", year: "numeric", month: "long", day: "numeric", timeZone: "UTC" });

/** The date of day `n` in calendar `c`, and the 1st day of its next year. */
function look(c, n) {
  const [year, start, months] = c.years.findLast((y) => y[1] <= n);
  let day = n - start, month = 0;
  while (day >= months[month]) day -= months[month++];
  return { text: `${day + 1} ${c.names[months.length === 13 ? 1 : 0][month]} ${year}`, next: start + months.reduce((a, b) => a + b, 0) };
}

/** What this script finds on the days that Lean worked out itself; true when all agree. */
function agrees(data) {
  return toIso(data.first) === "2026-01-01" && toIso(data.last) === "2050-12-31" &&
    data.tests.every(([n, dates]) => data.calendars.every((c, i) => look(c, n).text === dates[i]));
}

function start(data) {
  if (!agrees(data)) {
    $("day").textContent = "This page and Lean disagree on a date, so it shows none. Please report it on GitHub.";
    return;
  }
  $("proof").textContent = `Lean printed the years from the definitions its proofs are about, for ${toIso(data.first)} to ${toIso(data.last)}. This page looks a day up in them; on opening, it compared itself with ${data.tests.length} days that Lean worked out in all ${data.calendars.length} calendars, and all agree.`;
  $("date").min = toIso(data.first);
  $("date").max = toIso(data.last);
  const now = new Date();
  const today = Date.UTC(now.getFullYear(), now.getMonth(), now.getDate()) / DAY + EPOCH;
  const inRange = (n) => Math.min(data.last, Math.max(data.first, n));
  function show(wanted) {
    const n = inRange(wanted);
    const open = new Set([...document.querySelectorAll("#days details[open]")].map((d) => d.id));
    $("date").value = toIso(n);
    $("day").textContent = n === wanted ? long(n) : `${long(n)}. This page covers 2026 to 2050.`;
    $("before").disabled = n === data.first;
    $("after").disabled = n === data.last;
    $("days").replaceChildren(...data.calendars.map((c) => {
      const { text, next } = look(c, n);
      const card = el("details", "card", el("summary", "", el("span", "card-title", el("span", "count", c.name), text)),
        el("div", "card-body", el("p", "", `Used by: ${c.users}.`), el("p", "", `The day begins at: ${c.dayStart}.`),
          el("p", "", `Next new year: ${long(next)}, in ${next - n} ${next - n === 1 ? "day" : "days"}.`)));
      card.id = c.id;
      card.open = open.has(c.id);
      return card;
    }));
  }
  const shown = () => toNumber($("date").value);
  $("date").addEventListener("change", () => { if ($("date").value) show(shown()); });
  $("before").addEventListener("click", () => show(shown() - 1));
  $("after").addEventListener("click", () => show(shown() + 1));
  $("today").addEventListener("click", () => show(today));
  const asked = new URLSearchParams(location.search).get("day");
  show(asked && !Number.isNaN(toNumber(asked)) ? toNumber(asked) : today);
}

fetch("years.json").then((r) => { if (!r.ok) throw new Error(r.status); return r.json(); }).then(start).catch(() => {
  $("day").textContent = "The calendars could not be loaded. Reload the page to try again.";
});
