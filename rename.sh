#!/bin/sh
# Rename the app everywhere in this policy: ./rename.sh "New Name"
# The current name is read from <meta name="app-name"> in index.html.
set -e
cd "$(dirname "$0")"
NEW="$1"
[ -n "$NEW" ] || { echo 'Usage: ./rename.sh "New Name"'; exit 1; }
OLD=$(sed -n 's/.*<meta name="app-name" content="\([^"]*\)".*/\1/p' index.html)
[ -n "$OLD" ] || { echo "Could not read the current name from index.html"; exit 1; }
for f in index.html README.md; do
  OLD="$OLD" NEW="$NEW" perl -pi -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$f"
done
echo "Renamed \"$OLD\" to \"$NEW\". Update the effective date if the wording changed, then commit."
