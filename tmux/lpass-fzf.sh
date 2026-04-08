#!/usr/bin/env bash

CYAN=$'\033[96m'
GREEN=$'\033[32m'
RED=$'\033[31m'
DIM=$'\033[2m'
RESET=$'\033[0m'

copy_to_clipboard() {
    if command -v xclip &>/dev/null; then
        printf '%s' "$1" | xclip -selection clipboard
    elif command -v pbcopy &>/dev/null; then
        printf '%s' "$1" | pbcopy
    elif command -v xsel &>/dev/null; then
        printf '%s' "$1" | xsel --clipboard --input
    else
        tmux set-buffer "$1"
        printf '\n  %s(copied to tmux buffer — no system clipboard found)%s\n' "$DIM" "$RESET"
    fi
}

# Check login status; prompt for login if needed
if ! lpass status -q 2>/dev/null; then
    printf '\n  %sNot logged in to LastPass.%s\n\n  Email: ' "$RED" "$RESET"
    read -r EMAIL
    printf '\n'
    lpass login "$EMAIL" || exit 1
fi

# Parse lpass ls --long output (format: "DATE TIME GROUP/NAME [id: ID] [username: USER]")
# Produces tab-separated: "ID\tNAME          username" for fzf display
ENTRIES=$(lpass ls --long --sync=no 2>/dev/null | awk '
{
    # Strip leading date-time (e.g. "2024-11-18 16:38 ")
    sub(/^[0-9-]+ [0-9:]+ /, "")

    # Extract ID
    id = $0; sub(/.*\[id: /, "", id); sub(/\].*/, "", id)

    # Extract username
    username = ""
    if (match($0, /\[username: [^\]]*\]/))
        username = substr($0, RSTART + 11, RLENGTH - 12)

    # Extract name: text before [id:], strip group prefix (e.g. "(none)/")
    name = $0
    sub(/ \[id:.*/, "", name)
    sub(/^[^\/]*\//, "", name)
    gsub(/^[ \t]+|[ \t]+$/, "", name)
    gsub(/^[ \t]+|[ \t]+$/, "", username)

    if (name == "" || name ~ /\/$/) next

    printf "%s\t%-45s  \033[2m%s\033[0m\n", id, name, username
}')

SELECTED=$(printf '%s\n' "$ENTRIES" \
    | fzf \
        --prompt="${CYAN}  LastPass ❯ ${RESET}" \
        --ansi \
        --no-sort \
        --reverse \
        --height=100% \
        --border=none \
        --pointer='▶' \
        --info=hidden \
        --delimiter='\t' \
        --with-nth=2)

[ -z "$SELECTED" ] && exit 0

ID=$(printf '%s' "$SELECTED" | cut -f1)

[ -z "$ID" ] && exit 1

PASSWORD=$(lpass show --password "$ID" 2>/dev/null)

if [ -z "$PASSWORD" ]; then
    printf '\n  %sNo password found for that entry.%s\n\n' "$RED" "$RESET"
    sleep 2
    exit 1
fi

copy_to_clipboard "$PASSWORD"
printf '\n  %s✓ Password copied to clipboard%s\n\n' "$GREEN" "$RESET"
sleep 1
