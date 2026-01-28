# [Project Naam]

> [Eén-zin beschrijving van wat dit project doet]

## Status

<!-- Badges hier: build status, test coverage -->

## Doel

**Wat**: [Wat lost dit project op?]

**Voor wie**: [Wie gebruikt dit?]

**Waarom**: [Waarom bestaat dit project?]

## Quick Start

```bash
# Clone
git clone [url]
cd [project]

# Setup
./scripts/dev-setup.sh

# Run
[commando]
```

## Architectuur

Dit project volgt Clean Architecture:

```
src/
├── domain/          # Pure domeinlogica, geen externe dependencies
├── application/     # Use cases, orchestratie
├── infrastructure/  # Database, externe APIs, file system
└── interfaces/      # HTTP handlers, CLI, etc.
```

Zie [docs/ARCHITECTUUR.md](docs/ARCHITECTUUR.md) voor details.

## Ontwikkelen

Zie [docs/WERKWIJZE.md](docs/WERKWIJZE.md) voor het ontwikkelproces.

## Gerelateerd

- **Notion Project**: [link naar project pagina in Notion]
- **Architectuurbeslissingen**: [docs/decisions/](docs/decisions/)

---

*Dit project volgt de [Vibe Coding Werkwijze](link-naar-notion-werkwijze)*
