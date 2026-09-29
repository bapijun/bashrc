#!/usr/bin/env bash
#
# setup.sh - install shell config (linux/.bashrc or mac/.zshrc + .shells) into $HOME
#
# Usage:
#   ./setup.sh                    # auto-detect OS, install (backs up existing files)
#   ./setup.sh --force            # overwrite without prompting
#   ./setup.sh --no-backup        # skip backups
#   ./setup.sh --no-source        # don't source the installed file
#   ./setup.sh --os mac|linux     # force a platform
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FORCE=0
BACKUP=1
SOURCE=1
PLATFORM=""

for arg in "$@"; do
	case "$arg" in
		--force)     FORCE=1 ;;
		--no-backup) BACKUP=0 ;;
		--no-source) SOURCE=0 ;;
		--os)
			# value passed in next arg
			;;
		--os=*)
			PLATFORM="${arg#--os=}"
			;;
		linux|mac)
			PLATFORM="$arg"
			;;
		-h|--help)
			sed -n '2,14p' "$0"
			exit 0
			;;
		*)
			echo "Unknown option: $arg" >&2
			exit 1
			;;
	esac
done

if [ -z "$PLATFORM" ]; then
	case "$(uname)" in
		Darwin) PLATFORM=mac ;;
		Linux)  PLATFORM=linux ;;
		*)
			echo "ERROR: cannot detect OS. Use --os linux or --os mac." >&2
			exit 1
			;;
	esac
fi

case "$PLATFORM" in
	linux)
		SHELL_FILE=".bashrc"
		DEST_FILE="$HOME/.bashrc"
		;;
	mac)
		SHELL_FILE=".zshrc"
		DEST_FILE="$HOME/.zshrc"
		;;
	*)
		echo "ERROR: unknown platform '$PLATFORM' (expected linux or mac)." >&2
		exit 1
		;;
esac

SRC_DIR="$SCRIPT_DIR/$PLATFORM"
SRC_SHELL="$SRC_DIR/$SHELL_FILE"
SRC_SHELLS="$SRC_DIR/.shells"

if [ ! -f "$SRC_SHELL" ] || [ ! -d "$SRC_SHELLS" ]; then
	echo "ERROR: $SRC_DIR is missing $SHELL_FILE or .shells." >&2
	exit 1
fi

# ---------------------------------------------------------------------------
# Self-conflict check.
#
# The install target is "$DEST_FILE" (a FILE), but the platform folder's
# sibling is also named "$SHELL_FILE". If this repo's platform folder itself
# was placed at the target path, "$DEST_FILE" would be a DIRECTORY and can
# never also be the real file the shell sources. Abort with guidance.
# ---------------------------------------------------------------------------
if [ -d "$DEST_FILE" ]; then
	dest_dir="$(cd "$DEST_FILE" && pwd)"
	if [ "$dest_dir" = "$SRC_DIR" ]; then
		echo "ERROR: the $PLATFORM folder is placed at $DEST_FILE (a directory)." >&2
		echo "The shell reads $DEST_FILE as a FILE, so the folder name conflicts." >&2
		echo "Move/clone it to a neutral name first, e.g.:" >&2
		echo "  mv \"$DEST_FILE\" \"$HOME/.dotfiles\" && cd \"$HOME/.dotfiles\" && ./setup.sh" >&2
		exit 1
	else
		echo "ERROR: $DEST_FILE already exists and is a DIRECTORY (not this repo)." >&2
		echo "A file cannot replace a directory. Move it aside first, e.g.:" >&2
		echo "  mv \"$DEST_FILE\" \"$DEST_FILE.unused\"" >&2
		exit 1
	fi
fi

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
confirm_or_skip() {
	# $1 = path being replaced; returns 0 to proceed, 1 to skip
	[ "$FORCE" -eq 1 ] && return 0
	local ans
	read -r -p "$1 already exists. Overwrite? [y/N] " ans
	[[ "$ans" =~ ^[Yy]$ ]]
}

backup_if_needed() {
	# $1 = existing path to back up
	[ "$BACKUP" -eq 1 ] || return 0
	[ -e "$1" ] || return 0
	local bak="${1}.bak.$(date +%Y%m%d%H%M%S)"
	cp -a "$1" "$bak"
	echo "Backed up $1 -> $bak"
}

install_file() {
	local src="$1"
	local dst="$2"
	local name
	name="$(basename "$src")"
	if [ -e "$dst" ]; then
		confirm_or_skip "$dst" || { echo "Skipping $name"; return; }
		backup_if_needed "$dst"
	fi
	cp -a "$src" "$dst"
	echo "Installed $dst"
}

install_dir() {
	local src="$1"
	local dst="$2"
	local name
	name="$(basename "$src")"
	if [ -d "$dst" ] && [ "$(cd "$dst" && pwd)" = "$SRC_DIR" ]; then
		echo "Skipping $dst (it is this repo itself)."
		return
	fi
	if [ -e "$dst" ]; then
		confirm_or_skip "$dst" || { echo "Skipping $name"; return; }
		backup_if_needed "$dst"
	fi
	rm -rf "$dst"
	cp -a "$src" "$dst"
	echo "Installed $dst"
}

# ---------------------------------------------------------------------------
# Install
# ---------------------------------------------------------------------------
echo "Platform: $PLATFORM"
install_file "$SRC_SHELL" "$DEST_FILE"
install_dir  "$SRC_SHELLS" "$HOME/.shells"

if [ "$SOURCE" -eq 1 ] && [ "$PLATFORM" = "linux" ]; then
	echo "Sourcing ~/.bashrc ..."
	. "$DEST_FILE"
fi

echo "Done. Open a new shell or run: source $DEST_FILE"
