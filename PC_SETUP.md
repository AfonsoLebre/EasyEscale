# Configuração do PC — Workflow de Notas do Telemóvel

## O que isto faz

Quando escreveres uma nota no telemóvel (via Claude Code na web), ela é guardada em `notes/` e feito push para o repositório. Quando abrires o Claude no PC, ele faz `git pull` automaticamente e mostra-te as notas no início da sessão.

---

## Passos de configuração no PC

### 1. Clona o repositório (se ainda não o fizeste)

```bash
git clone https://github.com/afonsolebre/easyescale.git
cd easyescale
```

### 2. Garante que tens o Claude Code instalado

```bash
npm install -g @anthropic-ai/claude-code
```

### 3. Abre o projeto com o Claude Code

```bash
cd easyescale
claude
```

O hook `SessionStart` já está configurado em `.claude/settings.json` — não precisas de fazer mais nada. Na primeira vez que abrires, o Claude vai pedir permissão para executar o script `sync-notes.sh`; aceita.

---

## Como funciona no dia a dia

**No telemóvel:**
> "Cria uma nota: preciso de rever a lógica do EasyEscale amanhã"

O Claude cria `notes/nome-da-nota.md`, faz commit e push.

**No PC:**
Abrires o Claude → ele faz `git pull` → mostra as notas pendentes automaticamente.

---

## Estrutura de ficheiros

```
/
├── .claude/
│   └── settings.json       ← hook SessionStart configurado
├── notes/                  ← as tuas notas ficam aqui
│   └── *.md
└── scripts/
    └── sync-notes.sh       ← script que faz pull e mostra as notas
```

---

## Remover uma nota depois de lida

Diz ao Claude no PC: *"apaga a nota X"* — ele remove o ficheiro e faz commit.
