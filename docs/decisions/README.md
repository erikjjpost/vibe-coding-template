# Architecture Decision Records (ADRs)

Deze map bevat lokale kopieën van architectuurbeslissingen.
De **primaire bron** is Notion - deze bestanden zijn voor snelle referentie en offline toegang.

## Wat is een ADR?

Een ADR documenteert **waarom** een significante technische beslissing is genomen.

## Wanneer een ADR Aanmaken?

Maak een ADR bij:
- Keuze van framework of library
- Database schema beslissingen
- API design keuzes
- Security gerelateerde beslissingen
- Performance trade-offs
- Wijzigingen die moeilijk terug te draaien zijn

Maak **geen** ADR bij:
- Triviale implementatiedetails
- Code style keuzes (die horen in CONVENTIES.md)
- Tijdelijke oplossingen

## ADR Template

```markdown
# ADR-[YYYY]-[NNN]: [Titel]

## Status
[Voorgesteld | Geaccepteerd | Vervangen | Verworpen]

## Context
Welk probleem moest opgelost worden?

## Overwogen Opties

### Optie 1: [Naam]
- Voordelen: ...
- Nadelen: ...

### Optie 2: [Naam]
- Voordelen: ...
- Nadelen: ...

## Beslissing
Wat is besloten en waarom?

## Consequenties

### Positief
- ...

### Negatief
- ...

## Referenties
- Notion ADR: [link]
- Code: [bestand:regel of commit]
- Gerelateerde ADRs: [links]
```

## Index

| ID | Titel | Status | Datum |
|----|-------|--------|-------|
| [ADR-2026-001](./ADR-2026-001.md) | [Titel] | [Status] | [Datum] |
