# Fieldwell — Personal Fitness & Nutrition Agent (MVP)

Fieldwell is an offline-first, iPhone-friendly personal fitness and hydration companion. This is a working first prototype, not a medical product or a fully validated coaching system.

## What is implemented

- **Today dashboard:** workout, water and consistency snapshot.
- **Training:** editable gym equipment inventory; rule-based full-body template or an exact six-day Push/Pull/Legs schedule with recovery/core day; local start/finish exercise reference photos; set/rep/rest guidance; live session logging; local workout history.
- **Food insights:** temporarily removed from the visible app. Shows nutrition values, possible positives and things to consider without categorizing a food as universally “bad.” Basic recipe filtering supports user-entered allergy keywords, but does not verify packaged labels or cross-contact.
- **Hydration:** one-tap plain-water logging, custom entries, a user-entered plain-water tracking target, daily total and optional best-effort in-app reminders. The first build does not count water in foods or other drinks.
- **Progress:** local workout history, optional body-weight log and an activity timeline.
- **Privacy:** no sign-in, no analytics, no paid API calls, no server database. App records are stored in the current browser's local storage. Export and restore use a JSON backup.
- **PWA:** app manifest, icon assets and service-worker caching for the app shell.

## Run on Windows

Install Python 3 if it is not already available. No `npm install` or Python packages are required.

### Use the included launcher

Double-click `run-local.bat`. It starts a local server, opens `http://localhost:8000`, and keeps the server running until you close the terminal window.

### Use PowerShell

1. Extract this folder to a convenient location.
2. Open PowerShell in the extracted `personal-health-agent` folder.
3. Run:

   ```powershell
   py -m http.server 8000
   ```

4. Open `http://localhost:8000` in a desktop browser.

The service worker only works in a secure context (localhost is treated as secure). Opening `index.html` directly with `file://` will not enable the PWA/offline cache.

## Install on your iPhone

For the first iPhone install, publish the static files to an HTTPS static host. The app requires no backend; GitHub Pages is one possible free static-hosting option, subject to GitHub's current account/repository terms.

1. Create a GitHub repository for the app and upload the **contents** of this folder to the repository root (`index.html`, `app.js`, `styles.css`, `sw.js`, `manifest.json`, `icons/`, etc.). Do not upload your personal backup JSON.
2. In the repository, open **Settings → Pages**. Choose deployment from the `main` branch and the root (`/`) folder, then save.
3. Once GitHub Pages shows the published HTTPS address, open it in **Safari on your iPhone**.
4. Tap the Share button, choose **Add to Home Screen**, enable **Open as Web App** if that option appears, and tap **Add**.
5. Open Fieldwell from the new Home Screen icon and leave it open long enough for the app shell to load/cache. Then test airplane mode by closing and reopening it.

Publishing instructions can vary as hosting providers change. The repository needs to contain only the app files; it doesn't need secrets or an API key.

### Important local-data behaviour

- Your local records are attached to the site/browser storage on that device. They are **not automatically synced** with the Windows browser or another iPhone.
- Export a backup from **Settings → Export backup JSON** before clearing website data, changing browsers, or moving devices. Keep that file private because it can include personal health notes.
- Restoring a backup replaces the current on-device records after confirmation.
- Never commit a personal export/backup file to a public repository.

## How the rules work

- Workout generation is a transparent, deterministic template. The PPL preset follows a Monday–Saturday split: Push A, Pull A, Legs, Recovery + Core, Push B and Pull B, with Sunday as rest. It supplies set/rep/rest guidance and should be adjusted for available equipment, recovery and professional advice. Exercise illustrations are original, simplified vector cues showing approximate start and finish positions; they are not form correction, and they may not represent every equipment variation precisely. The optional six-day schedule runs Push A, Pull A, Legs A, Push B, Pull B, Legs B from Monday through Saturday, with Sunday as rest. A/B sessions use different emphasis and exercise variations where equipment permits. For missed sessions, choose the weekday workout or continue from the next PPL workout after your latest completed session; Sunday remains a rest day. Shorter session settings use fewer movements. It does not assess form or diagnose injuries, and it does not implement an evidence-audited adaptive periodization model.
- Progression is deliberately not automatic. Log actual sets/reps/loads and make changes gradually, considering technique and effort.
- Food catalogue values are generic approximate values tied to a displayed food preparation/basis. They are starter data, not a validated national food database import. Actual recipe values vary with ingredients, brand, preparation and serving size. Packaged label entry uses only the values you provide.
- The sodium/saturated-fat notes are context prompts, not a clinical score. Sugar on the generic catalogue is **not** treated as added sugar.
- Hydration does not prescribe a universal intake. You must enter a plain-water tracking target from guidance appropriate to your situation; this build logs plain water only, not water in other drinks/food. The app warns against forcing fluids and recognizes medical fluid restrictions.
- Reminder timing is best-effort while the app is open. iOS browsers may not deliver scheduled reminders while the app is closed; reliable native local notifications would require a different implementation.

## Current limitations / next steps

This build is the first runnable foundation. Before relying on it for an ongoing training/nutrition routine, the next development pass should:

1. Audit every scientific rule against current authoritative references and document the supporting evidence and limits.
2. Replace/expand starter food values using a verified food-composition dataset (including Indian foods and clear raw/cooked bases).
3. Expand the starter multi-day program with more exercise substitutions, performance-aware progression, weekly volume checks and test cases.
4. Improve inventory unit conversion and support product-label data saved to a custom food catalogue.
5. Add meal-plan scheduling, nutrition totals across a day/week, and clearer data-quality flags.
6. Test install/offline/update/backup behaviours on the target iPhone and Safari version.
7. Strengthen allergen handling with structured ingredient declarations, clearer warnings, and testing; basic keyword blocking is not sufficient to guarantee allergen safety.
8. Consider a native iOS wrapper only if HealthKit, dependable scheduled local notifications or other native capabilities become essential.

## Development checks

There are no runtime dependencies. Validate JavaScript syntax with:

```powershell
node --check app.js
```

Serve via localhost/HTTPS, then verify: profile save; workout generation; session logging; equipment toggles; water logging/target; weight logging; export/restore; offline reload.

## Privacy reminder

Fieldwell is designed to run locally, but data saved in browser storage can be lost if site data is cleared or the browser evicts it. Use backups. If you deploy this publicly, anyone with the hosted address can open the empty app, but their records remain in their own browser storage unless they export and share them.
