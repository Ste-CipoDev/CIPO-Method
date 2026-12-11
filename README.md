# CIPO-METHOD
### Standard Operativo per lo Sviluppo Software con Agenti AI Autonomi

[![Multi-Agent Ready](https://img.shields.io/badge/AI%20Agents-Antigravity%20|%20Claude%20|%20Cursor%20|%20Windsurf%20|%20Aider%20|%20Eigent-4285F4?style=flat-square)](https://github.com/Ste-CipoDev/CIPO-Method)
[![Role](https://img.shields.io/badge/Role-Project%20Orchestrator-7952B3?style=flat-square)](README.md)
[![Scope](https://img.shields.io/badge/Scope-Governance%20%26%20Context-008C45?style=flat-square)](README.md)
[![Licenza MIT](https://img.shields.io/badge/Licenza-MIT-blue.svg?style=flat-square)](LICENSE)

> **"I token e la finestra di contesto della chat sono volatili ed effimeri. Il filesystem locale è eterno e deterministico."**

`cipo-method` è il framework universale per **qualsiasi agente AI di coding** (Google Antigravity, Claude Code, Cursor, Windsurf, Aider, Eigent) che codifica e automatizza il **Metodo CIPO.DEV**: governance rigorosa, memoria persistente su filesystem, controllo dei costi di contesto e audit pre/post-lancio.

---

> ### 🤖 Istruzioni Rapide per l'Agente AI (Self-Setup)
> Se l'utente ti ha chiesto di installare o configurare questo repository nel workspace:
> 1. Consulta la guida tecnica dettagliata in [`docs/SETUP_AGENTI.md`](docs/SETUP_AGENTI.md) e copia gli adapter pronti da [`templates/`](templates/).
> 2. Per **Antigravity / Claude Code / Open Agents**, esegui `install.ps1` (Windows) o `install.sh` (Linux/macOS) per registrare sia `cipo-method` sia `cipo-audit`.
> 3. Conferma all'utente di aver recepito PRD preventivo, memoria su 3 piani, aggiornamento automatico di `STATUS.md` e gate `/cipo-audit`.

---

## 🛡️ Il Trio Operativo CIPO.DEV

Nell'ecosistema CIPO.DEV, lo sviluppo agentico applica il principio di singola responsabilità (SRP) alle istruzioni AI:

| Ruolo Agente | Modulo / Skill | Compito Operativo |
|---|---|---|
| **Senior Software Engineer** | [`cipo-dev`](https://github.com/Ste-CipoDev/CIPO-Dev) | **Come si scrive il codice (C.I.P.O.):** Scala del Pragmatismo Operativo, YAGNI radicale, divieto di astrazioni premature, transazioni atomiche ACID, tipi esatti (`decimal`) e commit rigorosamente in italiano. |
| **Project Orchestrator** | **`cipo-method`** *(Questo modulo)* | **Come si governa il progetto:** PRD preventivo obbligatorio, memoria su 3 piani su filesystem, tracciamento *Write-Only* in `STATUS.md` e *Append-Only* in `MEMORY.md`, isolamento delle chat e dieta delle skill (`.agents/skills.json`). |
| **Launch & Compliance Auditor** | **[`cipo-audit`](skills/cipo-audit/SKILL.md)** *(Inclusa in questo repo)* | **Come si valida prima/dopo il lancio (`/cipo-audit`):** audit *on-demand* a **0 token a riposo** in 4 fasi in sola lettura su **12 macro-aree / 61 controlli** (`CRITICA` → `ALTA` → `MEDIA`) tra Cybersecurity e Normativa Italiana/UE (GDPR, AI Act, Codice del Consumo, NIS2, fisco SdI), con verdetto `NO-GO` / `GO CON RISERVE` / `GO`. |

---

## 🏛️ I Pilastri del Metodo

1. **PRD Preventivo Obbligatorio:** nessuna riga di codice senza specifica validata (Problema, Success Criteria, Scope In/Out, Vincoli — inclusi vincoli cyber/normativi per app esposte al pubblico —, Piano Operativo, Open Questions).
2. **Gerarchia della Memoria su 3 Piani:**
   - `_system/memory/` → **Memoria Generale** (fatti stabili cross-progetto).
   - `PROGETTI/<progetto>/MEMORY.md` → **Il Perché** (log *append-only* in coda al file delle decisioni architetturali e bug risolti alla radice).
   - `PROGETTI/<progetto>/STATUS.md` → **Il Cosa** (fotografia corrente compatta sotto le 300 righe).
3. **Tracciamento Automatico, Prompt Caching & Gate DoD:**
   - *Write-Only in Session (`STATUS.md`):* letto una sola volta all'avvio della sessione (Livello 5), poi aggiornato su disco senza rileggerlo per preservare il *prefix caching*.
   - *Definition of Done (DoD):* nessun task passa a `fatto` senza verifica deterministica eseguita (build/test/linter) e registrata nelle note.
   - *Gate `/cipo-audit`:* prima del rilascio in produzione (o su comando `/cipo-audit`), verifica in sola lettura e senza modifiche fino a conferma esplicita.
4. **Isolamento delle Chat & Ordine Deterministico di Boot:** una chat dedicata per progetto e per PRD, caricando il contesto rigorosamente dal più statico al più volatile (`AGENTS.md` + `_system/rules/*` → `_system/memory/*` → `MEMORY.md` → `PRD.md` → `STATUS.md`).
5. **Dieta delle Skill (`.agents/skills.json`):** eredita solo le skill pertinenti allo stack oltre ai pilastri universali (`cipo-dev`, `cipo-method`, `cipo-audit`, `systematic-debugging`, `git-workflow-and-versioning`), evitando spreco di contesto.
6. **Control Room & WIP Limit = 2:** massimo due progetti attivi contemporaneamente; gli altri congelati con criterio di risveglio esplicito e verifica freschezza a 4 giorni.
7. **Debugging Sistematico a 4 Fasi:** Cattura e Riproduzione → Diagnosi alla Radice → Ipotesi Verificabile → Fix Chirurgico Minimalista.
8. **Version Control (Git) Rigoroso:** commit *Conventional Commits* rigorosamente ed esclusivamente in **lingua italiana**.

---

## ⚡ Quick Start (Installazione & Manutenzione)

Gli script installano automaticamente sia **`cipo-method`** sia **`cipo-audit`** in `~/.gemini/config/skills/` e li sincronizzano su `~/.claude/skills/` e `~/.agents/skills/` se presenti.

- **Windows (PowerShell):**
  ```powershell
  irm https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.ps1 | iex
  ```
- **Linux / macOS (Bash):**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.sh | bash
  ```
- **Installazione Tandem (`cipo-method` + `cipo-audit` + `cipo-dev`):**
  - *Linux/macOS:* `curl -fsSL https://raw.githubusercontent.com/Ste-CipoDev/CIPO-Method/main/install.sh | bash -s -- --tandem`
  - *Windows (da repo clonato):* `.\install.ps1 -Tandem`
- **Via Git Clone + Setup:**
  ```powershell
  git clone https://github.com/Ste-CipoDev/CIPO-Method.git "$HOME/.gemini/config/skills/cipo-method"
  cd "$HOME/.gemini/config/skills/cipo-method"
  .\install.ps1   # Linux/macOS: ./install.sh
  ```
- **Aggiornamento & Disinstallazione:**
  - *Update:* `update.ps1` (Windows) / `update.sh` (Linux/macOS)
  - *Uninstall:* `uninstall.ps1` (Windows) / `uninstall.sh` (Linux/macOS)

---

## 🔌 Supporto Multi-Agente & Template

Tutti i modelli operativi ([`PRD.md`](templates/PRD.md), [`STATUS.md`](templates/STATUS.md), [`MEMORY.md`](templates/MEMORY.md), [`skills.json`](templates/skills.json)) e gli adapter di instradamento vivono in un'unica fonte in [`templates/`](templates/).

| Ambiente / Tool | File / Meccanismo | Configurazione / Trigger `/cipo-audit` |
|---|---|---|
| **Google Antigravity** | `~/.gemini/config/skills/` | `/cipo-method` e `/cipo-audit` nativi tramite `install.ps1` / `install.sh` |
| **Claude Code** | [`templates/CLAUDE.md`](templates/CLAUDE.md) + `~/.claude/skills/` | Skill sincronizzate automaticamente + routing in `CLAUDE.md` |
| **Cursor** | [`templates/.cursorrules`](templates/.cursorrules) | Regole in root verso `_system/rules/cipo-method.md` + `/cipo-audit` |
| **Windsurf** | [`templates/.windsurfrules`](templates/.windsurfrules) | Regole Cascade verso `_system/rules/cipo-method.md` + `/cipo-audit` |
| **Aider** | [`templates/.aider.conf.yml`](templates/.aider.conf.yml) | Carica `_system/rules/cipo-method.md` in `read:` (zero spreco token) |
| **Eigent / LLM Web** | [`templates/EIGENT.md`](templates/EIGENT.md) | Import Space/Skill (`SKILL.md`) o copia in System Prompt |

👉 Per gli snippet completi *Modalità Singola vs Tandem* e le istruzioni dettagliate per ogni IDE, consulta [`docs/SETUP_AGENTI.md`](docs/SETUP_AGENTI.md).

---

## 👨‍💻 Autore & Riconoscimenti

Ideato e curato da **Stefano Cipollitti**  
Senior Software Engineer, Consulente Indipendente & Formatore  
- Sito Web: [cipo.dev](https://cipo.dev)  
- Profilo GitHub: [@Ste-CipoDev](https://github.com/Ste-CipoDev)

Un ringraziamento speciale a **Michele Franceschet**, la cui visione metodologica e spinta verso il rigore strutturale hanno acceso la scintilla iniziale di questo framework di governance.

---

## 📄 Licenza

Distribuito con licenza **MIT**. Consulta il file [`LICENSE`](LICENSE) per ulteriori dettagli.
