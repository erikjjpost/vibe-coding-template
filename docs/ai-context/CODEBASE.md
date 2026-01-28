# Codebase Context voor AI

Dit document helpt AI-assistenten de codebase te begrijpen.
**Update dit document wanneer de structuur significant wijzigt.**

## Project Type

[Web applicatie / API / CLI tool / Library / ...]

## Technologie Stack

| Component | Technologie | Versie |
|-----------|-------------|--------|
| Taal | [bijv. Python] | [3.11] |
| Framework | [bijv. FastAPI] | [0.100] |
| Database | [bijv. PostgreSQL] | [15] |
| ... | ... | ... |

## Mappenstructuur

```
src/
├── domain/          # Pure business logica
│   ├── entities/    # Business objecten
│   ├── services/    # Domain services
│   └── interfaces/  # Ports naar buitenwereld
│
├── application/     # Use cases
│   ├── commands/    # Write operaties
│   └── queries/     # Read operaties
│
├── infrastructure/  # Implementaties
│   ├── database/    # Repository implementaties
│   └── external/    # API clients
│
└── interfaces/      # Entry points
    ├── http/        # REST/GraphQL handlers
    └── cli/         # CLI commands
```

## Belangrijke Bestanden

| Bestand | Functie |
|---------|---------|
| `src/domain/entities/[x].py` | [Hoofdentiteit beschrijving] |
| `src/application/[x]_service.py` | [Belangrijkste service] |
| `src/interfaces/http/routes.py` | [API endpoints definitie] |

## Dataflow

```
[Request] → Interface → Application → Domain ← Infrastructure
                                         ↓
                                    [Response]
```

## Belangrijke Patronen

### Pattern 1: [Naam]
[Beschrijving hoe en waar dit pattern wordt gebruikt]

### Pattern 2: [Naam]
[Beschrijving]

## Wat te Vermijden

- [ ] Geen directe database calls in interfaces
- [ ] Geen business logica in infrastructure
- [ ] Geen framework imports in domain
- [ ] [Project-specifieke anti-patterns]

## Entry Points

| Entry Point | Locatie | Doel |
|-------------|---------|------|
| HTTP API | `src/interfaces/http/` | REST endpoints |
| CLI | `src/interfaces/cli/` | Command line tools |
| [Andere] | [Pad] | [Doel] |
