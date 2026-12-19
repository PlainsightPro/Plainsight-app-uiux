#!/usr/bin/env bash
# Rebuilds dist/plainsight-app-ui.skill from skills/plainsight-app-ui
set -euo pipefail
cd "$(dirname "$0")/../skills"
rm -f ../dist/plainsight-app-ui.skill
zip -qr ../dist/plainsight-app-ui.skill plainsight-app-ui
echo "dist/plainsight-app-ui.skill rebuilt"
