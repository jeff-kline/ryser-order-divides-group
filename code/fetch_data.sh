#!/bin/sh
# Download Gordon's La Jolla Difference Set Repository ds.json at the pinned
# revision into data/ds.json (repository root) and check its SHA-256.
# The download is data only: nothing in it is executed.
set -eu
REV=e936aaba9374a96feb02fb2c1e8e5b68b135c421   # short form e936aaba
SHA=94324d16db357e77c1fda82d2ecccaf458373f1350ac163d8aa3b36a53feb062
URL="https://raw.githubusercontent.com/dmgordo/difference-sets/$REV/ds.json"
ROOT=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$ROOT/data"
curl -fsSL --max-time 300 -o "$ROOT/data/ds.json.part" "$URL"
GOT=$(shasum -a 256 "$ROOT/data/ds.json.part" | cut -d' ' -f1)
if [ "$GOT" != "$SHA" ]; then
  echo "SHA-256 mismatch: got $GOT, expected $SHA" >&2
  exit 1
fi
mv "$ROOT/data/ds.json.part" "$ROOT/data/ds.json"
echo "data/ds.json OK ($(wc -c < "$ROOT/data/ds.json" | tr -d ' ') bytes, sha256 $SHA)"
