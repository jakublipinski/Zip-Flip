#!/bin/zsh
# Increases CURRENT_PROJECT_VERSION in project.yml by one and prints the new
# version and build, e.g. "1.0.0 (7)". Both targets read the one project-level
# setting, so the container and the watch app always carry the same number.
# run.sh and release.sh call it before every build, so each build that reaches
# a watch or App Store Connect has a number of its own, shown in About.
#
#   scripts/bump-build.sh
set -euo pipefail
cd "$(dirname "$0")/.."

current=$(sed -nE 's/^[[:space:]]*CURRENT_PROJECT_VERSION: "?([0-9]+)"?.*/\1/p' project.yml)
count=$(print -r -- "$current" | grep -c . || true)
if [[ "$count" != 1 ]]; then
  echo "expected exactly one CURRENT_PROJECT_VERSION in project.yml, found $count" >&2
  exit 1
fi
next=$((current + 1))
sed -i '' -E "s/^([[:space:]]*CURRENT_PROJECT_VERSION: )\"?[0-9]+\"?/\1\"$next\"/" project.yml
version=$(sed -nE 's/^[[:space:]]*MARKETING_VERSION: "?([^"]+)"?.*/\1/p' project.yml)
echo "$version ($next)"
