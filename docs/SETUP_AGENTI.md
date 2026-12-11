# Guida di Configurazione per Agenti AI & Ambienti di Sviluppo

Guida operativa per configurare, installare e referenziare **CIPO-METHOD (`cipo-method`)** e **CIPO-AUDIT (`cipo-audit`)** sia in modalità autonoma sia in tandem integrato con **`cipo-dev`**.

---

## 1. Architettura Consigliata: Single Source of Truth

Per azzerare la duplicazione delle regole tra editor diversi, mantieni i file canonici in una directory centrale di regole (`_system/rules/`) e posiziona nella root del workspace i file di instradamento minimalisti copiabili da [`templates/`](../templates/):

```text
[Single Source of Truth: Workspace Root]
   ├── AGENTS.md                   <-- Governance centrale & Ruolo di Orchestrator
   └── _system/rules/
          ├── cipo-dev.md          <-- Principi ingegneristici e scala C.I.P.O.
          └── cipo-method.md       <-- Metodo CIPO.DEV (PRD, Memoria a 3 piani, /cipo-audit)
          ▲
          │ (puntamento diretto dai file di instradamento in templates/)
   ───────┴─────────────────────────────────────────
   ├── CLAUDE.md                   --> Istruzioni per Claude Code
   ├── .cursorrules                --> Istruzioni per Cursor
   ├── .windsurfrules              --> Istruzioni per Windsurf
   ├── .aider.conf.yml             --> File in sola lettura per Aider
   └── EIGENT.md                   --> Guida per lo Space Eigent
```

> **Kit pronto all'uso in [`templates/`](../templates/):**
> - **Modelli di Governance:** [`PRD.md`](../templates/PRD.md), [`STATUS.md`](../templates/STATUS.md), [`MEMORY.md`](../templates/MEMORY.md) e [`skills.json`](../templates/skills.json) (schema `inherits` per `.agents/skills.json`).
> - **Adapter per Agenti AI:** [`CLAUDE.md`](../templates/CLAUDE.md), [`.cursorrules`](../templates/.cursorrules), [`.windsurfrules`](../templates/.windsurfrules), [`.aider.conf.yml`](../templates/.aider.conf.yml) e [`EIGENT.md`](../templates/EIGENT.md).

---

## 2. Configurazione per Ambiente (Modalità Singola: `cipo-method` + `cipo-audit`)

### A. Google Antigravity, Claude Code & Open Agents (Installazione Globale)
Gli script ufficiali registrano entrambe le skill (`cipo-method` e `cipo-audit`) in `~/.gemini/config/skills/` e sincronizzano automaticamente `~/.claude/skills/` e `~/.agents/skills/` se presenti:

- **Linux / macOS (Bash):**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.sh | bash
  ```
- **Windows (PowerShell):**
  ```powershell
  irm https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.ps1 | iex
  ```
- **Da Git Clone:**
  ```powershell
  git clone https://github.com/Ste-CipoDev/CIPO-Method.git "$HOME/.gemini/config/skills/cipo-method"
  cd "$HOME/.gemini/config/skills/cipo-method"
  .\install.ps1   # Linux/macOS: ./install.sh
  ```

### B. Claude Code (`CLAUDE.md`)
Copia [`templates/CLAUDE.md`](../templates/CLAUDE.md) nella root del repository oppure usa questa struttura minima:

```markdown
# Claude Code Guidelines

Prima di iniziare qualsiasi task o scrivere codice:
1. Leggi e applica rigorosamente le direttive di governance in `_system/rules/cipo-method.md`.
2. PRD Obbligatorio Preventivo: nessuna riga di codice senza un PRD confermato o un task chiaro in STATUS.md.
3. Rispetta la gerarchia di memoria su 3 piani: `_system/memory/` (generale), `PROGETTI/<nome>/MEMORY.md` (il perché), `PROGETTI/<nome>/STATUS.md` (il cosa).
4. Aggiorna sempre STATUS.md e MEMORY.md prima di chiudere il turno.
5. Scrivi tutti i messaggi di commit rigorosamente in lingua italiana con Conventional Commits.
6. Su comando `/cipo-audit` o richiesta di audit pre/post-lancio: leggi ed esegui `cipo-audit` (`~/.claude/skills/cipo-audit/SKILL.md` o `skills/cipo-audit/SKILL.md`) in sola lettura.
```

### C. Cursor (`.cursorrules` oppure `.cursor/rules/cipo-method.mdc`)
Copia [`templates/.cursorrules`](../templates/.cursorrules) nella root del progetto:

```markdown
You are guided by CIPO-METHOD (Project Orchestrator & Method Guardian).
Before generating or editing code:
1. Consult and adhere strictly to `_system/rules/cipo-method.md`.
2. PRD First: never write code without an approved PRD or explicit task in STATUS.md.
3. Maintain 3-tier memory: update STATUS.md and MEMORY.md on every change.
4. Apply 4-phase systematic debugging: isolate root cause before fixing.
5. All git commits must strictly be in Italian with Conventional Commits format.
6. On `/cipo-audit` or pre/post-launch audit requests, execute `cipo-audit` (`~/.agents/skills/cipo-audit/SKILL.md` or `skills/cipo-audit/SKILL.md`) in read-only mode.
```

### D. Windsurf (`.windsurfrules`)
Copia [`templates/.windsurfrules`](../templates/.windsurfrules) nella root del progetto:

```markdown
All Cascade and AI agents must strictly follow the governance standards in `_system/rules/cipo-method.md`:
- Mandatory PRD before implementation.
- 3-tier persistent filesystem memory.
- Automatic status tracking in STATUS.md.
- Commit messages strictly in Italian.
- On `/cipo-audit` or pre/post-launch audit requests, execute `cipo-audit` (`~/.agents/skills/cipo-audit/SKILL.md` or `skills/cipo-audit/SKILL.md`) in read-only mode.
```

### E. Aider (`.aider.conf.yml`)
Copia [`templates/.aider.conf.yml`](../templates/.aider.conf.yml) nella root del progetto per caricare **solo** le regole statiche in sola lettura (non inserire mai `STATUS.md` o `cipo-audit` in `read:` per non invalidare il *prefix caching* o sprecare token a ogni prompt):

```yaml
# Aider configuration
read:
  - _system/rules/cipo-method.md

commit-prompt: "All commit messages must be strictly in Italian following Conventional Commits format."
```

### F. Eigent (Desktop Multi-Agent Space & Skills)
- Collega il repository come **Space** (`Homepage > Spaces`) e copia [`templates/EIGENT.md`](../templates/EIGENT.md) nella root.
- In alternativa, importa le skill [`skills/cipo-method/SKILL.md`](../skills/cipo-method/SKILL.md) e [`skills/cipo-audit/SKILL.md`](../skills/cipo-audit/SKILL.md) nella sezione **Homepage > Agents > Skills**.

### G. LLM Web / Custom Instructions (ChatGPT, Claude Projects)
Incolla il testo di [`skills/cipo-method/SKILL.md`](../skills/cipo-method/SKILL.md) nelle **Project Instructions** o nel **System Prompt** dell'assistente; per eseguire un audit pre/post-lancio one-shot su un'app, incolla invece [`skills/cipo-audit/SKILL.md`](../skills/cipo-audit/SKILL.md).

---

## 3. Configurazione Integrata Tandem (`cipo-dev` + `cipo-method` + `cipo-audit`)

Per installare tutto in un colpo solo (incluso [`cipo-dev`](https://github.com/Ste-CipoDev/CIPO-Dev)):
- **Windows:** `irm https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.ps1 | iex` oppure con clonazione locale `.\install.ps1 -Tandem`
- **Linux/macOS:** `curl -fsSL https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.sh | bash -s -- --tandem`

Nei progetti che adottano tutto il Trio CIPO.DEV, usa i file già predisposti in [`templates/`](../templates/) oppure questa configurazione unificata:

#### File di Instradamento Unificato (`CLAUDE.md` / `.cursorrules` / `.windsurfrules`)
```markdown
Before taking any action, reading files or writing code, you MUST read and strictly adhere to:
1. AGENTS.md (Central governance, 3-tier memory, orchestrator protocols)
2. _system/rules/cipo-dev.md (Engineering standards, pragmatism ladder, ACID, zero over-engineering)
3. _system/rules/cipo-method.md (PRD requirement, task tracking, 4-phase debugging, chat isolation, `/cipo-audit` gate)
```

#### Configurazione Aider Unificata (`.aider.conf.yml`)
```yaml
read:
  - AGENTS.md
  - _system/rules/cipo-dev.md
  - _system/rules/cipo-method.md

commit-prompt: "All commit messages must be strictly in Italian following Conventional Commits format."
```
