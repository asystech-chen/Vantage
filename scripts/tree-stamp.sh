#!/usr/bin/env bash
# Generate/check a content fingerprint for the extracted + patched source tree.
# Usage:
#   scripts/tree-stamp.sh write [tree]
#   scripts/tree-stamp.sh check [tree]
#
# The fingerprint covers the inputs that make dir consumes: version, release,
# the patch list and every patch file listed in it, mozconfig, the patch
# driver, and the Firefox source tarball (size + mtime).
set -euo pipefail
cd "$(dirname "$0")/.."

cmd="${1:-check}"
tree="${2:-librewolf-$(cat version)-$(cat release)}"
stamp="$tree/.tree-stamp"

compute() {
  printf 'version=%s\n' "$(cat version)"
  printf 'release=%s\n' "$(cat release)"
  printf 'patches.txt=%s\n' "$(sha256sum assets/patches.txt | awk '{print $1}')"
  printf 'mozconfig=%s\n' "$(sha256sum assets/mozconfig | awk '{print $1}')"
  printf 'patcher=%s\n' "$(sha256sum scripts/librewolf-patches.py | awk '{print $1}')"

  local tarball="firefox-$(cat version)esr.source.tar.xz"
  [[ -f "$tarball" ]] || tarball="firefox-$(cat version).source.tar.xz"
  if [[ -f "$tarball" ]]; then
    printf 'tarball=%s %s\n' "$(stat -c '%s' "$tarball")" "$(stat -c '%Y' "$tarball")"
  else
    printf 'tarball=MISSING\n'
  fi

  local patch
  while IFS= read -r patch; do
    [[ -z "$patch" ]] && continue
    if [[ -f "$patch" ]]; then
      printf 'patch:%s=%s\n' "$patch" "$(sha256sum "$patch" | awk '{print $1}')"
    else
      printf 'patch:%s=MISSING\n' "$patch"
    fi
  done < <(grep -vE '^[[:space:]]*(#|$)' assets/patches.txt)
}

case "$cmd" in
  write)
    mkdir -p "$tree"
    compute | sha256sum | awk '{print $1}' > "$stamp"
    ;;
  check)
    [[ -f "$stamp" ]] || exit 1
    current="$(compute | sha256sum | awk '{print $1}')"
    [[ "$current" == "$(cat "$stamp")" ]]
    ;;
  *)
    echo "usage: $0 {write|check} [tree]" >&2
    exit 64
    ;;
esac
