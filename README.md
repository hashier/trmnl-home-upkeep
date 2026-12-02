# trmnl-home-upkeep

A [TRMNL](https://trmnl.com) plugin with the small jobs at home that everyone forgets: one
bigger job a week and one a day that takes under 5 minutes. A bar shows how much of the year
has passed.

![The plugin on the 800x480 TRMNL screen](img/screen.png)

The date picks the job, so there is no server and nothing to tick off. A missed job comes round
again.

## Settings

| Field | What it does |
|---|---|
| Show | The weekly job, the daily job, or both |
| Hemisphere | South of the equator the weekly jobs shift by half a year |

## How it works

Everything is in `plugin/src/shared.liquid`:

- `jobs_weekly_en`: 52 jobs, one per ISO week, plus one for week 53. The line number is the week.
- `jobs_daily_en`: 122 jobs, sorted by room. 122 x 3 = 366, so each comes three times a year.
  Steps of 45 mix the rooms. The step and the number of jobs must not share a factor, so check
  that when you change the number.
- `upkeep`: the board. The four layouts only pass in sizes and where the bar goes.

A line is `headline: small text`, and the small text is optional.

## Render locally

```bash
testing/render.sh /tmp/board 2026-11-30              # all four layouts
testing/render.sh /tmp/board2 2026-12-23 weekly south
SCREEN=x testing/render.sh /tmp/board3 2026-11-30    # TRMNL X, the script lists the others
```

## License

MIT, see [LICENSE](LICENSE).
