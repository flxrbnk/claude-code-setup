#!/usr/bin/env bash
# Installiert die Plugins für das Projekt, in dem das Skript gestartet wird.
set -e

marketplaces=(
  anthropics/claude-plugins-official
  anthropics/skills
  DietrichGebert/ponytail
  affaan-m/ECC
  multica-ai/andrej-karpathy-skills
  nextlevelbuilder/ui-ux-pro-max-skill
  Graphify-Labs/graphify
  JuliusBrussee/caveman
  addyosmani/agent-skills
  Egonex-AI/Understand-Anything
  pbakaus/impeccable
)

plugins=(
  superpowers@claude-plugins-official
  mattpocock-skills@claude-plugins-official
  document-skills@anthropic-agent-skills
  ponytail@ponytail
  andrej-karpathy-skills@karpathy-skills
  ui-ux-pro-max@ui-ux-pro-max-skill
  graphify@graphify
  caveman@caveman
  agent-skills@addy-agent-skills
  understand-anything@understand-anything
  impeccable@impeccable
)

for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" --scope project
done

for p in "${plugins[@]}"; do
  claude plugin install "$p" --scope project
done

# ECC ohne seine Hooks, die sonst bei fast jedem Schritt mitlaufen
claude plugin install ecc@ecc --scope project --config hooks_enabled=false
