#!/usr/bin/env bash
# cava-plus installer — installs into ~/.local/bin (no root needed for the script itself).
# Usage:  ./install.sh            install / update
#         ./install.sh --uninstall
set -euo pipefail

BIN_DIR="$HOME/.local/bin"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ "${1:-}" == "--uninstall" ]]; then
    rm -f "$BIN_DIR/cava-plus"
    rm -rf "$HOME/.cache/cava-plus" "$HOME/.config/cava-plus"
    echo "cava-plus removed, including any saved Spotify cookie. (cava and playerctl were left installed.)"
    exit 0
fi

echo "== cava-plus installer =="

# 1. dependencies -------------------------------------------------------------
missing=()
command -v python3   >/dev/null || missing+=(python3)
command -v cava      >/dev/null || missing+=(cava)
command -v playerctl >/dev/null || missing+=(playerctl)

if ((${#missing[@]})); then
    echo "Missing: ${missing[*]}"
    if command -v apt >/dev/null; then   cmd="sudo apt install -y ${missing[*]}"
    elif command -v dnf >/dev/null; then cmd="sudo dnf install -y ${missing[*]}"
    elif command -v pacman >/dev/null; then cmd="sudo pacman -S --needed ${missing[*]}"
    elif command -v zypper >/dev/null; then cmd="sudo zypper install -y ${missing[*]}"
    else cmd=""; fi
    if [[ -n "$cmd" ]]; then
        read -r -p "Install them now with: $cmd ? [y/N] " ans
        if [[ "$ans" =~ ^[Yy]$ ]]; then $cmd; else echo "Install them yourself, then re-run ./install.sh"; exit 1; fi
    else
        echo "Please install ${missing[*]} with your package manager, then re-run ./install.sh"; exit 1
    fi
fi

python3 - <<'EOF' || { echo "Python 3.8 or newer is required."; exit 1; }
import sys; sys.exit(0 if sys.version_info >= (3, 8) else 1)
EOF

# 2. install the script ---------------------------------------------------------
mkdir -p "$BIN_DIR"
install -m 755 "$HERE/cava-plus" "$BIN_DIR/cava-plus"
echo "Installed: $BIN_DIR/cava-plus"

# 3. PATH check -----------------------------------------------------------------
case ":$PATH:" in
    *":$BIN_DIR:"*) echo "Done! Open a terminal and run:  cava-plus" ;;
    *)  echo
        echo "NOTE: $BIN_DIR is not on your PATH. Add this line to ~/.bashrc (or ~/.zshrc):"
        echo '    export PATH="$HOME/.local/bin:$PATH"'
        echo "then open a new terminal and run:  cava-plus"
        echo "(or run it right now with:  $BIN_DIR/cava-plus)" ;;
esac
