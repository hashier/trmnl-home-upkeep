# Todo

## Next

- Look at the private plugin (555888) on the device and on TRMNL's plugin page.
- Check that the job changes after midnight. TRMNL has to redraw a plugin that polls nothing,
  and `refresh_interval` is 60 minutes.
- Read all 122 daily jobs and drop the ones that are not good. No job may check or clean "one"
  of many things: people pick the one they touch every day anyway.
- Connect GitHub Sync to the plugin, with `plugin` as the folder. TRMNL then commits every save.

## Before publishing as a recipe

- Choose a license and make the repo public.
- Add an icon, a description, an "About This Plugin" field and a screenshot.
- Check other screens: TRMNL X, 2-bit and 4-bit, portrait.
- Fix the small hint text on half horizontal and quadrant, it is hard to read from a distance.

## Ideas

- Norwegian and German job lists (`jobs_weekly_no`, ...) and a "Language" field.
- The year's bar in a lighter style: a nearly full black bar is heavy in December.
