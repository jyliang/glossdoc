#!/bin/sh
# Serve this composite over HTTP.
#
# A glossdoc composite loads its fragments (sections/*.md, diagrams/*.mermaid)
# at runtime via fetch(). Browsers block fetch() of local files over file://,
# so double-clicking index.html shows empty sections. Serve over HTTP instead —
# that's all this script does.
#
#   ./serve.sh [port]

set -e
cd "$(dirname "$0")"
PORT="${1:-8734}"

printf '\nglossdoc — serving on http://localhost:%s\n' "$PORT"
printf '  Open: http://localhost:%s/index.html\n\n' "$PORT"
printf 'Ctrl-C to stop.\n\n'

exec python3 -m http.server "$PORT"
