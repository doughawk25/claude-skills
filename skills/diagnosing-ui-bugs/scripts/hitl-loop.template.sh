#!/usr/bin/env bash
# Human-in-the-loop reproduction loop.
# Copy this file, edit the steps below, and run it.
# The agent runs the script; the user follows prompts in their terminal
# while looking at the browser.
#
# Usage:
#   bash hitl-loop.template.sh
#
# Two helpers:
#   step "<instruction>"          → show instruction, wait for Enter
#   capture VAR "<question>"      → show question, read response into VAR
#
# At the end, captured values are printed as KEY=VALUE for the agent to parse.
#
# `capture` prints its value back to the terminal, where the agent reads it,
# so capture observations (what rendered, what the DevTools panel showed),
# and leave signing in or reproducing gestures (drag, resize, hover) as a `step`.

set -euo pipefail

step() {
  printf '\n>>> %s\n' "$1"
  read -r -p "    [Enter when done] " _
}

capture() {
  local var="$1" question="$2" answer
  printf '\n>>> %s\n' "$question"
  read -r -p "    > " answer
  printf -v "$var" '%s' "$answer"
}

# --- edit below ---------------------------------------------------------

step "Open the app at http://localhost:3000, open DevTools, and resize the window to 375px wide."

capture LAYOUT_BROKE "Does the nav overlap the hero content at this width? (y/n)"

capture COMPUTED_STYLE "In the Elements panel, select .nav-bar and paste its computed 'position' and 'z-index' values:"

# --- edit above ---------------------------------------------------------

printf '\n--- Captured ---\n'
printf 'LAYOUT_BROKE=%s\n' "$LAYOUT_BROKE"
printf 'COMPUTED_STYLE=%s\n' "$COMPUTED_STYLE"
