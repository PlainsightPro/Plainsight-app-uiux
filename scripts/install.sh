#!/usr/bin/env bash
# Installs or updates the plainsight-app-ui skill.
#
# Usage (from the root of an app repo):
#   curl -fsSL https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/scripts/install.sh | bash
#
# Options (environment variables):
#   SCOPE=project   install into ./.claude/skills (default, travels with the repo)
#   SCOPE=user      install into ~/.claude/skills (all projects on this machine)
#   REF=main        branch or tag to install from

set -euo pipefail

REPO="PlainsightPro/Plainsight-app-uiux"
REF="${REF:-main}"
SCOPE="${SCOPE:-project}"
SKILL="plainsight-app-ui"
BASE="https://raw.githubusercontent.com/${REPO}/${REF}/skills/${SKILL}"

FILES=(
  "SKILL.md"
  "references/DESIGN.md"
  "references/patterns.md"
  "references/review-checklist.md"
  "references/setup.md"
  "assets/plainsight-theme.css"
  "assets/CLAUDE.md.snippet"
)

if [ "$SCOPE" = "user" ]; then
  TARGET="${HOME}/.claude/skills/${SKILL}"
else
  TARGET="$(pwd)/.claude/skills/${SKILL}"
fi

echo "Installing ${SKILL} (${REF}) into ${TARGET}"
for f in "${FILES[@]}"; do
  mkdir -p "${TARGET}/$(dirname "$f")"
  curl -fsSL "${BASE}/${f}" -o "${TARGET}/${f}"
  echo "  ${f}"
done

echo "Done. Add the lines in ${TARGET}/assets/CLAUDE.md.snippet to this repo's CLAUDE.md."
