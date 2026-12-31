#!/usr/bin/env bash
# install.sh — links the agent into ~/.local/bin and downloads what it needs. No sudo, and your own config files are not changed.
#   ./install.sh               check, link, download, test
#   ./install.sh --link        check and link only
#   ./install.sh --uninstall   removes the links. Your data stays until you delete ~/.local/share/s10-hand
set -euo pipefail
HERE="$(dirname "$(readlink -f "$0")")"; TO="${HOME:?}/.local/bin"
FILES=(s10-hand s10-hand-brain s10-hand-ear s10-hand-see s10-hand-setup)
ok()  { printf '  \e[32m✓\e[0m %s\n' "$*"; }
bad() { printf '  \e[31m✗\e[0m %s\n' "$*"; missing=1; }
missing=0

case "${1:-}" in
  "" | --link) ;;
  --uninstall)
    pkill -f "^/usr/bin/python3 .*/s10-hand( --warm)?$" 2>/dev/null || true
    for f in "${FILES[@]}"; do      # only links that point into this folder
      if [ -L "$TO/$f" ] && [ "$(readlink -f "$TO/$f")" = "$HERE/bin/$f" ]; then unlink "${TO:?}/${f:?}"; ok "removed $TO/$f"; fi
    done
    echo "  Your data is still in ~/.local/share/s10-hand. Remove the lines you added to the niri and Ghostty config yourself."
    exit ;;
  *) sed -n '2,5s/^# \{0,1\}//p' "$0"; exit 2 ;;
esac

[ "$(id -u)" != 0 ] || { echo "Run this as yourself, not as root."; exit 1; }
echo "What has to be there"
if command -v niri >/dev/null; then
  v=$(niri --version | grep -oE '[0-9]+\.[0-9]+' | head -1 || true)
  if [ "$v" = 26.04 ]; then ok "niri $v"; else bad "niri 26.04 is needed, you have ${v:-an unknown version}: niri-computer-use acts only on that one"; fi
else bad "niri is missing. This agent works on the niri desktop only"; fi
if /usr/bin/python3 - 2>/dev/null <<'P'
import sys
assert sys.version_info >= (3, 11)
import cairo, gi
gi.require_foreign("cairo")
gi.require_version("Gtk", "3.0")
gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gtk, GtkLayerShell
P
then ok "Python and GTK"; else bad "Python 3.11 with GTK is missing. On Arch:  sudo pacman -S python-gobject python-cairo gtk3 gtk-layer-shell"; fi
if /usr/bin/python3 "$HERE/bin/s10-hand-brain" --box 2>/dev/null; then ok "the lock-box closes"
else bad "the lock-box does not close: Linux 6.7 or newer with Landlock is needed"; fi
if [ -x "$TO/niri-computer-use" ] || [ -x "$HOME/.cargo/bin/niri-computer-use" ] || command -v niri-computer-use >/dev/null; then ok "niri-computer-use"
else bad "niri-computer-use 0.2 or newer is missing: https://ayagmar.github.io/niri-computer-use/"; fi
for need in "ollama ollama" "uv uv" "parec libpulse" "wtype wtype" "wl-copy wl-clipboard" "playerctl playerctl" "notify-send libnotify" "gapplication glib2"; do
  if command -v "${need% *}" >/dev/null; then ok "${need% *}"; else bad "${need% *} is missing. On Arch:  sudo pacman -S ${need#* }"; fi
done
[ "$missing" = 0 ] || { echo; echo "Install what is missing and run this again. Nothing was changed."; exit 1; }

echo; echo "The links"
mkdir -p "$TO"
for f in "${FILES[@]}"; do      # first look at all of them, then change something
  if { [ -e "$TO/$f" ] || [ -L "$TO/$f" ]; } && [ "$(readlink -f "$TO/$f")" != "$HERE/bin/$f" ]; then
    echo "  $TO/$f is there already and is not from this folder. Nothing was changed. Move it away first."; exit 1
  fi
done
for f in "${FILES[@]}"; do ln -sfn "$HERE/bin/$f" "$TO/$f"; done
ok "in $TO. Keep this folder where it is"

[ "${1:-}" = --link ] || bash "$HERE/bin/s10-hand-setup"
cat <<END

Last step, by hand: add the lines from these two files to your own config.
  $HERE/examples/niri.kdl       the keys Mod+H and the emergency stop
  $HERE/examples/ghostty.conf   only if you want it to read your terminal
Then log out and in once, so that open apps tell it the names of their buttons.
END
