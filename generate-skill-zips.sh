#!/bin/bash

#################################################################
# generate-skill-zips.sh
#
# Automaticamente converte todos os README.md de skills em SKILL.md
# com metadados YAML e cria ZIP files prontos para importação no claude.ai
#
# Uso: ./generate-skill-zips.sh
# Output: ./skills-zips/ (diretório com ZIP files)
#################################################################

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Variáveis
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/skills-zips"
TEMP_BASE_DIR=$(mktemp -d)
TOTAL_SKILLS=0
PROCESSED_SKILLS=0
FAILED_SKILLS=0

cd "$SCRIPT_DIR"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Claude Skills ZIP Generator${NC}"
echo -e "${BLUE}Convertendo skills para formato claude.ai${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Limpar e criar diretório de output
if [ -d "$OUTPUT_DIR" ]; then
  echo -e "${YELLOW}⚠️  Removendo diretório anterior: $OUTPUT_DIR${NC}"
  rm -rf "$OUTPUT_DIR"
fi
mkdir -p "$OUTPUT_DIR"

# Contar total de skills
for SKILLS_PATH in infrastructure domain-specialists utilities scaffolding; do
  if [ -d "$SKILLS_PATH" ]; then
    for SKILL_DIR in "$SKILLS_PATH"/*/; do
      [ -d "$SKILL_DIR" ] || continue
      if [ -f "$SKILL_DIR/README.md" ]; then
        ((TOTAL_SKILLS++))
      fi
    done
  fi
done

echo -e "${BLUE}📊 Total de skills encontradas: $TOTAL_SKILLS${NC}"
echo ""

# Processar cada skill
for SKILLS_PATH in infrastructure domain-specialists utilities scaffolding; do
  if [ ! -d "$SKILLS_PATH" ]; then
    continue
  fi

  echo -e "${BLUE}📁 Processando: $SKILLS_PATH/${NC}"

  for SKILL_DIR in "$SKILLS_PATH"/*/; do
    [ -d "$SKILL_DIR" ] || continue

    SKILL_NAME=$(basename "$SKILL_DIR")
    README_FILE="$SKILL_DIR/README.md"

    # Validar que README.md existe
    if [ ! -f "$README_FILE" ]; then
      echo -e "${RED}  ✗ FALHA: $SKILL_NAME (README.md não encontrado)${NC}"
      ((FAILED_SKILLS++))
      continue
    fi

    # Extrair description (primeira linha, remover # e * se existir)
    DESCRIPTION=$(head -1 "$README_FILE" | sed 's/^# //' | sed 's/^\*\*//g' | sed 's/\*\*$//g' | sed 's/^[ \t]*//')

    # Truncar para 200 caracteres
    DESCRIPTION="${DESCRIPTION:0:200}"

    # Validar que description não está vazio
    if [ -z "$DESCRIPTION" ]; then
      DESCRIPTION="$SKILL_NAME skill for Claude Code"
    fi

    # Criar temp directory para esta skill
    TEMP_SKILL_DIR="$TEMP_BASE_DIR/$SKILL_NAME"
    mkdir -p "$TEMP_SKILL_DIR"

    # Copiar conteúdo da skill (exceto .git, node_modules, etc)
    find "$SKILL_DIR" -maxdepth 1 -type f ! -name ".*" -exec cp {} "$TEMP_SKILL_DIR/" \;

    # Criar SKILL.md com YAML frontmatter
    {
      echo "---"
      echo "name: $SKILL_NAME"
      echo "description: $DESCRIPTION"
      echo "---"
      cat "$README_FILE"
    } > "$TEMP_SKILL_DIR/SKILL.md"

    # Criar ZIP file
    (
      cd "$TEMP_BASE_DIR"
      zip -q -r "$OUTPUT_DIR/$SKILL_NAME.zip" "$SKILL_NAME"
    ) || {
      echo -e "${RED}  ✗ FALHA ao criar ZIP: $SKILL_NAME${NC}"
      ((FAILED_SKILLS++))
      rm -rf "$TEMP_SKILL_DIR"
      continue
    }

    # Remover temp directory para esta skill
    rm -rf "$TEMP_SKILL_DIR"

    echo -e "${GREEN}  ✓ $SKILL_NAME${NC}"
    ((PROCESSED_SKILLS++))
  done

  echo ""
done

# Limpar temp directory
rm -rf "$TEMP_BASE_DIR"

# Relatório final
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Relatório Final${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "Total de skills processadas: ${GREEN}$PROCESSED_SKILLS${NC}"
echo -e "Skills com falha: ${RED}$FAILED_SKILLS${NC}"
echo -e "Location: ${GREEN}$OUTPUT_DIR${NC}"
echo ""

# Contar ZIPs criados
ZIP_COUNT=$(ls "$OUTPUT_DIR"/*.zip 2>/dev/null | wc -l)
echo -e "ZIP files criados: ${GREEN}$ZIP_COUNT${NC}/$TOTAL_SKILLS"
echo ""

# Validação
if [ "$ZIP_COUNT" -eq "$TOTAL_SKILLS" ] && [ "$FAILED_SKILLS" -eq 0 ]; then
  echo -e "${GREEN}✅ SUCESSO! Todos os $TOTAL_SKILLS ZIPs foram gerados corretamente!${NC}"
  echo ""
  echo -e "${BLUE}Próximos passos:${NC}"
  echo -e "1. Ir para: ${YELLOW}https://claude.ai/customize/skills${NC}"
  echo -e "2. Clicar no botão: ${YELLOW}+${NC}"
  echo -e "3. Selecionar: ${YELLOW}Upload a skill${NC}"
  echo -e "4. Upload dos ZIPs em: ${YELLOW}$OUTPUT_DIR${NC}"
  echo ""
  echo -e "${BLUE}Ou veja: ${YELLOW}IMPORT_GUIDE.md${NC} para instruções detalhadas"
  echo ""
  exit 0
else
  echo -e "${RED}❌ ERRO: Alguns ZIPs não foram gerados corretamente${NC}"
  echo -e "Esperado: $TOTAL_SKILLS | Criado: $ZIP_COUNT | Falhas: $FAILED_SKILLS"
  exit 1
fi
