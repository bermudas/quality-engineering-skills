#!/usr/bin/env bash
# Refresh the vendored playwright-best-practices skill from
# currents-dev/playwright-best-practices-skill.
#
# Usage: SHA=<commit-sha> ./scripts/vendor-from-upstream.sh
# If SHA is unset, latest main is used and printed at the end so you can pin it
# in scripts/marketplace-sources.json.
#
# Unlike a curl-per-file copy, this pulls the repo tarball at the pinned SHA and
# mirrors every top-level entry except the repo's own README (the skill has 57+
# reference docs across 8 dirs, and upstream adds more over time — a tarball
# copy picks those up automatically).
set -euo pipefail

REPO="currents-dev/playwright-best-practices-skill"
SHA="${SHA:-main}"
DEST="$(cd "$(dirname "$0")/.." && pwd)/skills/playwright-best-practices"

TMP="$(mktemp -d)"
trap 'rm -rf "${TMP}"' EXIT

curl -fsSL "https://codeload.github.com/${REPO}/tar.gz/${SHA}" | tar -xz -C "${TMP}"
SRC="$(echo "${TMP}"/*/)"   # codeload extracts to <repo>-<sha>/

rm -rf "${DEST}"
mkdir -p "${DEST}"

# Copy SKILL.md, LICENSE.md, and all reference subdirectories. Skip the repo
# README (npx-install instructions, not part of the skill payload). The `*`
# glob already excludes dotfiles like .agnix.toml and the absent .git.
(
  cd "${SRC}"
  for entry in *; do
    [ "${entry}" = "README.md" ] && continue
    cp -R "${entry}" "${DEST}/"
  done
)

echo "Vendored ${REPO}@${SHA} -> ${DEST}"
echo "  $(find "${DEST}" -type f | wc -l | tr -d ' ') files"

if [[ "${SHA}" == "main" ]]; then
  RESOLVED="$(curl -fsSL "https://api.github.com/repos/${REPO}/commits/main" | grep -m1 '"sha":' | sed -E 's/.*"sha": "([^"]+)".*/\1/')"
  echo
  echo "Vendored from latest main. Pin this SHA in scripts/marketplace-sources.json:"
  echo "  ${RESOLVED}"
fi
