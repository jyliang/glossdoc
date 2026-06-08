#!/usr/bin/env bash
# Install glossdoc (dev mode):
#   1. Register this repo as the `glossdoc@glossdoc` Claude Code plugin, so the
#      glossdoc skill is discoverable.
#   2. Put the `glossdoc` CLI on PATH, so you can scaffold and serve composites.
#
# Claude Code only loads plugins whose @<marketplace> suffix matches a registered
# marketplace. We hook into the `glossdoc` marketplace (github.com/jyliang/glossdoc):
# symlink its install location to this repo, register `glossdoc@glossdoc`. Same end
# state as `claude plugin install glossdoc@glossdoc`, but edits flow through live.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="$HOME/.claude"
PLUGINS_DIR="$CLAUDE_DIR/plugins"
INSTALLED_JSON="$PLUGINS_DIR/installed_plugins.json"
KNOWN_JSON="$PLUGINS_DIR/known_marketplaces.json"
MARKETPLACE_DIR="$PLUGINS_DIR/marketplaces/glossdoc"
SETTINGS_JSON="$CLAUDE_DIR/settings.json"
NOW="$(date -u +%Y-%m-%dT%H:%M:%S.000Z)"

mkdir -p "$PLUGINS_DIR/marketplaces"

# ---- 1. plugin registration (needs jq) ----
if command -v jq >/dev/null 2>&1; then
  if [ -L "$MARKETPLACE_DIR" ]; then
    [ "$(readlink "$MARKETPLACE_DIR")" = "$ROOT" ] || { rm -f "$MARKETPLACE_DIR"; ln -s "$ROOT" "$MARKETPLACE_DIR"; }
  elif [ -d "$MARKETPLACE_DIR" ]; then
    mv "$MARKETPLACE_DIR" "$MARKETPLACE_DIR.bak.$(date +%s)"; ln -s "$ROOT" "$MARKETPLACE_DIR"
  else
    ln -s "$ROOT" "$MARKETPLACE_DIR"
  fi

  [ -f "$KNOWN_JSON" ] || echo '{}' > "$KNOWN_JSON"
  tmp="$(mktemp)"; jq --arg loc "$MARKETPLACE_DIR" --arg ts "$NOW" \
    '.glossdoc = {source:{source:"github",repo:"jyliang/glossdoc"},installLocation:$loc,lastUpdated:$ts}' \
    "$KNOWN_JSON" > "$tmp" && mv "$tmp" "$KNOWN_JSON"

  [ -f "$INSTALLED_JSON" ] || echo '{"version":2,"plugins":{}}' > "$INSTALLED_JSON"
  tmp="$(mktemp)"; jq --arg path "$ROOT" --arg ts "$NOW" \
    '.plugins["glossdoc@glossdoc"] = [{scope:"user",installPath:$path,version:"dev",
        installedAt:((.plugins["glossdoc@glossdoc"][0].installedAt) // $ts),lastUpdated:$ts}]' \
    "$INSTALLED_JSON" > "$tmp" && mv "$tmp" "$INSTALLED_JSON"

  if [ -f "$SETTINGS_JSON" ]; then
    tmp="$(mktemp)"; jq '.enabledPlugins["glossdoc@glossdoc"]=true' \
      "$SETTINGS_JSON" > "$tmp" && mv "$tmp" "$SETTINGS_JSON"
  fi
  echo "✓ plugin registered: glossdoc@glossdoc → $ROOT  (the glossdoc skill is now discoverable)"
else
  echo "⚠  jq not found — skipped plugin registration. Install jq, then re-run, or"
  echo "   run: claude plugin marketplace add jyliang/glossdoc && claude plugin install glossdoc@glossdoc"
fi

# ---- 2. CLI on PATH ----
pick_bindir() {
  local d
  for d in "$HOME/.local/bin" /opt/homebrew/bin /usr/local/bin "$HOME/bin"; do
    case ":$PATH:" in *":$d:"*) if [ -d "$d" ] && [ -w "$d" ]; then printf '%s\n' "$d"; return; fi ;; esac
  done
  printf '%s\n' "$HOME/.local/bin"
}
BINDIR="$(pick_bindir)"
mkdir -p "$BINDIR"
ln -sf "$ROOT/bin/glossdoc" "$BINDIR/glossdoc"
echo "✓ glossdoc CLI linked: $BINDIR/glossdoc → $ROOT/bin/glossdoc"

case ":$PATH:" in
  *":$BINDIR:"*) ;;
  *) echo
     echo "  ⚠  $BINDIR is not on your PATH. Add it, e.g.:"
     echo "       echo 'export PATH=\"$BINDIR:\$PATH\"' >> ~/.zshrc && source ~/.zshrc" ;;
esac

echo
echo "Next: 'glossdoc glosses' to see the catalog, or in Claude Code ask the glossdoc skill to gloss a doc."
