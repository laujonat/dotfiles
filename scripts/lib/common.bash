# safe_link SRC DEST
# Symlinks SRC to DEST. If DEST already exists and is NOT a symlink,
# backs it up with a timestamp before replacing it.
safe_link() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "  backed up $(basename "$dest") → $backup"
  fi
  ln -sfn "$src" "$dest"
}
