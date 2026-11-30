#!/usr/bin/env bash
# Link the rules file and each skill into ~/.claude.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
claude_dir="${HOME}/.claude"
mkdir -p "${claude_dir}/skills"

# Move a real CLAUDE.md file to a backup before the link.
if [[ -e "${claude_dir}/CLAUDE.md" && ! -L "${claude_dir}/CLAUDE.md" ]]; then
  backup="${claude_dir}/CLAUDE.md.bak.$(date +%Y%m%d%H%M%S)"
  mv "${claude_dir}/CLAUDE.md" "${backup}"
  echo "moved old CLAUDE.md to ${backup}"
fi
ln -sfn "${repo_dir}/claude.md" "${claude_dir}/CLAUDE.md"
echo "linked CLAUDE.md"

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
