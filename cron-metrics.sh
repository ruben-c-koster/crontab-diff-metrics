#!/usr/bin/env bash
set -eu
config=${1:-config.toml}
old=$(sed -n 's/^previous *= *"\(.*\)"/\1/p' "$config")
new=$(crontab -l 2>/dev/null || true)
changed=0
[[ "$old" == "$new" ]] || changed=1
printf 'crontab_changed %s\ncrontab_lines %s\n' "$changed" "$(printf '%s\n' "$new" | sed '/^$/d' | wc -l)"