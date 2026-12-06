#!/usr/bin/env bash
# Copy the Agency Crew from the agency-crew repo into this repo's .claude/ folder,
# so the crew loads in any session opened on agency-work with nothing to install.
# Usage: scripts/sync-crew.sh [path-to-agency-crew-checkout]
set -euo pipefail
SRC="${1:-}"
cleanup=""
if [ -z "$SRC" ]; then
  SRC="$(mktemp -d)"; cleanup="$SRC"
  git clone --depth 1 -q https://github.com/zorrobem/agency-crew "$SRC"
fi
cd "$(dirname "$0")/.."
cp "$SRC"/agents/*.md .claude/agents/
rm -rf .claude/skills/architect && cp -r "$SRC"/skills/architect .claude/skills/architect
cp "$SRC"/templates/brief.md .claude/agency-templates/brief.md
cp "$SRC"/commands/agency.md .claude/commands/agency.md
sed 's#${CLAUDE_PLUGIN_ROOT}/templates/brief.md#.claude/agency-templates/brief.md#; s#this plugin.s `templates/brief.md`#`.claude/agency-templates/brief.md`#' \
  "$SRC"/commands/agency-brief.md > .claude/commands/agency-brief.md
sed -i "s#copy the plugin's \`templates/brief.md\` there#copy \`.claude/agency-templates/brief.md\` there#" .claude/skills/architect/SKILL.md
[ -n "$cleanup" ] && rm -rf "$cleanup"
echo "Synced $(ls .claude/agents | wc -l) agents, architect skill, 2 commands."
