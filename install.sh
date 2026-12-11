#!/usr/bin/env bash
# Script di installazione automatica di CIPO-METHOD e CIPO-AUDIT per Linux/macOS
set -euo pipefail

TANDEM=0
for arg in "$@"; do
    if [ "$arg" == "--tandem" ] || [ "$arg" == "-t" ]; then
        TANDEM=1
    fi
done

echo -e "\033[0;36mInstallazione di CIPO-METHOD e CIPO-AUDIT in corso...\033[0m"

BASE_URL="https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main"

for SKILL in cipo-method cipo-audit; do
    DEST_GEMINI="$HOME/.gemini/config/skills/$SKILL"
    mkdir -p "$DEST_GEMINI"

    # 1. Installazione principale per Google Antigravity / Gemini CLI
    if [ -f "./skills/$SKILL/SKILL.md" ]; then
        cp -f "./skills/$SKILL/SKILL.md" "$DEST_GEMINI/SKILL.md"
    else
        curl -fsSL "$BASE_URL/skills/$SKILL/SKILL.md" -o "$DEST_GEMINI/SKILL.md"
    fi

    # 2. Rilevamento automatico di ambienti Claude Code / Open Agents se presenti
    if [ -d "$HOME/.claude/skills" ]; then
        mkdir -p "$HOME/.claude/skills/$SKILL"
        cp -f "$DEST_GEMINI/SKILL.md" "$HOME/.claude/skills/$SKILL/SKILL.md"
        echo -e "\033[0;32mSkill $SKILL sincronizzata anche in ~/.claude/skills/$SKILL/\033[0m"
    fi

    if [ -d "$HOME/.agents/skills" ]; then
        mkdir -p "$HOME/.agents/skills/$SKILL"
        cp -f "$DEST_GEMINI/SKILL.md" "$HOME/.agents/skills/$SKILL/SKILL.md"
        echo -e "\033[0;32mSkill $SKILL sincronizzata anche in ~/.agents/skills/$SKILL/\033[0m"
    fi
done

echo -e "\033[0;32mCIPO-METHOD e CIPO-AUDIT installati con successo! Richiamabili con /cipo-method e /cipo-audit.\033[0m"

if [ "$TANDEM" -eq 1 ]; then
    echo -e "\033[0;36mInstallazione combinata Tandem: installazione di C.I.P.O. (cipo-dev) in corso...\033[0m"
    curl -fsSL https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Dev/main/install.sh | bash
fi
