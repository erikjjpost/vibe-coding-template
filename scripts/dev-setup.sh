#!/usr/bin/env bash
# =============================================================================
# Development Environment Setup
# =============================================================================

set -euo pipefail

echo "=== Development Setup ==="

# Detecteer package manager / taal
if [ -f "pyproject.toml" ] || [ -f "setup.py" ]; then
    echo "Python project gedetecteerd"

    # Virtual environment
    if [ ! -d "venv" ]; then
        echo "Creating virtual environment..."
        python3 -m venv venv
    fi

    echo "Activating virtual environment..."
    source venv/bin/activate

    echo "Installing dependencies..."
    pip install -e ".[dev]" 2>/dev/null || pip install -e .

elif [ -f "package.json" ]; then
    echo "Node.js project gedetecteerd"

    echo "Installing dependencies..."
    npm install

else
    echo "Geen bekende project configuratie gevonden"
    echo "Voeg handmatig setup stappen toe aan dit script"
fi

# Kopieer .env.example als .env niet bestaat
if [ -f ".env.example" ] && [ ! -f ".env" ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
    echo "BELANGRIJK: Vul de juiste waarden in in .env"
fi

echo ""
echo "=== Setup Compleet ==="
echo ""
echo "Volgende stappen:"
echo "1. Controleer .env configuratie"
echo "2. Lees docs/WERKWIJZE.md voor het ontwikkelproces"
echo "3. Start met ontwikkelen!"
