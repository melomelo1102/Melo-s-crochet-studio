# Crochet Studio — GitHub Pages starter

## Included
- `index.html`: responsive pink-and-white mobile website.
- `supabase-schema.sql`: optional database tables and row-level security foundation.
- Projects, round counter, project notes, tutorial links, and a searchable English–Traditional Chinese stitch dictionary.
- No AI features.

## Important status
This version can be published as a static website with GitHub Pages. Project and tutorial data currently save in the browser on the device being used. Cross-device cloud sync and member login are not yet connected to the database. The SQL file is a starting point for a later Supabase connection; running the SQL alone does not enable sync.

## Publish with GitHub Pages
1. Create a GitHub repository.
2. Upload `index.html` to the top level (root) of the repository.
3. Open **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Choose branch **main** and folder **/(root)**, then save.
6. Wait for GitHub to publish the site. The URL will look like `https://YOUR-USERNAME.github.io/crochet-studio/`.

## Optional cloud database later
The `supabase-schema.sql` file is only the database foundation. Cloud login and reliable cross-device data synchronization require additional application integration and testing. Never put a Supabase `service_role` key or any private secret in a public website.
