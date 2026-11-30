#!/usr/bin/env bash
# Prints version=X.Y.Z and url=... for the installer the signed catalog at
# $CATALOG_URL offers, after verifying its Ed25519 signature against
# $TRUST_ROOT (base64 of the 32-byte public key). Needs OpenSSL 3 and jq.
set -euo pipefail

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

curl -fsSL --retry 3 -o "$work/envelope.json" "$CATALOG_URL"
jq -er .catalog "$work/envelope.json" | base64 -d >"$work/catalog.json"
jq -er .signature "$work/envelope.json" | base64 -d >"$work/signature"
{ printf '\x30\x2a\x30\x05\x06\x03\x2b\x65\x70\x03\x21\x00'; printf '%s' "$TRUST_ROOT" | base64 -d; } >"$work/key.der"
[[ $(wc -c <"$work/key.der") -eq 44 && $(wc -c <"$work/signature") -eq 64 ]] \
  || { echo "malformed trust root or signature" >&2; exit 1; }
openssl pkeyutl -verify -pubin -keyform DER -inkey "$work/key.der" -rawin \
  -in "$work/catalog.json" -sigfile "$work/signature" >/dev/null \
  || { echo "stable catalog signature does not verify" >&2; exit 1; }

version=$(jq -er .installer.latestVersion "$work/catalog.json")
url=$(jq -er .installer.downloadURL "$work/catalog.json")
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bad version: $version" >&2; exit 1; }
[[ $url == https://*/Omarchy-Mac-Installer-$version.dmg ]] || { echo "download does not match $version: $url" >&2; exit 1; }
echo "version=$version"
echo "url=$url"
