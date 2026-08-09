# Oreoluwa Akintaju — Student-Athlete Profile

Personal recruiting profile site: bio, measurables, career highlights, photo/video gallery, and a contact form for coaches, programs, and brands.

**Live site:** https://oreoluwaakintaju-82.netlify.app

## Stack
- Static HTML/CSS/JS (no build step)
- [Netlify Forms](https://docs.netlify.com/manage/forms/setup/) — handles the "Message Oreoluwa" contact form, no backend needed
- [Supabase](https://supabase.com) — auth (owner-only login) + database (live-editable profile content, visible to all visitors)

## Editing content
Log in via the "Owner Login" button on the live site (top bar) using the Supabase account credentials, then click "Edit Profile" to edit any text inline, and "Save Changes" to publish it live for everyone.

## Deploying changes to structure/design
This repo is connected to Netlify for continuous deployment — any push to `main` redeploys the live site automatically. No manual zip uploads needed.

## Files
- `index.html` — the entire site
- `profile-photo.jpg`, `hero-action.jpg`, `court-backdrop.jpg`, `slide-*.jpg` — baked-in images
- `supabase-setup.sql` — one-time database setup script (already run — kept here for reference/rebuilding if ever needed)
