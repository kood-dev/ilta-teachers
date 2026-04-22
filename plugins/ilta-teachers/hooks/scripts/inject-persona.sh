#!/usr/bin/env bash
# inject-persona.sh
# Reads the currently selected teacher slug from ~/.claude/ilta-teachers/current
# and outputs the corresponding skill's body (frontmatter stripped) as additional
# context for this UserPromptSubmit event.
#
# Usage: inject-persona.sh <plugin-root>
# Silently exits with no output when no teacher is selected.

set -euo pipefail

PLUGIN_ROOT="${1:-${CLAUDE_PLUGIN_ROOT:-}}"
STATE_FILE="${HOME}/.claude/ilta-teachers/current"

# No state file, empty state, or missing plugin root → inject nothing.
if [ -z "${PLUGIN_ROOT}" ] || [ ! -s "${STATE_FILE}" ]; then
  exit 0
fi

SLUG="$(tr -d '[:space:]' < "${STATE_FILE}")"
if [ -z "${SLUG}" ]; then
  exit 0
fi

SKILL_FILE="${PLUGIN_ROOT}/skills/${SLUG}/SKILL.md"
if [ ! -f "${SKILL_FILE}" ]; then
  # Invalid slug — silently skip rather than breaking the user's prompt.
  exit 0
fi

cat <<HEADER
==== 활성 강사 페르소나: ${SLUG} ====
아래 페르소나 지침을 엄격히 따라 응답하세요. 이 지침은 현재 세션 내내 유지됩니다.
절대 금지 행동과 반드시 하는 행동 섹션을 특히 주의 깊게 지키세요.
------------------------------------------------------------
HEADER

# Strip YAML frontmatter (content between first and second `---` lines) and print body.
awk '
  BEGIN { fm = 0 }
  /^---[[:space:]]*$/ { fm++; next }
  fm >= 2 { print }
' "${SKILL_FILE}"

echo ""
echo "==== 페르소나 지침 끝 ===="
