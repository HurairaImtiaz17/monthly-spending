# Monthly Spending

A static monthly spending calculator. It works locally by default and can sync entries across devices with Supabase.

## Enable Cloud Sync

1. Create a free project at [Supabase](https://supabase.com/).
2. In the Supabase SQL Editor, run the contents of [`supabase-setup.sql`](supabase-setup.sql). The tables are protected by row-level security so each signed-in user can access only their own rows.
3. Publish the app using the steps below, then in Supabase Authentication → URL Configuration set the Site URL to the published address and add that address to the allowed redirect URLs.
4. In Supabase Authentication settings, enable email/password sign-in. Create your account from the app's **Cloud sync** dialog. If email confirmation is on, confirm the message before signing in.
5. Copy the project's URL and its public publishable/anon key from Project Settings → API Keys. In the app, open **Cloud sync**, enter those two values, choose **Save connection**, then create your account or sign in.
6. On the first sign-in, the app offers to merge any entries already saved for that site in the browser. Sign in with the same account on your phone to access the synced ledger.

Browser storage is separated by website origin. Before moving from the local `file://` version to GitHub Pages, download a JSON backup from the local version. After publishing, open the hosted site, configure the project URL/key, sign in, then use **Restore** to import that backup. On each new device/browser, enter the URL and public key once and sign in.

The URL and publishable/anon key are public client configuration, not passwords. Never use a service-role or secret key in this website. The row-level security policies in the SQL file are required. For a personal app, after creating your account you can disable new sign-ups in Supabase Authentication settings; existing-account sign-in will continue to work.

Cloud data is also cached in the current browser for offline access. Keep using **Backup** to download a separate JSON copy. Supabase's free projects currently have usage limits and may pause after a period of inactivity; see [current pricing](https://supabase.com/pricing).

## Publish for Phone and Desktop

1. Create a GitHub repository and add `index.html`, this README, the SQL setup file, and the `.github/workflows/pages.yml` workflow. Do not commit personal expense data.
2. In the repository, open **Settings → Pages** and set the build source to **GitHub Actions**. The workflow deploys `index.html` whenever you push to `main`.
3. Open the published `https://<your-user>.github.io/<repository>/` address on your phone and desktop. Sign in to the same Supabase account on both.

GitHub Pages hosts the static app over HTTPS at no charge for public repositories. The exchange-rate request, Supabase sign-in, and cloud sync require an internet connection; local entries remain available in the browser if cloud access is unavailable.