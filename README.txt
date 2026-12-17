MY BLUE PORTFOLIO WEBSITE

Blue + white public portfolio with owner admin login, profile editor, multi-file cloud uploads, categories, public/private listing, and delete controls.

SETUP REQUIRED FOR REAL CLOUD UPLOADS:
1. Create a Supabase project at https://supabase.com
2. Run supabase-setup.sql in Supabase SQL Editor.
3. Copy Project URL and anon/public key from Project Settings > API.
4. Paste them into config.js. Never use a service_role/secret key.
5. Deploy this folder to an HTTPS static host (Netlify, Cloudflare Pages, GitHub Pages, etc.).
6. Open site, Admin Login > Create Account, then log in and add profile/files.

Privacy: only files marked public appear in the public portfolio. The storage bucket is public to allow public file links; anyone with a file URL can access it. Do not upload confidential documents. This starter is for one portfolio owner. Public page currently displays the first profile.

Open index.html to preview the design. Login and cloud uploads require Supabase configuration and hosting.
