# Karen's Cookbook

A super-simple recipe book for iPhone. Paste a recipe's web address → it saves the recipe,
makes a shopping list, and walks you through cooking one big step at a time.

**Live app:** https://lukemallen4-bot.github.io/karens-cookbook-/

## What it does
- **Add a recipe** – paste a link, tap *Get the recipe*. Works with most recipe sites
  (AllRecipes, Food Network, NYT Cooking, Delish, most food blogs). If a site blocks it,
  *Type it in myself* is right there.
- **Shopping list** – tick off what you have; *Send this list* texts it to someone.
- **Let's cook!** – gather ingredients first, then one step per screen in big text,
  *Read it to me* out loud, a one-tap timer when a step says "bake 45 minutes",
  and the screen stays on while cooking.
- Recipes are saved on the phone and work without internet once added.

## Setup (one time)
1. Repo → **Settings → Pages** → Source: *Deploy from a branch* → Branch: `main`, folder `/ (root)` → Save.
   Wait about a minute for the link above to work.
2. On Karen's iPhone, open the link in **Safari** → Share button → **Add to Home Screen** → Add.
   Always open it from that icon (recipes are saved inside the icon's app, not in Safari).

## Sign-in and sync (optional)
Karen signs in with her email and a password (the iPhone can save it), and recipes sync to every device.
Uses a free [Supabase](https://supabase.com) project:
1. Create a project, then **SQL Editor → New query** → paste `supabase-setup.sql` → **Run**.
2. **Authentication → Sign In / Providers → Email**: turn **off** "Confirm email" (so she can sign in right away).
3. **Authentication → URL Configuration**: set Site URL to `https://lukemallen4-bot.github.io/karens-cookbook-/`
   (used by the "I forgot my password" email).
4. **Project Settings → API Keys**: copy the Project URL and the anon/publishable key into
   `SUPABASE_URL` and `SUPABASE_KEY` near the bottom of `index.html`. (That key is meant to be public;
   Row Level Security keeps each person's recipes private.)

With those blank, the sign-in box stays hidden and the app works on the phone only.

## How it reads recipes
Most recipe sites hide a neat, machine-readable copy of the recipe in the page
(schema.org "Recipe" JSON-LD). Web pages can't read other websites directly, so the app
fetches the page through free reader services (allorigins, corsproxy.io, codetabs, then
r.jina.ai as a plain-text fallback) and pulls the ingredients and steps out.

## Files
- `index.html` – the whole app (screens, recipe reader, timer)
- `sw.js` – offline support
- `version.txt` – **bump this number with every change**; the app checks it each time it opens and reloads itself when it changes
- `manifest.json`, `*.png` – home-screen name and icon
