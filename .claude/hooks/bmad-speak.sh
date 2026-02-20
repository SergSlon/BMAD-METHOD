#!/usr/bin/env bash
# bmad-speak.sh - Text-to-speech hook for BMAD party-mode agent voices
#
# Usage: bmad-speak.sh "<agent_name>" "<message>"
#
# This hook is Claude CLI-specific. In other IDEs (Antigravity, Cursor, etc.)
# it gracefully no-ops so agents work without TTS hardware/software.

AGENT_NAME="${1:-Agent}"
MESSAGE="${2:-}"

if [ -z "$MESSAGE" ]; then
  exit 0
fi

# macOS: use built-in 'say' command
if command -v say &>/dev/null; then
  say "${AGENT_NAME} says: ${MESSAGE}" &>/dev/null
  exit 0
fi

# Linux: try espeak-ng, then espeak
if command -v espeak-ng &>/dev/null; then
  espeak-ng "${AGENT_NAME} says: ${MESSAGE}" &>/dev/null
  exit 0
fi

if command -v espeak &>/dev/null; then
  espeak "${AGENT_NAME} says: ${MESSAGE}" &>/dev/null
  exit 0
fi

# No TTS available — silently succeed so agents don't error in other IDEs
exit 0
