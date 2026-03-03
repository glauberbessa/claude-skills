#!/bin/bash

#################################################################
# validate-skill-metadata.sh
#
# Valida estrutura de metadados de todas as skills
# Verifica: README.md, nomes, descrições, etc
#
# Uso: ./scripts/validate-skill-metadata.sh
#################################################################

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$SCRIPT_DIR"

ERRORS=0
WARNINGS=0
VALID=0

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Validador de Metadados de Skills${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Validar cada skill
for SKILLS_PATH in infrastructure domain-specialists utilities scaffolding; do
  if [ ! -d "$SKILLS_PATH" ]; then
    continue
  fi

  for SKILL_DIR in "$SKILLS_PATH"/*/; do
    [ -d "$SKILL_DIR" ] || continue

    SKILL_NAME=$(basename "$SKILL_DIR")
    echo -ne "Validando ${YELLOW}$SKILL_NAME${NC}... "

    # Check: README.md existe
    if [ ! -f "$SKILL_DIR/README.md" ]; then
      echo -e "${RED}✗ ERRO: README.md não encontrado${NC}"
      ((ERRORS++))
      continue
    fi

    # Check: Nome é válido (lowercase, hífens, números)
    if ! [[ "$SKILL_NAME" =~ ^[a-z0-9-]+$ ]]; then
      echo -e "${RED}✗ ERRO: Nome inválido '$SKILL_NAME' (use lowercase e hífens)${NC}"
      ((ERRORS++))
      continue
    fi

    # Check: README.md não está vazio
    if [ ! -s "$SKILL_DIR/README.md" ]; then
      echo -e "${RED}✗ ERRO: README.md vazio${NC}"
      ((ERRORS++))
      continue
    fi

    # Todos os checks passaram
    echo -e "${GREEN}✓${NC}"
    ((VALID++))
  done
done

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "Validos: ${GREEN}$VALID${NC} | Avisos: ${YELLOW}$WARNINGS${NC} | Erros: ${RED}$ERRORS${NC}"
echo -e "${BLUE}========================================${NC}"

if [ "$ERRORS" -eq 0 ]; then
  echo -e "${GREEN}✅ Validação passou! Pronto para gerar ZIPs${NC}"
  exit 0
else
  echo -e "${RED}❌ Validação falhou. Corrija os erros acima${NC}"
  exit 1
fi
