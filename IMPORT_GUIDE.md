# 🚀 Guia de Importação de Skills - Claude Code

## Resumo

Você tem **42 skills prontos para importar** no Claude.ai. Todos os ZIPs estão em `./skills-zips/` e prontos para fazer upload manual.

> **Nota**: Não existe API pública para importação automatizada. O upload deve ser feito manualmente via interface web.

---

## 📋 Lista de Skills (42 Total)

### Phase 1: Infrastructure (4 skills)
1. **agent-orchestrator** - Multi-agent coordination system
2. **code-reviewer** - Code quality validation
3. **plan-writer** - Structured task planning
4. **skill-loader** - Skill discovery system

### Phase 2: Domain Specialists (16 skills)
5. **api-architect** - REST, GraphQL, tRPC design
6. **backend-expert** - Server-side patterns
7. **business-analyst** - Business requirements
8. **database-designer** - Schema design & optimization
9. **devops-pipeline** - CI/CD & deployment
10. **documentation-writer** - Technical writing
11. **frontend-expert** - Frontend architecture
12. **game-developer** - Game development patterns
13. **mobile-builder** - React Native, Flutter
14. **nextjs-builder** - Next.js patterns
15. **performance-profiler** - Web Vitals & optimization
16. **react-expert** - React hooks & patterns
17. **security-auditor** - Vulnerability scanning
18. **tailwind-optimizer** - CSS utility patterns
19. **test-engineer** - Testing strategies
20. **ui-design-system** - Design systems & components

### Phase 3: Utilities (8 skills)
21. **bash-toolkit** - Linux/shell commands
22. **debugging-techniques** - Debug methodologies
23. **design-system-pro** - UI/UX design tokens
24. **git-workflows** - Git best practices
25. **i18n-localization** - Internationalization
26. **powershell-toolkit** - Windows scripting
27. **python-patterns** - Python standards
28. **typescript-expert** - Advanced TypeScript

### Phase 4: Scaffolding (14 skills)
29. **scaffold-astro** - Astro blog template
30. **scaffold-chrome-extension** - Browser extension
31. **scaffold-cli-tool** - Node CLI tool
32. **scaffold-django** - Python Django app
33. **scaffold-electron** - Desktop app
34. **scaffold-express** - Node.js Express API
35. **scaffold-fastapi** - Python FastAPI
36. **scaffold-flutter** - Flutter mobile app
37. **scaffold-monorepo** - Turborepo setup
38. **scaffold-nextjs** - Full-stack Next.js
39. **scaffold-rails** - Ruby on Rails
40. **scaffold-react-native** - Expo mobile app
41. **scaffold-saas** - SaaS with Stripe
42. **scaffold-static** - Static site generator

---

## 🔧 Como Importar no Claude

### Método 1: Upload Individual (Recomendado para Primeiro Teste)

1. **Ir para Claude Customize Skills**:
   - Abra https://claude.ai/customize/skills
   - Faça login se necessário

2. **Clicar no botão "+" (Add Skill)**:
   - Localizado no topo da seção de skills

3. **Selecionar "Upload a skill"**:
   - Escolha a opção de upload

4. **Selecionar um ZIP file**:
   - Navegue até: `./skills-zips/`
   - Selecione: ex. `agent-orchestrator.zip`
   - Clique em "Upload"

5. **Confirmar Import**:
   - Aguarde confirmação
   - A skill deve aparecer na lista

6. **Testar**:
   - Comece uma nova conversa
   - Claude deve reconhecer a skill automaticamente

---

## 📦 Opção Alternativa: Upload em Lote (Mais Rápido)

Se a interface permitir múltiplas seleções:

1. Abra https://claude.ai/customize/skills
2. Clique em "+" e "Upload a skill"
3. Selecione **múltiplos ZIPs** de uma vez:
   - Use Ctrl+Click (Windows/Linux) ou Cmd+Click (Mac)
   - Selecione todos os 42 ZIPs da pasta `skills-zips/`
4. Clique "Upload" uma única vez
5. Aguarde processamento

> ⚠️ **Nota**: A disponibilidade de upload múltiplo depende da versão do Claude

---

## 📂 Estrutura dos ZIP Files

Cada ZIP file está estruturado corretamente:

```
skill-name.zip
├── skill-name/
│   ├── SKILL.md (novo - contém YAML frontmatter + conteúdo)
│   └── README.md (original - documentação completa)
```

### Exemplo: SKILL.md Structure

```yaml
---
name: api-architect
description: Design REST, GraphQL, and tRPC APIs with decision-making principles.
---
# /api-architect

**Multi-agent coordination system...**
[resto do conteúdo do README.md]
```

---

## ✅ Como Saber que Funcionou

Após importar uma skill com sucesso:

1. **A skill aparece em Customize > Skills** ✅
2. **Claude reconhece automaticamente** quando relevante ✅
3. **Pode invocar com /[skill-name]** em conversa ✅
4. **Conteúdo da skill é acessível** a Claude ✅

---

## 🔄 Atualizando uma Skill Existente

Se você já importou uma skill e quer atualizar:

1. Abra https://claude.ai/customize/skills
2. Localize a skill na lista
3. Clique em "..." (mais opções) ou "Edit"
4. Faça upload do novo ZIP
5. Confirme a atualização

---

## 🛠️ Troubleshooting

### Problema: "ZIP inválido"
**Solução**: Certifique-se que:
- O arquivo está em `skills-zips/`
- Não foi modificado manualmente
- Há espaço em disco suficiente

### Problema: "Skill não aparece"
**Solução**:
- Atualize a página (F5)
- Faça logout e login novamente
- Tente com outra skill primeiro

### Problema: "Claude não reconhece a skill"
**Solução**:
- Certifique-se de que `description` tem conteúdo claro
- Inicie uma **nova conversa** (conversa anterior pode não ter acesso)
- Mencione explicitamente a skill: "Use a skill api-architect"

### Problema: "Múltiplos uploads falharam"
**Solução**:
- Faça upload de uma skill por vez
- Aguarde confirmação antes de próxima
- Verifique conexão de internet

---

## 📊 Resumo de Importe

- **Total de Skills**: 42
- **Localização dos ZIPs**: `/home/user/claude-skills/skills-zips/`
- **Tamanho Total**: ~50-100 MB
- **Tempo de Upload**: ~30-45 minutos (42 skills × ~1 min cada)
- **API Automática**: Não disponível
- **Método**: Upload manual via web interface

---

## 🔗 Links Úteis

- **Claude Customize Skills**: https://claude.ai/customize/skills
- **Claude Help Center**: https://support.claude.com
- **Este Projeto**: `/home/user/claude-skills`
- **Script Gerador**: `./generate-skill-zips.sh`

---

## 💡 Dicas

1. **Comece com 4-5 skills** mais importantes
2. **Teste funcionamento** antes de importar todas
3. **Organize por categoria** (infrastructure → domain → utilities → scaffolding)
4. **Guarde os ZIPs** para futuras atualizações
5. **Atualize regularmente** quando houver mudanças nas skills

---

## 📝 Próximos Passos

```
1. Ir para https://claude.ai/customize/skills
2. Fazer upload de alguns ZIPs
3. Testar se Claude reconhece as skills
4. Se funcionar, fazer upload do restante
5. Aproveitar as 42 skills no seu Claude! 🚀
```

---

**Gerado automaticamente pelo script: `generate-skill-zips.sh`**
**Data**: 2026-03-03
**Total de Skills**: 42
**Status**: ✅ Pronto para importação
