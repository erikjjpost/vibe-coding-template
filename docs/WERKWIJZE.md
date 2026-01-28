# Werkwijze

Dit document beschrijft het ontwikkelproces voor dit project.

## Vibe Coding Workflow

```
INTENTIE → GENEREER → TEST → REVIEW → DOCUMENT
```

### 1. Intentie Beschrijven

**Voordat je code schrijft/genereert**:

- [ ] Wat wil ik bereiken?
- [ ] Waarom is dit nodig?
- [ ] Welke bestanden worden geraakt?
- [ ] Welke aanpak kies ik?

**Waar vastleggen**:
- Grote features (> 1 uur): Notion project pagina
- Architectuurimpact: Notion ADR
- Kleine wijzigingen: Commit message is voldoende

### 2. Code Genereren

**Bij gebruik van AI-assistentie**:

1. Laad context:
   - `docs/ai-context/CODEBASE.md`
   - `docs/ai-context/CONVENTIES.md`
   - Relevante bronbestanden

2. Gebruik een prompt uit de Notion Prompts database, of schrijf een nieuwe

3. Review de gegenereerde code voordat je verder gaat

### 3. Tests Schrijven

**Verplicht**:
- Unit tests voor alle domeinlogica
- Integration tests bij externe dependencies
- Minimaal 2 edge cases per functie

**Structuur**:
```
tests/
├── unit/           # Snelle, geïsoleerde tests
├── integration/    # Tests met echte dependencies
└── fixtures/       # Testdata
```

**Conventies**:
- Test bestandsnaam: `test_[module_naam].py` of `[module_naam].test.ts`
- Test functienaam: `test_[wat_wordt_getest]_[scenario]`

### 4. Review (Menselijk)

**Verplicht bij**:
- Authenticatie/autorisatie code
- Financiële logica
- Persoonsgegevens verwerking
- Infrastructure wijzigingen
- Nieuwe dependencies

**Checklist**:
- [ ] Doet de code wat de intentie beschrijft?
- [ ] Past dit in de architectuur?
- [ ] Begrijp ik WAAROM deze code zo is?
- [ ] Zijn de tests betekenisvol?
- [ ] Geen security issues?

### 5. Documentatie Bijwerken

**Na merge**:

| Wat | Waar |
|-----|------|
| Feature beschrijving | Notion project pagina |
| Architectuurwijziging | Notion ADR + `docs/decisions/` |
| API wijziging | README of API docs |
| Nieuwe conventie | `docs/ai-context/CONVENTIES.md` |
| Geleerd van fout | Notion Leerpunten |

## Branch Strategie

```
main
 │
 └── feature/[naam]     # Nieuwe features
 └── fix/[naam]         # Bug fixes
 └── refactor/[naam]    # Refactoring
```

## Commit Conventies

```
type(scope): korte beschrijving

[optioneel: langere beschrijving]

[optioneel: refs #issue]
```

**Types**: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`

## Code Review

### Pull Request Template

Zie `.github/PULL_REQUEST_TEMPLATE.md`

### Review Criteria

1. **Functioneel**: Werkt het?
2. **Architectuur**: Past het in de structuur?
3. **Leesbaarheid**: Is het begrijpelijk?
4. **Tests**: Zijn er voldoende tests?
5. **Security**: Geen kwetsbaarheden?
