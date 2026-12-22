#!/usr/bin/env bash
# Lightweight cross-repo status check for the pfGuides metarepo workspace.
# Usage: bash scripts/status.sh [--fetch]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
FETCH=false

if [[ "${1:-}" == "--fetch" ]]; then
  FETCH=true
fi

REPOS=(
  "pfGuides|.|public"
  "TERRA|../TERRA|public"
  "dynamic-drought-module|../dynamic-drought-module|public"
  "policy-sentinel|../policy-sentinel|public"
  "ResIST|../ResIST|public"
  "TieredSovereignDataFramework|../TieredSovereignDataFramework|public"
  "atni-task-force|../atni-task-force|public"
  "climate-action-taskforce|../climate-action-taskforce|public"
  "climate-curriculum|../climate-curriculum|public"
  "ocr-engine-next|../ocr-engine-next|private"
  "DocumentTools|../../DocumentTools|public"
)

printf "%-30s %-8s %s\n" "REPOSITORY" "SCOPE" "STATUS"
printf "%-30s %-8s %s\n" "----------" "-----" "------"

for entry in "${REPOS[@]}"; do
  IFS="|" read -r name rel_path scope <<< "${entry}"
  repo_path="${ROOT_DIR}/${rel_path}"

  if [[ ! -d "${repo_path}" ]]; then
    printf "%-30s %-8s %s\n" "${name}" "${scope}" "[not cloned]"
    continue
  fi

  if [[ ! -d "${repo_path}/.git" && ! -f "${repo_path}/.git" ]]; then
    printf "%-30s %-8s %s\n" "${name}" "${scope}" "[not a git repo]"
    continue
  fi

  if [[ "${FETCH}" == true ]]; then
    git -C "${repo_path}" fetch --quiet 2>/dev/null || true
  fi

  branch_line="$(git -C "${repo_path}" status -sb | head -n 1)"
  dirty_count="$(git -C "${repo_path}" status --porcelain | wc -l | tr -d ' ')"

  if [[ "${dirty_count}" -eq 0 ]]; then
    printf "%-30s %-8s %s (clean)\n" "${name}" "${scope}" "${branch_line}"
  else
    printf "%-30s %-8s %s (%s modified/untracked)\n" "${name}" "${scope}" "${branch_line}" "${dirty_count}"
  fi
done
