#!/usr/bin/env bash
# Research Notes Tree installer for macOS and Linux.
#   curl -fsSL https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.sh | bash
# Installs into the vault given as the first argument, or asks which of your Obsidian vaults to use.
# Run it again to update.
set -euo pipefail

REPO="bangyou0912/obsidian-research-notes-tree"
ID="thesis-tree"
BASE="https://github.com/$REPO/releases/latest/download"

# Messages are in Chinese when the shell locale is Chinese, in English otherwise.
ZH=0
case "${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}" in zh*) ZH=1 ;; esac
t() { if [ "$ZH" = 1 ]; then printf '%s' "$1"; else printf '%s' "$2"; fi; }

say() { printf '%s\n' "$*"; }
die() { printf '%s%s\n' "$(t '安裝失敗：' 'Install failed: ')" "$*" >&2; exit 1; }

command -v curl >/dev/null 2>&1 || die "$(t "找不到 curl，請先安裝 curl。" "curl was not found. Install curl first.")"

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
  [ -n "$config" ] || die "$(t "找不到 Obsidian 的 vault 清單。請把 vault 路徑接在指令後面：" "Could not find Obsidian's list of vaults. Add the vault path to the command: ")bash -s -- \"/path/to/vault\""

  vaults=()
  while IFS= read -r line; do
    [ -d "$line/.obsidian" ] && vaults+=("$line")
  done < <(grep -o '"path":"[^"]*"' "$config" | sed 's/^"path":"//; s/"$//')
  [ "${#vaults[@]}" -gt 0 ] || die "$(t "Obsidian 的清單裡沒有可用的 vault。請把 vault 路徑接在指令後面：" "Obsidian's list has no usable vault. Add the vault path to the command: ")bash -s -- \"/path/to/vault\""

  if [ "${#vaults[@]}" -eq 1 ]; then
    vault="${vaults[0]}"
  else
    say "$(t "要裝到哪一個 vault？" "Which vault should it be installed into?")"
    i=1
    for v in "${vaults[@]}"; do say "  $i) $v"; i=$((i + 1)); done
    printf '%s' "$(t '輸入編號：' 'Enter a number: ')"
    # stdin is the script itself when piped from curl, so read the answer from the terminal
    read -r choice </dev/tty || die "$(t "沒辦法讀取輸入。請把 vault 路徑接在指令後面：" "Could not read your answer. Add the vault path to the command: ")bash -s -- \"/path/to/vault\""
    bad="$(t "「${choice}」不是有效的編號。" "\"${choice}\" is not a valid number.")"
    case "$choice" in ''|*[!0-9]*) die "$bad" ;; esac
    [ "$choice" -ge 1 ] && [ "$choice" -le "${#vaults[@]}" ] || die "$bad"
    vault="${vaults[$((choice - 1))]}"
  fi
fi

[ -d "$vault/.obsidian" ] || die "$(t "「${vault}」不是 Obsidian vault（裡面沒有 .obsidian 資料夾）。" "\"${vault}\" is not an Obsidian vault (it has no .obsidian folder).")"

dest="$vault/.obsidian/plugins/$ID"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

say "$(t "下載 Research Notes Tree…" "Downloading Research Notes Tree…")"
for f in main.js manifest.json styles.css; do
  curl -fsSL "$BASE/$f" -o "$tmp/$f" || die "$(t "下載 ${f} 失敗，請檢查網路後再試一次。" "Could not download ${f}. Check your connection and try again.")"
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
say "$(t "已安裝 Research Notes Tree ${version} 到：${vault}" "Installed Research Notes Tree ${version} into: ${vault}")"
say "$(t "請重新啟動 Obsidian。如果外掛沒有出現，到設定 → 第三方外掛程式開啟社群外掛，並啟用 Research Notes Tree。" "Restart Obsidian. If the plugin does not appear, go to Settings → Community plugins, turn on community plugins, and enable Research Notes Tree.")"
