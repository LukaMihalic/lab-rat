# Lab Rat

A lab companion for the bench: experiments with step-by-step protocols and timers, protein assays, gel loading plans, a recipe library for buffers and solutions, a shared chemical storage list for the whole lab, calculators, alarms and notes.

It runs in the browser and installs on a phone or computer like a normal app. It works offline and syncs between your devices through a free Supabase database.

**Open the app:** https://lukamihalic.github.io/lab-rat/

---

## Using the app

### Install it

- **Android (Chrome):** open the link → menu ⋮ → **Install app** (or *Add to Home screen*).
- **Computer (Chrome or Edge):** open the link → install icon on the right of the address bar → **Install**.
- **iPhone (Safari):** open the link → Share button → **Add to Home Screen**.

### Sign in or use it without an account

On the first start you can **sign in / create an account**, or tap **Use without an account**.

- **With an account**, your data syncs between your phone and computer, and you can share a storage list with your lab and share projects with others.
- **Without an account**, everything stays on that one device. You can sign in later in **Settings**, and what you made comes with you.

After the first start, a short tour shows the main buttons. You can run it again any time from **? → Take the quick tour**. The **?** button also has a searchable help for everything the app does.

### Main parts

| Tab | What it is for |
|---|---|
| **Experiments** | Start an experiment from a method (Western blot, BCA/Lowry, ELISA, IHC, qPCR…). The methods are ready-made default protocols that you can adapt and save as your own default. Group experiments into projects and folders. |
| **Recipes** | Buffers and solutions. Set the volume and every amount is recalculated. Each component shows where it is kept in Storage. |
| **Storage** | Where each chemical is kept (lab, fridge or cabinet, shelf), with type and tags, filters, moving many items at once and an order list. It can be shared with your whole lab. |
| **Calcs** | Gel casting, antibody dilution, C₁V₁ = C₂V₂, molar mass. |
| **Clock** | Timers, stopwatch and alarms. |
| **Notes** | Quick notes. |

Other things worth knowing:

- **Print a bench sheet** from an experiment (Steps → Print).
- **Mark an experiment** as worked or didn't work (Report tab).
- **Share a project read-only** with your mentor: open the project → **🔗 Share** → **Create link**. Whoever has the link can view it without an account. **Stop sharing** turns the link off.
- **Backups:** Settings → **Export backup** / **Import backup**.
- **Sign out** first uploads anything not yet synced, then removes your data from that device.
- **Delete my account** (Settings) removes your account and all your data.

## Privacy

Data is stored in the app's Supabase database and each user can only see their own. Each user can export their data (Export backup) and delete their account with all their data (Delete my account). The app has no analytics or ads. Don't store personal data about patients or study participants in it.

## Images

Images are stored with their experiment and sync with the account. When saved they are scaled down to about 1600 px on the longer side (up to ~230 KB) so syncing stays fast. Keep the originals elsewhere.
