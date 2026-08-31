#!/bin/bash
# Double-click to continue work on the portfolio website.
# Opens Claude Code in this folder so it picks up CLAUDE.md automatically.
# Contains no secrets, tokens, or credentials.

cd "$(dirname "$0")" || exit 1

printf '\n  Sanjay M S — portfolio website\n'
printf '  %s\n\n' "$(pwd)"
printf '  Live:    https://sanjaysomasundaram.com/\n'
printf '  Preview: cd site && python3 -m http.server 8747\n\n'
printf '  The design is locked. Copy, SEO, links, accessibility and deploy\n'
printf '  fixes are fine; a redesign needs to be asked for explicitly.\n\n'

if command -v claude >/dev/null 2>&1; then
  printf '  Starting Claude Code...\n\n'
  exec claude
fi

printf '  Claude Code is not on your PATH.\n'
printf '  Install it, then run "claude" from this folder.\n\n'
exec "$SHELL" -l
