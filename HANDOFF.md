# Handoff, 2026-12-02

## State

- Board and both job lists are done. All four layouts were rendered locally with framework 3.4.7
  on the screens that `testing/render.sh` knows, with the longest lines.
- Uploaded to TRMNL as the private plugin "Home Upkeep", id 555888, and checked on TRMNL's own
  renderer: all four layouts on the OG, full on the X. It is in no playlist.
- The GitHub repo is public. GitHub Sync is connected and commits every save on TRMNL
  ("Updated from TRMNL"), so pull before pushing. It works both ways: a push reaches TRMNL once a
  sync is started there.
- "Ask trmy" passed after its two points were applied: `lg:portrait:` sizes on the X and
  `lg:label--large` labels.
- TRMNL's human review asked for one type per text, bigger text and labels on the X, and
  optionally a size by length. All three are done (labels `lg:label--xlarge`, `xxlarge` on
  full), synced to TRMNL and checked there in all four layouts on the OG and the X. The reply
  asking for a second review went in the review ticket's mail thread.

## Decided

- One plugin with a "Show" field, not two plugins.
- Everyone sees the same jobs: no "I don't have a car" field. People skip what does not fit.
- 52 weekly jobs, agreed one by one. Only 4 need something not everyone has: 25 outdoor
  furniture, 36 pet, 40 car, 43 outside and gutters. They are never two weeks in a row.
- No tyre job, no password job. Winter gear is washed before it is put away (week 16).
- Weeks 26 and 52 stay in place in the south, because "Save the year's photos" belongs in December.
- The daily list has 122 jobs that each come three times, instead of 365 different ones. Offered,
  and the list was then written that way; more can be added if wanted.
- No job that samples "one" of many things ("check one cable").
- The year's bar sits in the title bar next to the week number, which explains it. Only half
  vertical has it at the right edge, filling bottom to top.

## Traps

- Week 43 with a daily job that has small text is the tightest full layout. Render
  `testing/render.sh /tmp/x 2026-10-22 both north 4` after changing sizes or gaps.
- Week 45 has the longest small text, daily job 17 the longest headline. Together they are the
  tightest quadrant: `SCREEN=wide testing/render.sh /tmp/x 2026-11-05 both north 17`.
- The sizes fit the longest jobs on 800x480 and the TRMNL X. On smaller screens a script in
  `shared.liquid` steps the text down until it fits, then hides the small texts, then the labels.
  It runs on the framework's `trmnl:terminalize:stats` event, which fires just before
  `TRMNL_PLUGINS_READY`, so the screenshot waits for it. On the OG it only acts in the tightest
  quadrants, such as week 45 with daily job 17, where the daily headline drops to 16px.
- When two texts are the same size, the later one shrinks first, so the weekly job never ends
  up smaller than the daily one.
- Each text keeps one type on every screen: headlines use `value` sizes, small texts `title`
  sizes. TRMNL's review asked for it, since mixed types break the framework's fitting and
  clamping. The fit script also shrinks each text only within its own type.
- Headlines under 25 characters (44 of the 53 weekly jobs) get the bigger `big_short` and
  `small_short` sizes; the plain sizes fit the longest. On the X, week 11 with daily job 28 is
  the tightest half horizontal: the fit script steps both headlines down once there.
- The Kindle 2024 and the Palma look empty: TRMNL scales all text on them to 0.8
  (`--device-ui-scale`), and the framework has no size prefix for only those two. Left as is on
  purpose; growing text there in the fit script was the alternative.
- The fit script checks width as well as height: "extinguisher" (week 37) is one word wider than
  half vertical on portrait screens and was cut off before.
- A headline never shrinks to its small text's size or below; the small text shrinks first.
  Without it, the Inkplate 5.2 (`SCREEN=short`, large class at 1x) showed week 11's small text
  bigger than its headline in half horizontal.
- The fit script measures before web fonts are confirmed loaded, like the Ruter plugin's script.
  Not seen to go wrong, but a first render with a fallback font could shrink too much.
- A portrait quadrant is too narrow for the year's bar on small screens, so it is hidden there.
- Too small even with the script: the Playdate's quadrant (about 200x120) cuts the daily job off.
- Text that is not left-aligned starts on half pixels and turns bold at random on 1-bit.
- TRMNL warns about the `<style>` block. It is needed: the framework has no vertical bar.
- The texts come from general knowledge, nothing was checked against a source.
