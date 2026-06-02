#!/usr/bin/env bash
#
# Generate the F-Droid repository signing keystore.
#
# Run this ONCE on a trusted machine. The resulting keystore.p12 signs your
# repo index; if you lose it, clients will refuse updates and you must
# re-add the repo from scratch. Keep it (and the passwords) backed up safely.
#
# The keystore is git-ignored on purpose and must never be committed. This
# script prints the three values to store as GitHub Actions secrets so CI can
# rebuild and publish the repo.
#
set -euo pipefail

KEYSTORE="${KEYSTORE:-keystore.p12}"
ALIAS="${ALIAS:-fdroidrepo}"
DNAME="${DNAME:-CN=ryanpeach-android, OU=F-Droid}"

cd "$(dirname "$0")/.."

if [ -f "$KEYSTORE" ]; then
  echo "ERROR: $KEYSTORE already exists. Refusing to overwrite it." >&2
  exit 1
fi

read -rsp "Choose a keystore password (min 6 chars): " KSPASS; echo
read -rsp "Choose a key password       (min 6 chars): " KPASS;  echo

keytool -genkeypair -v \
  -keystore "$KEYSTORE" -storetype PKCS12 \
  -alias "$ALIAS" -keyalg RSA -keysize 4096 -validity 10000 \
  -storepass "$KSPASS" -keypass "$KPASS" \
  -dname "$DNAME"

echo
echo "============================================================"
echo "Keystore created at: $KEYSTORE"
echo
echo "Add these GitHub Actions repository secrets"
echo "(Settings -> Secrets and variables -> Actions):"
echo
echo "  KEYSTORE_P12_BASE64:"
base64 -w0 "$KEYSTORE" 2>/dev/null || base64 "$KEYSTORE"
echo
echo "  KEYSTORE_PASS: <the keystore password you just entered>"
echo "  KEY_PASS:      <the key password you just entered>"
echo "============================================================"
