#!/usr/bin/env bash
# Script di disinstallazione completa di CIPO-METHOD e CIPO-AUDIT per Linux/macOS
set -euo pipefail

echo -e "\033[0;33mRimozione di CIPO-METHOD e CIPO-AUDIT in corso...\033[0m"

REMOVED=0

for ROOT in "$HOME/.gemini/config/skills" "$HOME/.claude/skills" "$HOME/.agents/skills"; do
    for SKILL in cipo-method cipo-audit; do
        if [ -d "$ROOT/$SKILL" ]; then
            rm -rf "${ROOT:?}/${SKILL:?}"
            echo -e "\033[0;36mRimossa skill: $ROOT/$SKILL\033[0m"
            REMOVED=1
        fi
    done
done

if [ "$REMOVED" -eq 1 ]; then
    echo -e "\033[0;32mCIPO-METHOD e CIPO-AUDIT rimossi con successo dal sistema.\033[0m"
else
    echo -e "\033[0;90mNessuna installazione trovata nel percorso dell'utente.\033[0m"
fi
