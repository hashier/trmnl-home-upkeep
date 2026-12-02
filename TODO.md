# Todo

## Next

- Check that the job changes after midnight. TRMNL has to redraw a plugin that polls nothing,
  and `refresh_interval` is 60 minutes.
- Read all 122 daily jobs and drop the ones that are not good. No job may check or clean "one"
  of many things: people pick the one they touch every day anyway.
- Connect GitHub Sync to the plugin, with `plugin` as the folder. TRMNL then commits every save.

## Before publishing as a recipe

- Upload `img/icon.png` as the plugin's icon.
- Put the plugin in a playlist: TRMNL takes the recipe's preview from its latest full screen.
- Run "Ask trmy" on the plugin page. It checks every layout, screen and select option before a
  person at TRMNL does.

## Ideas

- Norwegian and German job lists (`jobs_weekly_no`, ...) and a "Language" field.
- The year's bar in a lighter style: a nearly full black bar is heavy in December.
