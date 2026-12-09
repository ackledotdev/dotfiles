#!/usr/bin/env bash
#
# Commit and push changes with an automated commit message.
#
# Author: Akhil Pillai @ackledotdev
# Created: November 07, 2026
# License: MIT

if [[ "$1" == "nosign" ]]; then
	NOSIGN=1
fi

git add *

changed_files=$(git diff --staged --name-only --ignore-submodules)

if [[ -z $changed_files ]]; then
	echo "No changes to commit."
	exit 0
fi

m1="cli: $(date +%Y-%m-%d) - $(wc -l <<< $changed_files) file(s) changed"
m2="updates to: ${changed_files//$'\n'/', '}"

GIT_COMMIT_CMD=(git commit -m "$m1" -m "$m2")
if [[ -z $NOSIGN ]]; then
	echo "Signing commit"
else
	echo "Not signing commit"
	GIT_COMMIT_CMD+=("--no-gpg-sign")
fi

"${GIT_COMMIT_CMD[@]}"

echo "$m2"

git push -q

echo 	"Pushed to branch $(git branch --show-current)" \
	"of remote $(git remote get-url origin)"
