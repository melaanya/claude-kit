#!/usr/bin/env bash
# Link the rules file and each skill into ~/.claude.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
claude_dir="${HOME}/.claude"
mkdir -p "${claude_dir}/skills"

# Do not replace a real CLAUDE.md file.
if [[ -e "${claude_dir}/CLAUDE.md" && ! -L "${claude_dir}/CLAUDE.md" ]]; then
  echo "skip: ${claude_dir}/CLAUDE.md is a real file, merge it by hand"
else
  ln -sfn "${repo_dir}/claude.md" "${claude_dir}/CLAUDE.md"
  echo "linked CLAUDE.md"
fi

for skill_dir in "${repo_dir}"/skills/*/; do
  skill_name="$(basename "${skill_dir}")"
  target="${claude_dir}/skills/${skill_name}"
  # Do not replace a real skill folder.
  if [[ -e "${target}" && ! -L "${target}" ]]; then
    echo "skip: ${target} is a real folder"
    continue
  fi
  ln -sfn "${skill_dir%/}" "${target}"
  echo "linked skill ${skill_name}"
done
