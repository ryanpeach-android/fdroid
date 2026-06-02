# fdroid

My personal [F-Droid](https://f-droid.org) repository, built with
[`fdroidserver`](https://gitlab.com/fdroid/fdroidserver) and published to
GitHub Pages.

**Repository URL** (add this in the F-Droid app under
*Settings → Repositories → +*):

```
https://ryanpeach-android.github.io/fdroid/repo
```

## Layout

| Path                          | Purpose                                                        |
| ----------------------------- | -------------------------------------------------------------- |
| `config.yml`                  | Repo configuration (no secrets — passwords come from env vars) |
| `icon.png`                    | Repo icon (copied into `repo/icons/` when the index is built)  |
| `repo/`                       | Published APKs (the signed index is generated here by CI)      |
| `metadata/`                   | One YAML file per app (auto-generated, then hand-edited)       |
| `scripts/generate-keystore.sh`| One-time signing-key generator                                 |
| `.github/workflows/deploy.yml`| CI: rebuilds the index and deploys to GitHub Pages             |
| `index.html`                  | Landing page served at the Pages root                          |

The signing index and other generated files (`repo/index*`, `repo/entry*`,
`repo/diff/`, …) are **not** committed — CI regenerates them on every build and
publishes them straight to Pages.

## One-time setup

1. **Generate the signing keystore** on a trusted machine:

   ```bash
   ./scripts/generate-keystore.sh
   ```

   This creates `keystore.p12` (git-ignored — never commit it) and prints the
   values to store as secrets. Back up the keystore and passwords somewhere
   safe; losing them means clients can no longer update from the repo.

2. **Add the GitHub Actions secrets**
   (*Settings → Secrets and variables → Actions*):

   - `KEYSTORE_P12_BASE64` — base64 of `keystore.p12` (printed by the script)
   - `KEYSTORE_PASS` — the keystore password
   - `KEY_PASS` — the key password

3. **Enable GitHub Pages**: *Settings → Pages → Build and deployment →
   Source: GitHub Actions*.

## Adding or updating an app

1. Copy the signed release APK into `repo/`.
2. Commit and push to `main`.

The workflow rebuilds and signs the index and redeploys Pages. To add app
details (description, license, categories, …), edit the matching file in
`metadata/` — see [`metadata/README.md`](metadata/README.md).

## Building locally

You need the [Android SDK](https://developer.android.com/studio) (for `aapt2`),
a JDK, and `fdroidserver`:

```bash
pip install fdroidserver
export ANDROID_HOME=/path/to/android-sdk
export KEYSTORE_PASS=...   # from your keystore
export KEY_PASS=...
fdroid update --create-metadata
```

The signed index lands in `repo/`.
