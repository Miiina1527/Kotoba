#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
while read -r hash file url; do
  target="web/ocr/$file"
  mkdir -p "$(dirname "$target")"
  if [[ -f "$target" ]] && echo "$hash  $target" | sha256sum --check --status; then
    continue
  fi
  tmp="$target.tmp"
  trap 'rm -f "$tmp"' EXIT
  curl --fail --location --retry 3 --silent --show-error "$url" -o "$tmp"
  echo "$hash  $tmp" | sha256sum --check
  mv "$tmp" "$target"
  trap - EXIT
done < tool/web_ocr_assets.txt
