#!/usr/bin/env bash
#
# Install my user layer into a claude.ai cloud session. Runs from the root of the published
# claude-cloud clone (built by bin/cloud-publish in dotfiles). The environment's setup script
# (from bin/cloud-bootstrap) clones it, runs this, then deletes the clone, so everything here is
# copied, never linked.
#
#   install.sh default|ha
#
#   default  CLAUDE.md, agents/*.md and skills/* of the clone into ~/.claude
#   ha       default, plus Python 3.14 and pre-commit
#
# Idempotent; any failure exits non-zero, because the cache only keeps a run that exits 0.
#
# Refuses on macOS: on the Mac, ~/.claude holds symlinks into dotfiles that this would replace
# with copies.
#
# Overrides, for tests: CLOUD_BIN (where tool entry points go so the session's PATH has them,
# /usr/local/bin); CLOUD_OS (the OS name the macOS refusal checks, uname -s).
set -euo pipefail

REPO=$(cd "$(dirname "$0")" && pwd)
BIN=${CLOUD_BIN:-/usr/local/bin}
log() { echo "cloud-install: $*"; }
die() { echo "cloud-install: $*" >&2; exit 1; }

case ${1:-} in
  default|ha) ENV=$1 ;;
  -h|--help) sed -n '3,19p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  *) die "usage: install.sh default|ha" ;;
esac
[[ ${CLOUD_OS:-$(uname -s)} != Darwin ]] \
  || die "refusing to run on macOS: it's for a claude.ai cloud environment, so paste the setup script there"

user_layer() {
  local s
  [[ -f $REPO/CLAUDE.md ]] || die "no CLAUDE.md in $REPO"
  [[ -d $REPO/agents ]] || die "no agents/ in $REPO"
  [[ -d $REPO/skills ]] || die "no skills/ in $REPO"
  mkdir -p "$HOME/.claude/agents" "$HOME/.claude/skills"
  cp "$REPO/CLAUDE.md" "$HOME/.claude/CLAUDE.md.new"
  mv "$HOME/.claude/CLAUDE.md.new" "$HOME/.claude/CLAUDE.md"
  cp "$REPO"/agents/*.md "$HOME/.claude/agents/"
  for s in "$REPO"/skills/*/; do
    s=${s%/}
    [[ -f $s/SKILL.md ]] || die "no SKILL.md in $s"
    rm -rf "$HOME/.claude/skills/${s##*/}"
    cp -R "$s" "$HOME/.claude/skills/"
  done
  log "wrote ~/.claude/CLAUDE.md, $(ls "$REPO"/agents/*.md | wc -l | tr -d ' ') agent(s) and $(ls "$REPO/skills" | wc -l | tr -d ' ') skill(s)"
}

ha_tools() {
  command -v uv >/dev/null || die "uv isn't installed"
  uv python install 3.14
  UV_TOOL_BIN_DIR=$BIN uv tool install --force pre-commit
  log "installed Python 3.14 and pre-commit"
}

user_layer
[[ $ENV != ha ]] || ha_tools
log "done ($ENV)"
