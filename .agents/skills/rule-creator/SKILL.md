---
name: rule-creator
description: >-
  Cria e valida regras do Antigravity em .agents/rules/*.md e AGENTS.md seguindo
  frontmatter YAML (trigger, description, globs), escopo de descoberta e limites
  de tokens. Use ao criar ou revisar rules de estilo, arquitetura ou restricoes.
  Nao use para criar skills em .agents/skills/ (use skill-creator), custom
  subagents ou codigo de aplicacao.
---

# Rule Creator

Protocolo para criar ou refatorar regras (`.agents/rules/*.md` e `AGENTS.md`) seguindo a especificação oficial do Google Antigravity.

## Regra vs. Habilidade

- **Regra (`.agents/rules/*.md` / `AGENTS.md`)**: restrições persistentes, padrões de codificação e invariantes (ex.: "Sempre use X", "Nunca importe Y").
- **Skill (`.agents/skills/*/SKILL.md`)**: procedimentos e fluxos de trabalho em várias etapas carregados sob demanda.

## Onde armazenar

- **Workspace**: `<workspace>/.agents/rules/*.md` (varredura de **apenas 1 nível** — subpastas são ignoradas, salvo via `.agents/rules.json`) ou `<workspace>/AGENTS.md`.
- **Global**: `~/.gemini/config/rules/*.md` ou `~/.gemini/config/AGENTS.md`.

## Frontmatter YAML obrigatório em `.agents/rules/*.md`

Todo arquivo em `rules/` **deve** iniciar com frontmatter YAML e `trigger` em `snake_case` (valores inválidos como `alwaysOn` fazem a regra ser descartada silenciosamente):

```yaml
---
trigger: glob # model_decision | always_on | glob | manual
globs: "apps/web/lib/**/*.dart" # Obrigatorio para glob; aspas obrigatorias se comecar com *
description: "Resumo conciso de quando a regra se aplica." # Obrigatorio para model_decision
---
```

### Escolha do `trigger`
- `glob`: ativa automaticamente ao interagir com arquivos que casam com `globs` (melhor custo-benefício para regras de linguagem/camada).
- `model_decision`: injeta apenas caminho + `description`; o agente lê sob demanda.
- `always_on`: injetado inteiro em todo turno (prefira `AGENTS.md` para regras globais sempre ativas).
- `manual`: apenas por menção explícita com `@` (não suportado na Antigravity CLI).

## Limites e Validação

- Limite por arquivo: **24.000 bytes** (incluindo inclusões `@[label](path)`).
- Orçamento agregado de regras ativas: **20.000 tokens**.
- Antes de concluir, execute `wc -l -c <arquivo>` e confirme:
  - [ ] Arquivo `.md` é filho direto de `.agents/rules/`.
  - [ ] Frontmatter YAML presente com `trigger` válido em `snake_case`.
  - [ ] `globs` entre aspas quando iniciar com `*`.
  - [ ] Tamanho <= 24.000 bytes.
