#!/usr/bin/env bash
# Installs tools that run on your own computer, at the versions checked for this repo.
# Usage: scripts/install-tools.sh agent-reach|strix|freellmapi|ruflo [...]
set -euo pipefail
cd "$(dirname "$0")/.."

need() { command -v "$1" >/dev/null || { echo "Missing: $1. $2" >&2; exit 1; }; }
need_uv() { need uv "Install it from https://docs.astral.sh/uv/ and run this again."; }
need_node() { need npm "Install Node.js 22.19 or later and run this again."; }
need_claude() { need claude "Install Claude Code and run this again."; }

agent_reach() {
  need_uv
  # The package called agent-reach on PyPI is a different project, so install from GitHub.
  uv tool install --force https://github.com/Panniantong/Agent-Reach/releases/download/v1.6.3/agent-reach.zip
  "$(uv tool dir --bin)/agent-reach" setup
  echo "Agent Reach is ready. For Reddit, X or LinkedIn, ask Claude to add that site, then log in yourself."
}

strix() {
  need_uv
  uv tool install --force --python 3.12 strix-agent==1.8.1
  command -v docker >/dev/null || echo "Strix also needs Docker: https://docs.docker.com/get-docker/"
  echo "Strix is installed. Before a scan, set STRIX_LLM and LLM_API_KEY. Set STRIX_TELEMETRY=0 to stop usage data."
}

freellmapi() {
  need_node; need_claude
  claude mcp remove --scope user freellmapi >/dev/null 2>&1 || true
  claude mcp add --scope user freellmapi -- npx -y freellmapi@0.10.0 mcp
  echo "Restart Claude Code and say: Set up FreeLLMAPI for me."
}

ruflo() {
  need_node; need_claude
  # Without this global copy, Ruflo downloads and runs its newest version at every start.
  npm install -g @claude-flow/cli@3.88.1
  claude plugin marketplace add ruvnet/ruflo@v3.88.1 --scope local
  for p in ruflo-core ruflo-swarm ruflo-intelligence; do claude plugin install "$p@ruflo" --scope local; done
  echo "Ruflo is on for this folder, on this computer only. Turn it off with:"
  echo "  for p in ruflo-swarm ruflo-intelligence ruflo-core; do claude plugin disable \$p@ruflo --scope local; done"
  echo "Set RUFLO_FUNNEL=0 to stop it contacting its maker's server."
}

[ $# -gt 0 ] || { sed -n '2,3s/^# //p' "$0"; exit 1; }
for t in "$@"; do
  case "$t" in
    agent-reach) agent_reach ;;
    strix|freellmapi|ruflo) "$t" ;;
    *) echo "Unknown tool: $t" >&2; exit 1 ;;
  esac
done
