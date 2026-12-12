# Octagon Clash

3D MMA fighting game set at McMorran Arena in Port Huron, MI. A Christopher Hoffman Films game.

- `www/` is the whole game (HTML + Babylon.js + 3D fighters + animations). It runs in any browser.
- Capacitor wraps `www/` into an Android and an iPhone app.
- GitHub Actions builds everything for you, so you don't need Android Studio or a Mac.

## Builds (GitHub Actions)

| Workflow | What it makes | When it runs |
| --- | --- | --- |
| Web version | Playable site on GitHub Pages | Every push to `main` |
| Android APK | `app-debug.apk` (install on any Android) + signed release APK/AAB if signing secrets exist | Every push to `main` |
| iOS IPA | `OctagonClash-unsigned.ipa` (sideload with Sideloadly/AltStore, or sign for TestFlight) | Run it by hand from the Actions tab |

Download build results from the Actions tab: open the latest run, scroll to **Artifacts**.

## Run it on your computer

```
npm run serve
```
Then open http://localhost:8080 (needs Node 24+).

## Optional secrets for a signed Android release
`ANDROID_KEYSTORE_B64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.
