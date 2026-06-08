#!/usr/bin/env bash
# Sanity check the glossdoc install: plugin registered + enabled, CLI on PATH,
# skill present, gloss catalog readable.

set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INSTALLED_JSON="$HOME/.claude/plugins/installed_plugins.json"
SETTINGS_JSON="$HOME/.claude/settings.json"

ok=0; fail=0
line() { printf "  %-26s %s\n" "$1" "$2"; }
pass() { line "$1" "ok${2:+ ($2)}"; ok=$((ok+1)); }
bad()  { line "$1" "FAIL${2:+ ($2)}"; fail=$((fail+1)); }

echo "glossdoc doctor"
echo

if command -v glossdoc >/dev/null 2>&1; then pass "glossdoc on PATH" "$(command -v glossdoc)"
else bad "glossdoc on PATH" "run: make install, then add the bin dir to PATH"; fi

if command -v jq >/dev/null 2>&1 && [ -f "$INSTALLED_JSON" ]; then
  p="$(jq -r '.plugins["glossdoc@glossdoc"][0].installPath // empty' "$INSTALLED_JSON" 2>/dev/null)"
  if [ "$p" = "$ROOT" ]; then pass "glossdoc@glossdoc plugin" "→ $p"
  elif [ -n "$p" ]; then bad "glossdoc@glossdoc plugin" "registered at $p, repo is $ROOT"
  else bad "glossdoc@glossdoc plugin" "not registered — run: make install"; fi
  if [ -f "$SETTINGS_JSON" ]; then
    [ "$(jq -r '.enabledPlugins["glossdoc@glossdoc"] // false' "$SETTINGS_JSON" 2>/dev/null)" = "true" ] \
      && pass "plugin enabled" || bad "plugin enabled" "claude plugin enable glossdoc@glossdoc"
  fi
else
  line "glossdoc@glossdoc plugin" "skipped (jq not installed)"
fi

[ -f "$ROOT/skills/glossdoc/SKILL.md" ] && pass "glossdoc skill" || bad "glossdoc skill"
[ -f "$ROOT/skills/glossdoc/templates/host.html" ] && pass "host template" || bad "host template"
g_count=$(ls "$ROOT/glosses"/*.md 2>/dev/null | grep -vc README || echo 0)
[ "$g_count" -ge 3 ] && pass "gloss catalog" "$g_count glosses" || bad "gloss catalog" "$g_count, expected ≥3"

command -v python3 >/dev/null 2>&1 && pass "python3 (serve)" || bad "python3 (serve)" "needed by serve.sh"
command -v git >/dev/null 2>&1 && pass "git available" || bad "git available"

echo
if [ "$fail" -eq 0 ]; then echo "ready: yes"; exit 0
else echo "ready: no — $fail failure(s)"; exit 1; fi
