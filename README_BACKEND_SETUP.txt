PRANJALI AUTOMOBILES — SECURE PARTS CATALOGUE BACKEND

SCOPE IMPLEMENTED
- Public customer catalogue reads only published parts from Supabase.
- Private manager page requires Supabase email/password authentication AND a manager role in parts_profiles.
- Manager can import .xlsx, .xls and .csv files, add/edit/delete products, set selling prices and publish/unpublish products.
- Matching part numbers are updated during bulk import; new part numbers are inserted.
- Customer parts requirements are inserted into a backend table; managers can read them through the database (a full enquiry/quotation workbench is not included).
- Counter preview reads the same live parts prices. Other POS/inventory/quotation features remain preview-only.

IMPORTANT: This ZIP is not connected to a Supabase project yet. It becomes operational only after completing the setup below. Do not publish it as a live working system before the setup and tests pass.

A. CREATE SUPABASE PROJECT
1. Open https://supabase.com and create a project for Pranjali Automobiles.
2. Choose a strong database password and keep it privately.
3. In Project Settings > API, copy the Project URL and anon/public key.
4. Open supabase-config.js and replace the two placeholders. The anon/public key is designed for browser use when Row Level Security is correctly enabled. NEVER put the service_role/secret key in website files.

B. CREATE TABLES AND SECURITY POLICIES
1. In Supabase Dashboard > SQL Editor, create a new query.
2. Paste the complete contents of supabase-setup.sql and run it.
3. Confirm tables parts_profiles, parts_catalogue and parts_requirements exist.

C. CREATE THE MANAGER LOGIN
1. In Supabase Dashboard > Authentication > Users, add a user with the manager's business email and a strong password (or send an invite if preferred). Public sign-up is not enabled by this website.
2. Copy the user's UUID from Authentication > Users.
3. In SQL Editor, run this statement after replacing the UUID:
   insert into public.parts_profiles (user_id, role) values ('ACTUAL-USER-UUID', 'manager');
4. Only users with a matching manager profile can access the manager page. Keep the account credentials private.

D. UPLOAD TO GITHUB PAGES
1. Extract this ZIP.
2. In the Pranjali-Automobiles GitHub repository, upload/replace these files in the repository ROOT (not a subfolder):
   - parts.html
   - parts-admin.html
   - parts-counter-preview.html
   - supabase-config.js
   - supabase-setup.sql (reference copy; not executed by GitHub)
   - README_BACKEND_SETUP.txt
3. Keep existing index.html and appointment.html.
4. Commit changes and wait for GitHub Pages deployment.
5. The manager URL is: https://pranjali-automobile.github.io/Pranjali-Automobiles/parts-admin.html
6. The customer catalogue is: https://pranjali-automobile.github.io/Pranjali-Automobiles/parts.html

E. UPLOAD PARTS
- Open the manager URL and sign in.
- Upload .xlsx/.xls/.csv with required headers part_number, name, price.
- Optional headers: category, brand, description, vehicle_fitment, is_published.
- Example values for is_published: TRUE/FALSE or YES/NO. Omitted value defaults to published.
- Review the upload sheet before importing. A duplicate part number within the same upload is rejected. Existing part numbers are updated by matching part_number.
- You can also add or edit individual products in the manual form. Set visibility to Published to show it publicly; Hidden keeps it manager-only.

F. TEST BEFORE USE
1. Test manager sign-in with the authorised account.
2. Import a few test parts and confirm they appear on the public parts page.
3. Change a test price and confirm the customer page and counter preview show the same price.
4. Unpublish a test part and confirm it disappears publicly but remains visible in manager view.
5. Submit a test parts enquiry and verify a row appears in Supabase > Table Editor > parts_requirements.
6. Test public catalogue in a private/incognito browser window (not logged in).

SECURITY / LIMITATIONS
- GitHub repository source is public, so supabase-config.js is visible. This is expected: it contains only the Supabase URL and anon/public key. Database security is enforced by Row Level Security (RLS).
- NEVER place Supabase service_role key, database password or manager password in GitHub or browser code.
- Admin page is not hidden by obscurity; its data actions are protected by Supabase Auth and RLS.
- Do not make customer or supplier cost/margin data part of the public parts catalogue. Only the selling price is shown.
- Parts catalogue, manager access and requirement submission are connected after setup. Quotations, stock ledger, counter POS, invoice generation, payment recording and reports are NOT implemented in this release.
- Supabase is a separate hosted backend; GitHub Pages remains the static website host. Check Supabase plan limits, backups, data retention and privacy obligations before production use.
