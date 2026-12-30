#!/usr/bin/env bash
# Installiert die Plugins für das Projekt, in dem das Skript gestartet wird.
set -e

claude plugin marketplace add anthropics/claude-plugins-official --scope project
claude plugin marketplace add DietrichGebert/ponytail --scope project

claude plugin install mattpocock-skills@claude-plugins-official --scope project
claude plugin install ponytail@ponytail --scope project
