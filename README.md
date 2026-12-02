# Octillion

A daily UFC trivia game where the obvious answer loses. Seven prompts, 25 seconds each, and rarer correct answers score more points.

The whole site is one file, `index.html`, served with GitHub Pages.

- **Edit:** change `index.html` and push to `main`. The site updates within a minute or two.
- **Prompts and answers:** the `Q` list near the top of the script. Each answer is written as `Name|alias|alias:tier`, where tier runs from 0 (everyone says it) to 5 (almost nobody does).
- **Rarity:** tiers start from the estimates in the `Q` list. Once 20 players answer a prompt on the daily card, its tiers come from real player picks stored in Supabase. One-time setup: run `supabase/setup.sql` in the Supabase SQL editor, turn on anonymous sign-ins, and put the project URL and publishable key in `SUPA` in `index.html`. Until then the site uses the estimates.

Octillion is an unofficial fan game, not affiliated with the UFC.
