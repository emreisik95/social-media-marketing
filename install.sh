#!/bin/bash
# Social Media Marketing Skill + Agent Teams Installer
# Installs the skill AND the 14 agent teammates

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
SKILL_DIR="${CLAUDE_DIR}/skills/social-media-marketing"
AGENTS_DIR="${CLAUDE_DIR}/agents"

echo "🎨 Installing Social Media Marketing Skill..."

# Install skill
mkdir -p "${SKILL_DIR}"
cp "${SCRIPT_DIR}/skills/social-media-marketing/SKILL.md" "${SKILL_DIR}/SKILL.md"
echo "   Skill installed to ${SKILL_DIR}"

# Install agent teammates
mkdir -p "${AGENTS_DIR}"
AGENT_COUNT=0
for agent_file in "${SCRIPT_DIR}/agents/"*.md; do
  if [ -f "$agent_file" ]; then
    cp "$agent_file" "${AGENTS_DIR}/$(basename "$agent_file")"
    AGENT_COUNT=$((AGENT_COUNT + 1))
  fi
done
echo "   ${AGENT_COUNT} agent teammates installed to ${AGENTS_DIR}"

# Enable agent teams in settings if not already
SETTINGS_FILE="${CLAUDE_DIR}/settings.json"
if [ -f "${SETTINGS_FILE}" ]; then
  if ! grep -q "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS" "${SETTINGS_FILE}"; then
    echo ""
    echo "   To enable agent teams, add this to ${SETTINGS_FILE}:"
    echo '   "env": { "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1" }'
  fi
else
  echo ""
  echo "   To enable agent teams, run:"
  echo "   export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1"
fi

echo ""
echo "Done! Installed:"
echo "  - 1 skill (social-media-marketing)"
echo "  - ${AGENT_COUNT} agent teammates"
echo ""
echo "Usage:"
echo '  > Generate social media marketing images for my app'
echo ""
echo "With agent teams:"
echo '  > Create a full social media campaign using the agent team'
