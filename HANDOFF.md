# Handoff, 2026-11-30

## State

- Board and both job lists are done. Rendered locally with framework 3.4.7 in 1-bit, 800x480, on
  all four layouts. Not looked at on TRMNL's own renderer or a device yet.
- Uploaded to TRMNL as the private plugin "Home Upkeep", id 555888. It is in no playlist.
- The GitHub repo is private. GitHub Sync is not connected.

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
- The bar fills left to right on full and the horizontal ones, bottom to top on half vertical. On
  half horizontal and quadrant it sits in the title bar, because the content has no room for it.

## Traps

- Week 43 with a daily job that has small text is the tightest full layout. Render
  `testing/render.sh /tmp/x 2026-10-22 both north 4` after changing sizes or gaps.
- Text that is not left-aligned starts on half pixels and turns bold at random on 1-bit.
- TRMNL warns about the `<style>` block. It is needed: the framework has no vertical bar.
- The texts come from general knowledge, nothing was checked against a source.
