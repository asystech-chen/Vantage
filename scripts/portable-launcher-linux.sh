#!/bin/sh
# Vantage portable launcher (Linux)
# Keeps the profile inside the portable folder, but lets the browser's
# profile-location setting override it through Data/vantage-profile.ini.
set -eu

HERE="$(cd "$(dirname "$0")" && pwd)"
DATA="$HERE/Data"

export HOME="$DATA"
export XDG_CONFIG_HOME="$DATA/config"
export XDG_CACHE_HOME="$DATA/cache"
export XDG_DATA_HOME="$DATA/share"
export XDG_STATE_HOME="$DATA/state"

mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME" \
  "$XDG_STATE_HOME" "$DATA/profile"

INI="$DATA/vantage-profile.ini"
if [ ! -f "$INI" ]; then
  if [ -f "$DATA/vantage-profile.default.ini" ]; then
    cp "$DATA/vantage-profile.default.ini" "$INI"
  else
    printf '[Profile]\nPath=profile\n' > "$INI"
  fi
fi

# Older builds kept the profile under XDG_CONFIG_HOME.  If Data/profile has
# not been used yet, point the config at the existing profile instead of
# silently creating a new one.
if [ ! -f "$DATA/profile/prefs.js" ] &&
  [ "$(sed -n 's/^Path=//p' "$INI" 2>/dev/null | tr -d '\r')" = "profile" ]; then
  OLD_PROFILE="$(find "$DATA/config/vantage/vantage" -maxdepth 1 -type d \
    -name '*.default*' 2>/dev/null | head -n 1)"
  if [ -n "$OLD_PROFILE" ]; then
    REL="${OLD_PROFILE#"$DATA/"}"
    printf '[Profile]\nPath=%s\n' "$REL" > "$INI"
  fi
fi

exec "$HERE/vantage/vantage" -no-remote "$@"
