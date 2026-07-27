#!/usr/bin/env bash
#
# Cross-agent installer for the skills in this repository.
#
#   ./install.sh --list
#   ./install.sh nice-diagram                      # ~/.agents/skills + ~/.claude/skills
#   ./install.sh nice-diagram --all                # every known agent directory
#   ./install.sh nice-diagram --agent cursor       # one specific agent (repeatable)
#   ./install.sh nice-diagram --project            # ./.agents/skills + ./.claude/skills
#   ./install.sh nice-diagram --dry-run
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# agent -> global dir : project dir
agent_dirs() {
  case "$1" in
    agents)   echo "$HOME/.agents/skills:.agents/skills" ;;
    claude)   echo "$HOME/.claude/skills:.claude/skills" ;;
    codex)    echo "$HOME/.agents/skills:.agents/skills" ;;
    cursor)   echo "$HOME/.cursor/skills:.cursor/skills" ;;
    gemini)   echo "$HOME/.gemini/skills:.gemini/skills" ;;
    copilot)  echo "$HOME/.copilot/skills:.github/skills" ;;
    opencode) echo "$HOME/.config/opencode/skills:.opencode/skills" ;;
    *)        return 1 ;;
  esac
}

ALL_AGENTS=(agents claude codex cursor gemini copilot opencode)
DEFAULT_AGENTS=(agents claude)

die() { printf 'error: %s\n' "$1" >&2; exit 1; }

list_skills() {
  local d
  printf 'Available skills:\n\n'
  for d in "$REPO_DIR"/*/; do
    [ -f "$d/SKILL.md" ] || continue
    printf '  %-20s %s\n' "$(basename "$d")" \
      "$(sed -n 's/^description: *//p' "$d/SKILL.md" | head -c 90)"
  done
  printf '\n'
}

usage() {
  awk 'NR<3 {next} /^#/ {sub(/^# ?/, ""); print; next} {exit}' "${BASH_SOURCE[0]}"
  printf '\nAgents: %s\n' "${ALL_AGENTS[*]}"
}

SKILLS=()
AGENTS=()
SCOPE=global
DRY_RUN=0

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)    usage; exit 0 ;;
    -l|--list)    list_skills; exit 0 ;;
    --all)        AGENTS=("${ALL_AGENTS[@]}") ;;
    --project)    SCOPE=project ;;
    --global)     SCOPE=global ;;
    --dry-run)    DRY_RUN=1 ;;
    --agent)      [ $# -ge 2 ] || die "--agent needs a value"; AGENTS+=("$2"); shift ;;
    --agent=*)    AGENTS+=("${1#*=}") ;;
    -*)           die "unknown option: $1" ;;
    *)            SKILLS+=("$1") ;;
  esac
  shift
done

[ ${#SKILLS[@]} -gt 0 ] || { usage; printf '\n'; list_skills; exit 1; }
[ ${#AGENTS[@]} -gt 0 ] || AGENTS=("${DEFAULT_AGENTS[@]}")

# Validate up front so we never half-install.
for skill in "${SKILLS[@]}"; do
  [ -f "$REPO_DIR/$skill/SKILL.md" ] || die "no such skill: $skill (try --list)"
done
for agent in "${AGENTS[@]}"; do
  agent_dirs "$agent" >/dev/null 2>&1 || die "unknown agent: $agent (known: ${ALL_AGENTS[*]})"
done

# De-duplicate targets — several agents share ~/.agents/skills.
targets=()
for agent in "${AGENTS[@]}"; do
  pair="$(agent_dirs "$agent")"
  if [ "$SCOPE" = project ]; then dir="${pair#*:}"; else dir="${pair%%:*}"; fi
  case " ${targets[*]-} " in *" $dir "*) continue ;; esac
  targets+=("$dir")
done

for skill in "${SKILLS[@]}"; do
  for dir in "${targets[@]}"; do
    dest="$dir/$skill"
    if [ "$DRY_RUN" = 1 ]; then
      printf 'would install %-16s -> %s\n' "$skill" "$dest"
      continue
    fi
    mkdir -p "$dir"
    rm -rf "$dest"
    cp -R "$REPO_DIR/$skill" "$dest"
    printf 'installed %-16s -> %s\n' "$skill" "$dest"
  done
done

if [ "$DRY_RUN" = 0 ]; then
  printf '\nRestart your agent session, then ask it to list its available skills.\n'
fi
