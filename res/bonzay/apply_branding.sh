#!/usr/bin/env bash
# Apply Bonzay Suporte branding + server binding after submodule checkout.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
CONFIG="$ROOT/libs/hbb_common/src/config.rs"
PATCH="$ROOT/res/bonzay/hbb_common-bonzay.patch"

if [[ ! -f "$CONFIG" ]]; then
  echo "hbb_common config not found: $CONFIG" >&2
  exit 1
fi

if grep -q 'rustdesk.bonzay.net' "$CONFIG"; then
  echo "Bonzay branding already present in hbb_common."
else
  if [[ -f "$PATCH" ]]; then
    git -C "$ROOT/libs/hbb_common" apply "$PATCH" || {
      # Fallback sed if patch context drifts
      sed -i 's/RwLock::new("RustDesk".to_owned())/RwLock::new("Bonzay Suporte".to_owned())/g' "$CONFIG"
      sed -i 's|pub const RS_PUB_KEY: \&str = "OeVuKk5nlHiXp+APNn0Y3pC1Iwpwn44JGqrQCsWqmBw="|;|pub const RS_PUB_KEY: \&str = "9HLdWlD+E4VunR9C0mG7WHEp+BV1ztmi4lZ1lI2VfQc="|;|g' "$CONFIG"
      sed -i 's|pub const RENDEZVOUS_SERVERS: \&\[\&str\] = \&\["rs-ny.rustdesk.com"\];|pub const RENDEZVOUS_SERVERS: \&[\&str] = \&["rustdesk.bonzay.net", "suporte.bonzay.net"];|g' "$CONFIG"
    }
  fi
fi

echo "Bonzay Suporte network binding:"
echo "  ID/Rendezvous: rustdesk.bonzay.net (alias suporte.bonzay.net)"
echo "  Key: 9HLdWlD+E4VunR9C0mG7WHEp+BV1ztmi4lZ1lI2VfQc="
