# Code Conventies

Dit document beschrijft de code conventies voor dit project.
**AI-assistenten moeten deze conventies volgen bij code generatie.**

## Naamgeving

### Bestanden en Mappen
- **snake_case** voor Python bestanden: `user_service.py`
- **kebab-case** voor TypeScript bestanden: `user-service.ts`
- **PascalCase** voor classes: `UserService`

### Variabelen en Functies
- **snake_case** voor Python: `get_user_by_id`
- **camelCase** voor TypeScript: `getUserById`
- Beschrijvende namen, geen afkortingen (behalve algemeen bekende: `id`, `url`, `db`)

### Constants
- **SCREAMING_SNAKE_CASE**: `MAX_RETRY_COUNT`

## Code Structuur

### Functie Lengte
- Maximum ~30 regels
- Als langer: opsplitsen in helpers

### Imports
- Groepeer en sorteer:
  1. Standaard library
  2. Externe packages
  3. Lokale modules

### Type Hints (Python) / Types (TypeScript)
- **Verplicht** voor:
  - Functie parameters
  - Return types
  - Class attributes
- Optioneel voor lokale variabelen waar type duidelijk is

## Error Handling

### Waar
- **Interfaces laag**: Alle errors opvangen en formatteren
- **Application laag**: Business errors gooien
- **Domain laag**: Validatie errors
- **Infrastructure laag**: Technical errors wrappen

### Hoe
```python
# GOED: Specifieke exception
raise UserNotFoundError(user_id=user_id)

# FOUT: Generieke exception
raise Exception("User not found")
```

### Logging
- **ERROR**: Onverwachte fouten die actie vereisen
- **WARNING**: Verwachte fouten, maar opvallend
- **INFO**: Belangrijke business events
- **DEBUG**: Technische details

## Testing

### Naamgeving
```python
def test_[wat]_[wanneer]_[verwacht_resultaat]():
    # test_create_user_with_valid_data_returns_user_id
```

### Structuur (AAA)
```python
def test_example():
    # Arrange
    input_data = ...

    # Act
    result = function(input_data)

    # Assert
    assert result == expected
```

### Mocking
- Mock alleen externe dependencies (DB, APIs)
- Mock nooit domeinlogica

## Documentatie

### Docstrings
- Alleen bij niet-triviale functies
- Format: één-regel beschrijving, optioneel Args/Returns
```python
def calculate_price(items: list[Item], discount: Discount) -> Money:
    """Bereken totaalprijs met toegepaste korting.

    Args:
        items: Producten in winkelwagen
        discount: Actieve kortingscode

    Returns:
        Totaalprijs na korting
    """
```

### Comments
- **Niet**: WAT de code doet (code is zelf-documentend)
- **Wel**: WAAROM onverwachte keuzes zijn gemaakt

```python
# FOUT
# Loop door users
for user in users:

# GOED
# We itereren backwards omdat de API resultaten in omgekeerde volgorde geeft
for user in reversed(users):
```

## Security

### Secrets
- **Nooit** hardcoded in code
- Altijd via environment variables
- Documenteer in `.env.example`

### Input Validatie
- Valideer alle externe input in interfaces laag
- Gebruik allowlists, geen blocklists

### SQL/NoSQL
- Altijd parameterized queries
- Nooit string concatenatie

## Git

### Branch Naamgeving
- `feature/[korte-beschrijving]`
- `fix/[issue-nummer]-[korte-beschrijving]`
- `refactor/[wat]`

### Commit Messages
```
type(scope): beschrijving in imperatief

- type: feat|fix|refactor|test|docs|chore
- scope: optioneel, affected area
- beschrijving: wat, niet hoe
```
