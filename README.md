# Decision Coin

A decision coin for iPhone, iPad, and desktop. Flip a coin, spin a wheel for more than two choices, or split a group into teams, in one of six hand-styled themes.

## What it does

- **Six coin types:** Yes / No, Symbols (pick any two of 12 symbols), Spinner (3–8 options), Gut Check, Fortune, and Team Split
- **Modes:** flip once, best of 3, and elimination (spinner only)
- **Six themes:** Gilded, Oracle, Pop, Copper Penny, The Crypt, and Jade, each with its own coin art, fonts, colors, and landing sound
- **Your own coins:** create, edit, and delete coins; edit the current coin from the pencil chip above the coin
- **History:** recent flips and per-coin totals, saved on each device (browser local storage)
- **Installable:** works as a home-screen app with offline support when hosted over HTTPS

## Project layout

```
app/                  The app itself (static files, no build step)
  index.html          All markup, styles, and logic
  manifest.webmanifest, sw.js   Home-screen install + offline cache
  img/                Web-sized coin art, backgrounds, and icons
assets/
  generated/          Full-size images generated with Higgsfield (source art)
  optimize.sh         Makes the web-sized copies in app/img/
build-artifact.sh     Builds dist-artifact/ for publishing as a claude.ai Artifact
```

## Run it locally

Any static file server works. From the project folder:

```bash
cd app && python3 -m http.server 5173
```

Then open http://localhost:5173.

## Making changes

- Edit `app/index.html`. Themes live in the `THEMES` object, coin types in `TYPES` and `DEFAULT_COINS`, and symbols in `SYM`.
- After changing anything the offline cache should pick up, bump the `CACHE` name in `app/sw.js` (for example `decision-coin-v11`) so installed copies update.
- New or changed images: put the full-size file in `assets/generated/`, add it to `assets/optimize.sh`, and run `zsh assets/optimize.sh`.
- To refresh the claude.ai Artifact copy, run `./build-artifact.sh` and publish `dist-artifact/index.html` with the images from `app/img/`. The Artifact doesn't update on its own.

## Branches

- **main** is the live version: whatever is on main is what your phone app shows.
- **v0.2** (and later version branches) is where new work happens. When a version is ready, merge it into main and push.

## Publishing

### GitHub Pages (the phone app)

`.github/workflows/pages.yml` publishes the `app/` folder every time **main** is pushed.

One-time setup:

1. Publish the repository from GitHub Desktop with **main** checked out. It must be public for free GitHub Pages.
2. On github.com, open the repository's **Settings → Pages** and set **Source** to **GitHub Actions**.
3. Open the **Actions** tab and re-run "Publish to GitHub Pages" (or push main again). The site appears at `https://<your-username>.github.io/<repository-name>/`.
4. On iPhone or iPad, open that address in Safari and choose **Share → Add to Home Screen**.

To update the phone app: merge your version branch into main in GitHub Desktop (**Branch → Merge into current branch** while on main), then **Push origin**. The site updates in about a minute; the installed app picks it up the next time it opens. Bump the `CACHE` name in `app/sw.js` with each release so offline copies refresh.

The design mockups and the claude.ai Artifact build script were removed in v0.2; they're still in the git history (tag `v0.1`) if ever needed.
