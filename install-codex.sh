#!/usr/bin/env bash
set -euo pipefail

REPO_SLUG="Moosphan/readme-generator"
SKILL_PATH="readme-generator"
SKILL_NAME="readme-generator"
DEST_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"
DEST_DIR="${DEST_ROOT}/${SKILL_NAME}"
INSTALLER="${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py"

if [ -f "${INSTALLER}" ]; then
  if [ -d "${DEST_DIR}" ]; then
    rm -rf "${DEST_DIR}"
  fi
  python3 "${INSTALLER}" --repo "${REPO_SLUG}" --path "${SKILL_PATH}" --name "${SKILL_NAME}"
  echo "Restart Codex to pick up the skill."
  exit 0
fi

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

git clone --depth 1 "https://github.com/${REPO_SLUG}.git" "${tmp_dir}/repo" >/dev/null 2>&1
mkdir -p "${DEST_ROOT}"
rm -rf "${DEST_DIR}"
cp -R "${tmp_dir}/repo/${SKILL_PATH}" "${DEST_DIR}"

echo "Installed ${SKILL_NAME} to ${DEST_DIR}"
echo "Restart Codex to pick up the skill."
