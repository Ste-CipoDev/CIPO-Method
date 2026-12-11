#!/usr/bin/env bash
# Script di aggiornamento automatico per CIPO-METHOD e CIPO-AUDIT per Linux/macOS
set -euo pipefail

echo -e "\033[0;36mVerifica e aggiornamento di CIPO-METHOD e CIPO-AUDIT in corso...\033[0m"

BASE_URL="https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main"

for SKILL in cipo-method cipo-audit; do
    DEST_GEMINI="$HOME/.gemini/config/skills/$SKILL"
    mkdir -p "$DEST_GEMINI"

    if [ -f "./skills/$SKILL/SKILL.md" ]; then
        echo -e "\033[0;33mAggiornamento $SKILL dai file locali del repository...\033[0m"
        cp -f "./skills/$SKILL/SKILL.md" "$DEST_GEMINI/SKILL.md"
    else
        echo -e "\033[0;33mDownload $SKILL da GitHub (Ste-CipoDev/CIPO-Method)...\033[0m"
        curl -fsSL "$BASE_URL/skills/$SKILL/SKILL.md" -o "$DEST_GEMINI/SKILL.md"
    fi

    # Sincronizzazione su altri ambienti rilevati
    if [ -d "$HOME/.claude/skills" ]; then
        mkdir -p "$HOME/.claude/skills/$SKILL"
        cp -f "$DEST_GEMINI/SKILL.md" "$HOME/.claude/skills/$SKILL/SKILL.md"
    fi

    if [ -d "$HOME/.agents/skills" ]; then
        mkdir -p "$HOME/.agents/skills/$SKILL"
        cp -f "$DEST_GEMINI/SKILL.md" "$HOME/.agents/skills/$SKILL/SKILL.md"
    fi
done

echo -e "\033[0;32mCIPO-METHOD e CIPO-AUDIT aggiornati con successo all'ultima versione!\033[0m"
