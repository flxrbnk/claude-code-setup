#!/usr/bin/env bash
# Installiert die Plugins für das Projekt, in dem das Skript gestartet wird.
set -e

marketplaces=(
  anthropics/claude-plugins-official
  anthropics/skills
  DietrichGebert/ponytail
  nextlevelbuilder/ui-ux-pro-max-skill
  Graphify-Labs/graphify
  pbakaus/impeccable
)

plugins=(
  mattpocock-skills@claude-plugins-official
  document-skills@anthropic-agent-skills
  ponytail@ponytail
  ui-ux-pro-max@ui-ux-pro-max-skill
  graphify@graphify
  impeccable@impeccable
)

for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" --scope project
done

for p in "${plugins[@]}"; do
  claude plugin install "$p" --scope project
done
