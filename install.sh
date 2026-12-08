#!/usr/bin/env bash
# Research Notes Tree installer for macOS and Linux.
#   curl -fsSL https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.sh | bash
# Installs into the vault given as the first argument, or asks which of your Obsidian vaults to use.
# Run it again to update.
set -euo pipefail

REPO="bangyou0912/obsidian-research-notes-tree"
ID="thesis-tree"
BASE="https://github.com/$REPO/releases/latest/download"

say() { printf '%s\n' "$*"; }
die() { printf '安裝失敗：%s\n' "$*" >&2; exit 1; }

command -v curl >/dev/null 2>&1 || die "找不到 curl，請先安裝 curl。"

vault="${1:-}"

if [ -z "$vault" ]; then
  # Obsidian keeps the list of known vaults in obsidian.json.
  config=""
  for c in \
    "$HOME/Library/Application Support/obsidian/obsidian.json" \
    "${XDG_CONFIG_HOME:-$HOME/.config}/obsidian/obsidian.json" \
    "$HOME/.var/app/md.obsidian.Obsidian/config/obsidian/obsidian.json" \
    "$HOME/snap/obsidian/current/.config/obsidian/obsidian.json"; do
    if [ -f "$c" ]; then config="$c"; break; fi
  done
  [ -n "$config" ] || die "找不到 Obsidian 的 vault 清單。請把 vault 路徑接在指令後面：bash -s -- \"/path/to/vault\""

  vaults=()
  while IFS= read -r line; do
    [ -d "$line/.obsidian" ] && vaults+=("$line")
  done < <(grep -o '"path":"[^"]*"' "$config" | sed 's/^"path":"//; s/"$//')
  [ "${#vaults[@]}" -gt 0 ] || die "Obsidian 的清單裡沒有可用的 vault。請把 vault 路徑接在指令後面：bash -s -- \"/path/to/vault\""

  if [ "${#vaults[@]}" -eq 1 ]; then
    vault="${vaults[0]}"
  else
    say "要裝到哪一個 vault？"
    i=1
    for v in "${vaults[@]}"; do say "  $i) $v"; i=$((i + 1)); done
    printf '輸入編號：'
    # stdin is the script itself when piped from curl, so read the answer from the terminal
    read -r choice </dev/tty || die "沒辦法讀取輸入。請把 vault 路徑接在指令後面：bash -s -- \"/path/to/vault\""
    case "$choice" in ''|*[!0-9]*) die "「${choice}」不是有效的編號。" ;; esac
    [ "$choice" -ge 1 ] && [ "$choice" -le "${#vaults[@]}" ] || die "「${choice}」不是有效的編號。"
    vault="${vaults[$((choice - 1))]}"
  fi
fi

[ -d "$vault/.obsidian" ] || die "「${vault}」不是 Obsidian vault（裡面沒有 .obsidian 資料夾）。"

dest="$vault/.obsidian/plugins/$ID"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

say "下載 Research Notes Tree…"
for f in main.js manifest.json styles.css; do
  curl -fsSL "$BASE/$f" -o "$tmp/$f" || die "下載 ${f} 失敗，請檢查網路後再試一次。"
done

# Only touch the vault once every file has arrived. data.json (your settings) is left alone.
mkdir -p "$dest"
for f in main.js manifest.json styles.css; do mv -f "$tmp/$f" "$dest/$f"; done

# Mark the plugin as enabled so it is on after Obsidian restarts.
list="$vault/.obsidian/community-plugins.json"
if [ ! -f "$list" ] || ! grep -q '"' "$list"; then
  printf '[\n  "%s"\n]\n' "$ID" > "$list"
elif ! grep -q "\"$ID\"" "$list"; then
  # append before the closing bracket of the JSON array
  content="$(cat "$list")"
  printf '%s,\n  "%s"\n]\n' "$(printf '%s' "$content" | sed -e ':a' -e '$!{N;ba' -e '}' -e 's/[[:space:]]*\][[:space:]]*$//')" "$ID" > "$list"
fi

version="$(sed -n 's/.*"version"[^"]*"\([^"]*\)".*/\1/p' "$dest/manifest.json" | head -n 1)"
say ""
say "已安裝 Research Notes Tree ${version} 到：${vault}"
say "請重新啟動 Obsidian。如果外掛沒有出現，到設定 → 第三方外掛程式開啟社群外掛，並啟用 Research Notes Tree。"
