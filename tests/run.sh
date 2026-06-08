#!/usr/bin/env bash
# glossdoc CLI smoke tests — scaffold, substitute, serve. No LLM, no network.

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLI="$ROOT/bin/glossdoc"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

pass=0; fail=0
check() { if eval "$2"; then printf "  ok   %s\n" "$1"; pass=$((pass+1));
          else printf "  FAIL %s\n" "$1"; fail=$((fail+1)); fi; }

echo "glossdoc tests"
echo

# glosses lists the catalog
out="$("$CLI" glosses)"
check "glosses lists conviction" 'printf "%s" "$out" | grep -q conviction'
check "glosses lists findings"   'printf "%s" "$out" | grep -q findings'
check "glosses lists plain"      'printf "%s" "$out" | grep -q plain'

# new --gloss findings scaffolds a composite with the indigo accent substituted
"$CLI" new "$TMP/rev" --gloss findings >/dev/null 2>&1
check "new creates index.html"        '[ -f "$TMP/rev/index.html" ]'
check "new creates sections/"         '[ -d "$TMP/rev/sections" ]'
check "new creates serve.sh (exec)"   '[ -x "$TMP/rev/serve.sh" ]'
check "accent substituted (no {{ }})" '! grep -q "{{ACCENT}}" "$TMP/rev/index.html"'
check "findings accent applied"       'grep -q "#3b4aa0" "$TMP/rev/index.html"'
check "kind label applied"            'grep -q "Review" "$TMP/rev/index.html"'

# new --gloss conviction uses the rose accent
"$CLI" new "$TMP/conv" --gloss conviction >/dev/null 2>&1
check "conviction accent applied"     'grep -q "#b0306a" "$TMP/conv/index.html"'

# new --gloss plain skips the host
"$CLI" new "$TMP/plain" --gloss plain >/dev/null 2>&1
check "plain has no host"             '[ ! -f "$TMP/plain/index.html" ]'
check "plain has sections/"           '[ -d "$TMP/plain/sections" ]'

# refuses to clobber
check "new refuses existing dir"      '! "$CLI" new "$TMP/rev" --gloss findings >/dev/null 2>&1'

echo
if [ "$fail" -eq 0 ]; then echo "tests: all $pass passed"; exit 0
else echo "tests: $fail failed, $pass passed"; exit 1; fi
