# Architectuur

## Overzicht

```
┌─────────────────────────────────────────────────────────┐
│                     INTERFACES                          │
│              (HTTP, CLI, Events, etc.)                  │
└──────────────────────┬──────────────────────────────────┘
                       │
                       ▼
┌─────────────────────────────────────────────────────────┐
│                    APPLICATION                          │
│              (Use Cases, Services)                      │
└──────────────────────┬──────────────────────────────────┘
                       │
          ┌────────────┴────────────┐
          ▼                         ▼
┌─────────────────────┐   ┌─────────────────────────────┐
│       DOMAIN        │   │      INFRASTRUCTURE         │
│  (Entities, Rules)  │   │  (DB, APIs, File System)    │
└─────────────────────┘   └─────────────────────────────┘
```

## Lagenstructuur

### Domain (`src/domain/`)

**Verantwoordelijkheid**: Pure business logica en entiteiten.

**Regels**:
- Geen imports van andere lagen
- Geen framework dependencies
- Geen I/O operaties

**Bevat**:
- Entiteiten en value objects
- Business rules en validaties
- Domain events
- Interfaces (ports) voor externe services

### Application (`src/application/`)

**Verantwoordelijkheid**: Orchestratie van use cases.

**Regels**:
- Mag domain importeren
- Mag NIET infrastructure direct importeren (alleen via interfaces)
- Bevat geen business logica

**Bevat**:
- Use case implementaties
- Application services
- DTO's voor input/output

### Infrastructure (`src/infrastructure/`)

**Verantwoordelijkheid**: Implementatie van externe systemen.

**Regels**:
- Implementeert interfaces uit domain
- Mag domain en application importeren

**Bevat**:
- Database repositories
- External API clients
- File system operaties
- Caching implementaties

### Interfaces (`src/interfaces/`)

**Verantwoordelijkheid**: Externe toegangspunten tot de applicatie.

**Regels**:
- Mag application importeren
- Doet alleen: input parsing, service aanroep, output formatting
- Geen business logica

**Bevat**:
- HTTP handlers/controllers
- CLI commands
- Event handlers
- GraphQL resolvers

## Dependencies

### Externe Services

| Service | Doel | Configuratie |
|---------|------|--------------|
| [Service naam] | [Waarvoor] | [Env var of config file] |

### Libraries

| Library | Doel | Versie |
|---------|------|--------|
| [Library naam] | [Waarvoor] | [x.y.z] |

## Beslissingen

Significante architectuurbeslissingen zijn vastgelegd in [decisions/](decisions/).

| ID | Titel | Status |
|----|-------|--------|
| ADR-001 | [Titel] | [Status] |
