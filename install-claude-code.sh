#!/usr/bin/env bash
set -euo pipefail

REPO_SLUG="Moosphan/readme-generator"
SKILL_PATH="readme-generator"
SKILL_NAME="readme-generator"
DEST_ROOT="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
DEST_DIR="${DEST_ROOT}/${SKILL_NAME}"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

git clone --depth 1 "https://github.com/${REPO_SLUG}.git" "${tmp_dir}/repo" >/dev/null 2>&1
mkdir -p "${DEST_ROOT}"
rm -rf "${DEST_DIR}"
cp -R "${tmp_dir}/repo/${SKILL_PATH}" "${DEST_DIR}"

echo "Installed ${SKILL_NAME} to ${DEST_DIR}"
echo "Restart Claude Code to pick up the skill."
