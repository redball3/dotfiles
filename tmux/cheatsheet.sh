#!/usr/bin/env bash

W=$(tput cols)
CONTENT_W=58

BOLD=$'\033[1m'
DIM=$'\033[2m'
CYAN=$'\033[96m'
YELLOW=$'\033[33m'
RESET=$'\033[0m'

INDENT=$(( (W - CONTENT_W) / 2 ))
[ "$INDENT" -lt 0 ] && INDENT=0
PAD=$(printf "%${INDENT}s" "")

row() {
    printf "%s${DIM}%-24s${RESET}%s\n" "$PAD" "$1" "$2"
}

header() {
    printf "\n%s${BOLD}${YELLOW}%s${RESET}\n\n" "$PAD" "$1"
}

div() {
    printf "%s${DIM}%s${RESET}\n" "$PAD" "──────────────────────────────────────────────────────"
}

# Title ASCII art (38 chars wide)
TITLE_INDENT=$(( (W - 38) / 2 ))
[ "$TITLE_INDENT" -lt 0 ] && TITLE_INDENT=0
T=$(printf "%${TITLE_INDENT}s" "")

printf "\n"
printf "%s${CYAN}████████╗███╗   ███╗██╗   ██╗██╗  ██╗${RESET}\n" "$T"
printf "%s${CYAN}╚══██╔══╝████╗ ████║██║   ██║╚██╗██╔╝${RESET}\n" "$T"
printf "%s${CYAN}   ██║   ██╔████╔██║██║   ██║ ╚███╔╝ ${RESET}\n" "$T"
printf "%s${CYAN}   ██║   ██║╚██╔╝██║██║   ██║ ██╔██╗ ${RESET}\n" "$T"
printf "%s${CYAN}   ██║   ██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗${RESET}\n" "$T"
printf "%s${CYAN}   ╚═╝   ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝${RESET}\n" "$T"

SUBTITLE="prefix: ctrl + space"
SUB_INDENT=$(( (W - ${#SUBTITLE}) / 2 ))
[ "$SUB_INDENT" -lt 0 ] && SUB_INDENT=0
printf "\n%${SUB_INDENT}s${DIM}%s${RESET}\n\n" "" "$SUBTITLE"

div

header "SESSIONS"
row "prefix + \$"         "Rename session"
row "prefix + s"          "List & switch sessions"
row "prefix + d"          "Detach"
row "prefix + ( / )"      "Previous / next session"

printf "\n"; div

header "WINDOWS"
row "prefix + c"          "New window"
row "prefix + ,"          "Rename window"
row "prefix + w"          "List & switch windows"
row "prefix + &"          "Kill window"
row "prefix + n / p"      "Next / previous window"
row "prefix + 1–9"        "Jump to window by number"

printf "\n"; div

header "PANES"
row "prefix + \\"         "Split right"
row "prefix + -"          "Split down"
row "prefix + x"          "Kill pane"
row "prefix + m"          "Maximise / restore"
row "ctrl + h/j/k/l"      "Navigate panes"
row "prefix + h/j/k/l"    "Resize pane"

printf "\n"; div

header "COPY & PASTE"
row "prefix + ["          "Enter copy mode"
row "v"                   "Begin selection"
row "y"                   "Copy selection"
row "prefix + P"          "Paste buffer"

printf "\n"; div

header "MISC"
row "prefix + r"          "Reload config"
row "prefix + H"          "This cheatsheet"
row "prefix + L"          "LastPass picker"
row "prefix + :"          "Command prompt"
printf "\n"
