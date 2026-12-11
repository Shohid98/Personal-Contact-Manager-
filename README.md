# Personal Contact Manager

A responsive, single-owner factory and contact manager for GitHub Pages + Supabase.

## Included
- Single owner login using Supabase Auth
- Owner-only database access enforced by Supabase Row Level Security (RLS)
- Factory and contact create/edit
- Global live search on the Contacts page across every factory, including names, primary/alternate phone numbers, designations, email, notes and factory names
- Live contact suggestions while typing, plus factory/designation filters and sorting
- Premium contact cards, full contact profiles, favorites, multiple phone numbers, one-tap copy, Call, WhatsApp and native Share
- Duplicate phone detection, bulk select/archive, CSV export, contact notes and recently-contacted tracking
- Direct phone calls and WhatsApp chat links
- Soft-delete archive and restore
- Permanent deletion only from Archive
- Owner password change
- Responsive mobile/desktop layout

## Setup (one-time)

### 1. Create Supabase project
1. Go to https://supabase.com and create a project.
2. Open **Authentication → Users → Add user**.
3. Create your one owner account with email and password. Keep these credentials private.
4. Copy the user's **UID** from the Users table.
5. Open **Project Settings → API** and copy the Project URL and `anon` / publishable key. Never copy the `service_role` key.

### 2. Create database tables and security
1. Open **SQL Editor → New query**.
2. Open `supabase-setup.sql`.
3. Replace every occurrence of `184b1412-b38a-4c02-bd1a-9b7da6a24f0b` with the owner UID copied above.
4. Run the script. If you already have the previous version installed, run `supabase-update-v3.sql` once instead; it adds the new contact fields without deleting existing records.
5. In Authentication settings, disable public sign-ups if you do not need any additional accounts. Keep only the owner account.

### 3. Configure the website
Open `index.html` in a text editor and find:
- `https://hrliieqyjvaskpvuwblu.supabase.co` → paste Project URL
- `(already configured in index.html)` → paste anon / publishable key
- `184b1412-b38a-4c02-bd1a-9b7da6a24f0b` → paste owner UID

Save the file. Do not put the service_role key in this file.

### 4. Publish on GitHub Pages
1. Create a new GitHub repository, e.g. `factory-contact-manager`.
2. Upload `index.html` to the repository root.
3. Upload `supabase-setup.sql` and this README too (optional, but useful for your records).
4. Open **Settings → Pages**.
5. Under Build and deployment, choose **Deploy from a branch**.
6. Select branch `main`, folder `/ (root)`, then Save.
7. Wait for GitHub to publish the site. Open the Pages URL and sign in.

## Using the app
- **Add Factory:** add factory name, location and notes.
- **Open a factory card:** add contacts with name, mobile, designation, email and notes.
- **Search:** open Contacts. The single search box searches all active contacts across all factories as you type. One character or digit is enough to show matching suggestions. Select a suggestion to open its profile. Dashboard and More do not contain duplicate search entries.
- **Call:** uses the phone dialer on your device.
- **WhatsApp:** opens a WhatsApp chat link. Save phone numbers with country code if possible (Bangladesh numbers such as 8801XXXXXXXXX or local 01XXXXXXXXX are supported).
- **Archive:** moves a factory/contact out of active lists without deleting it.
- **Restore:** returns archived items.
- **Delete forever:** available only in Archive and cannot be undone.
- **Password:** use the Password button / More → Change Password while signed in. Forgot Password on the login screen emails a recovery link; set the new password from the recovery screen.

## Important backup and reliability notes
No online service can honestly guarantee that data will never be lost. Supabase is cloud-hosted, but you should also export/backup your data regularly from the Supabase dashboard (Database backups / CSV export). For important business contacts, keep an encrypted offline backup too.
The app's Archive is a soft delete, not a database backup. A factory permanently deleted from Archive also deletes its associated contacts.
GitHub Pages serves a public static website. The database remains protected by Supabase RLS; the anon key is designed to be public. Security depends on the owner UID being correct and the SQL policies being installed exactly as described.

## Troubleshooting
- **Setup required:** one of the three config values in `index.html` is still a placeholder.
- **Invalid login:** check the owner email/password in Supabase Authentication.
- **Not authorized:** make sure `OWNER_UID` in `index.html` matches the Supabase user's UUID and the UUID in both SQL policies.
- **Could not load data / permission denied:** verify that both RLS policies exist and contain the correct UUID.
- **WhatsApp number wrong:** store international format where possible, e.g. `8801712345678`.


## Latest update
- Redesigned the owner sign-in page for desktop and mobile.
- Fixed the configuration check: the configured Owner UID is validated as a UUID instead of being incorrectly rejected.
- Supabase URL, anon public key and Owner UID are already inserted in `index.html`.
- The SQL policies already contain the configured Owner UID.
- Never use a `service_role` key in the website.


## Latest update
- Premium Navy / Teal / White workspace styling.
- Designation is a saved dropdown list. Add or delete options from the contact form; deleting an option does not alter existing contacts.
- Back navigation follows the previous screen instead of forcing a jump to the factory list.
- Generic sample placeholders only (ABC / XYZ / Example); no personal factory or contact examples are included.
- Run the updated `supabase-setup.sql` once to create the secure `designation_options` table. Existing factory and contact records remain unchanged.


## Android installation (PWA)
1. Upload **all files and folders** from this ZIP to the same GitHub Pages site root. Keep `manifest.webmanifest`, `sw.js`, and the `icons/` folder beside `index.html`.
2. Open the HTTPS GitHub Pages website in **Google Chrome on Android**.
3. Sign in, then tap **Install App** if the button appears. You can also use Chrome ⋮ → Install app / Add to Home screen.
4. Launch it from the Android home screen. It opens in a standalone app window.

The PWA caches the app shell for faster reopening. Contact/factory data and sign-in still require an internet connection because they are stored securely in Supabase. Do not upload only `index.html`; the manifest, service worker, and icons are required.


## Updated premium interface (December 2026)
- Refreshed Login, Dashboard, Contact List and responsive mobile layouts to match the supplied Navy / Teal / White reference.
- Added global Contact List and dashboard quick actions.
- Designation is a saved dropdown; use **Manage** beside the field to add or delete options. Existing contact designation text is retained if an option is deleted.
- Browser Back and the in-app Back action follow the previous screen in the navigation history.
- PWA cache version updated; upload the complete package, including `manifest.webmanifest`, `sw.js`, and `icons/`.
- Demo names, factories and contact details are sample-only. They are not automatically inserted into the live Supabase database. The CSV template includes the sample contacts shown in the reference.

### GitHub Pages update
Replace the existing site files with every file in this ZIP (keep the `icons` folder). Then open the published HTTPS site in Chrome and choose **Install App** or Chrome menu → **Install app**.


## Version 3 contact management update
- Search is now available only on the Contacts page. It searches every active factory's contacts by name, primary/alternate phone, designation, email, notes and factory name, with live suggestions.
- Removed duplicate search entries from Dashboard and More. Logout is available only from the top Profile menu.
- Contact cards now show Favorite, phone copy, Call, WhatsApp and View Profile. The three-dot menu provides Edit, Edit Notes, Share, Archive and permanent Delete.
- Contact profiles include all saved phone numbers, factory, notes and created/updated/last-contacted dates.
- Added multiple phone numbers, duplicate-number warning, Favorites, filters, sorting, bulk selection, bulk archive and CSV export.
- Run `supabase-update-v3.sql` once in Supabase SQL Editor before using these new fields. Existing contact rows are preserved.
- For Forgot Password, add your published GitHub Pages URL under Supabase → Authentication → URL Configuration → Redirect URLs. Keep the Site URL set to your published GitHub Pages URL.
- Service worker cache updated to v3. Upload all package files together.


## Mobile UI refinement (UI v4)
- Reference-matched four-tile bottom navigation: Home, Factories, Contacts, More.
- Compact contact cards with smaller typography, selection checkbox beside the phone row, and no Added/Updated dates on the card.
- Added/Updated timestamps remain available in the full contact profile.
- Mobile edit form action footer stays visible while the form content scrolls.
- More popup closes automatically when navigating to another page or opening a factory/action.


## Version 5 UI fixes
- Mobile navigation now uses four separate rounded tiles inside a white tray, matching the supplied reference.
- Contact cards use compact typography and omit added/updated dates; dates remain in the full contact profile.
- Contact add/edit modal is layered above bottom navigation and keeps Cancel / Save Changes visible in a sticky footer while fields scroll.
- Service worker cache version updated to v5.


## v8 update: factory designation tags, follow-up reminders, Back behavior

- Factory detail now derives designation chips and contact counts from the active factory's current contacts. Selecting a chip filters that factory's list; All clears the filter.
- Follow-up reminders can be created with factory, contact, date/time and purpose. They are stored locally on the device, can be completed or rescheduled, and sync to Supabase when online after the SQL migration is installed. Due reminders are checked while the app is open.
- Android/PWA Back on Home now asks for a second Back press; inside other sections, the existing page-by-page history behavior is retained.
- The last successfully loaded factory/contact/designation data is cached locally for offline viewing. The Supabase SDK CDN response is cached by the service worker after a successful online load.

### Required Supabase setup for reminders
Run `reminders-update.sql` once in Supabase Dashboard → SQL Editor. This creates the owner-only reminders table and RLS policy.

### Offline limitations (important)
This release caches the last synced data for offline viewing and stores reminders locally while offline; locally created reminders sync when the device reconnects. It does **not** yet provide full offline create/edit/archive for factories and contacts: those existing operations still require Supabase connectivity. A PWA also cannot guarantee an exact alarm while the app is fully closed and the phone is offline. Due reminders are checked and surfaced while the app is open; browser notifications require permission and platform support.


## v9 navigation correction
- The ZIP contents are at the archive root. Upload the files inside the ZIP directly to the GitHub Pages repository root (do not upload the enclosing folder).
- Section navigation now uses an internal navigation stack rather than adding a browser history entry for every tab. Returning to Home clears the old section stack, so Home Back no longer reopens an older section.
- From a non-Home section, Back returns one section at a time. From Home, the first system Back shows the exit prompt; the second system Back is allowed to leave the PWA/browser history.
- The PWA still requires an internet connection for Supabase-backed factory/contact changes. Cached data and local reminders are available as documented; full offline mutation queue is not included in this build.


## v10 update (December 2026)
- Removed Add Factory, Add Contact and Bulk Import quick-action tiles from the Dashboard.
- Add Factory is now available in the Factories section. Add Contact remains in Contacts and within a factory. Bulk Import remains under More.
- Added a persistent Delete action for follow-up reminders. Deleted reminder IDs are retained locally until cloud deletion succeeds, preventing deleted cloud reminders from returning after refresh.
- Service-worker cache version updated to force the new app shell to be fetched.


## Premium UI refresh (v11)
- Reworked the complete app shell and dashboard to match the supplied navy/blue/pastel CRM reference.
- Sidebar section label changed from Factories to Network; database table names remain unchanged for compatibility.
- Responsive mobile navigation, updated dashboard cards, reminders, recent activity, quick actions and contact summary.
- No image/PDF upload or Firebase Storage feature added.


## v12 Mobile Sidebar Drawer
- Added a hamburger menu to the mobile header.
- Opens the existing full navigation sidebar as a left-side drawer with a dimmed overlay.
- Closes after navigation, outside tap, Escape, or switching to desktop width.
- Desktop sidebar and existing app data/schema are unchanged.


## v13 update
- Consolidated navigation into the main sidebar; removed the More menu.
- Logout is available only in the sidebar; profile logout menu removed.
- Added Contact Relationship Mapping with network selector, department filters, connected contact cards, and landscape horizontal scrolling for the mapping area.
- Bulk Import now includes a network selector so imported contacts are assigned to the chosen network.
- The rest of the website remains portrait/standard responsive layout; only the relationship map uses horizontal landscape-style scrolling.
- No database schema or file-storage changes required.


## v14 – Bulk Add mobile modal fix
- Fixed Bulk Import modal sizing, padding, wrapping and button layout on mobile.
- Fixed Bulk Import event initialization order so controls bind reliably.
- Cancel, backdrop click and Escape now close the Bulk Import modal.
- Other application features and page orientation remain unchanged.


## v15 – Network Relationship Export
- Added Save PDF and Save High Resolution JPG controls to Contact Relationship Mapping.
- Exports the selected network and the currently selected department filter (All or one department).
- Export artwork contains only the company name, connector lines, designation, contact name and mobile number; no app header, footer, dashboard, rating, address or activity content.
- PDF uses A4 landscape pages, with up to four contacts per page. JPG uses a 2× high-resolution render of the selected contact set.
- No database schema, storage bucket, or image/PDF upload feature added.
- Service-worker cache version updated to v15.
\n\n## v16 Relationship Export Fix\n- Export controls are explicitly visible in the Network Relationship toolbar, including mobile layout.\n- PDF remains A4 landscape; each page shows up to 10 compact contact cards in one row.\n- High-resolution JPG uses a 3600px-wide layout with up to 10 cards per row.\n

## v21 Speed Optimization
- Dashboard paints the last saved local snapshot immediately after login, then refreshes from Supabase.
- Secondary archive and reminder sync no longer block the main dashboard refresh.
- Contact search uses a prebuilt search index and a short debounce.
- All Contacts initially renders 50 cards and adds more on demand; export and filtering still operate on the complete in-memory dataset.


## PWA branding update (v22)
The premium Personal Contact Manager app icon pack is included in `icons/`. The web manifest, browser favicons, Apple touch icon, and service-worker cache have been updated to use these assets. Upload the contents of this `pcm_fix` folder to the root of your GitHub Pages repository, replacing the previous app files.
