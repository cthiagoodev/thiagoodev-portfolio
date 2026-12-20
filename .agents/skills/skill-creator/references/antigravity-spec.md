# Especificação Técnica de Skills no Antigravity

Referência rápida com limites, formatos, locais de descoberta, negative triggers e templates baseados na documentação oficial do Antigravity.

## Anatomia de uma skill

```text
my-skill/
├── SKILL.md       # Obrigatório: metadados YAML + instruções principais
├── references/    # Opcional: docs detalhados carregados sob demanda (1 nível de profundidade)
├── scripts/       # Opcional: scripts executáveis (usar com --help como caixa-preta)
├── examples/      # Opcional: implementações de referência
└── resources/     # Opcional: templates, schemas ou arquivos de dados
```

## Campos do frontmatter (`SKILL.md`)

| Campo | Obrigatório | Descrição |
| --- | --- | --- |
| `name` | Não | Identificador único em kebab-case (`[a-z0-9-]`). Usa o nome da pasta se omitido. |
| `description` | Sim | Descrição em 3ª pessoa do que a skill faz, quando usar e quando **não** usar. |
| `disable-slash-command` | Não | Booleano (padrão `false`). Se `true`, oculta do menu `/` mantendo a descoberta automática. |

## Limites de tamanho e orçamento de tokens

| Limite | Valor | Comportamento |
| --- | --- | --- |
| **Teto por leitura de arquivo** | `800` linhas ou `45 KiB` (`46.080` bytes) | Cada leitura retorna no máximo esse volume; conteúdo além disso exige leituras extras. |
| **Limite de corpo pré-carregado** | `24 KB` (`24.000` bytes) | Quando o corpo é injetado diretamente, o conteúdo após o frontmatter é truncado a partir do fim em 24.000 bytes. |
| **Orçamento agregado de customizações** | `20.000` tokens | Compartilhado entre user skills (`name`, caminho e `description`), subagentes customizados, workflows e ferramentas MCP. Skills built-in não consomem esse orçamento. Se exceder, os maiores itens são despejados para apenas `name` sem `description`. |
| **Limites recomendados (padrão aberto)** | `name`: `64` chars, `description`: `1.024` chars, corpo: `< 500` linhas | Garante portabilidade entre ferramentas e carregamento confiável em leitura única. |

## Locais de descoberta por superfície

| Local | Escopo | Superfícies |
| --- | --- | --- |
| `<workspace-root>/.agents/skills/<skill-folder>/` | Workspace (versionável no repo) | App, CLI, IDE, Remote Agents |
| `~/.gemini/config/skills/<skill-folder>/` | Global (precede `~/.agents/skills/`) | App, CLI, IDE |
| `~/.agents/skills/<skill-folder>/` | Global (padrão aberto cross-tool) | App, CLI |
| `~/.gemini/config/plugins/<plugin>/skills/` | Fornecido por plugin | App, CLI, IDE |

- **Profundidade de varredura**: o Antigravity escaneia `skills/` apenas **1 nível de profundidade** (suporta também diretórios versionados `<package>/<version>/SKILL.md` com SemVer).
- **Manifestos de descoberta**: para carregar skills fora desse padrão ou em subpastas mais fundas, registre-as em `.agents/skills.json` (workspace) ou `~/.gemini/config/skills.json` (global).
- **Compatibilidade legada**: `.agent/skills` ainda é lido, mas `.agents/skills` é o padrão atual.

## Guia rápido de Negative Triggers

Evite *over-triggering* quando várias skills compartilham vocabulário:

**Ruim** (vago, sem fronteiras):
```yaml
description: Ajuda com bancos de dados PostgreSQL e SQL.
```

**Bom** (3ª pessoa, palavras-chave claras, fronteira explícita):
```yaml
description: >-
  Cria, valida e aplica migrações de schema PostgreSQL com Prisma.
  Use ao adicionar tabelas, alterar colunas ou escrever scripts de migração.
  Não use para consultas ad-hoc, seed data ou debug de queries ORM
  (use a skill database-query neste caso).
```

## Templates prontos

### Template 1: Skill simples (apenas `SKILL.md`)

```markdown
---
name: minha-skill
description: >-
  [O que faz em 3ª pessoa]. Use quando [gatilhos concretos].
  Não use para [tarefas parecidas fora do escopo] (use [alternativa] se aplicável).
---

# Nome da Skill

[Objetivo em 1 frase.]

## Protocolo

1. [Passo concreto com comando ou critério objetivo]
2. [Passo seguinte]

## Casos de borda

- [Condição específica]: [ação exata]
```

### Template 2: Skill modular (`SKILL.md` + `references/` + `scripts/`)

```markdown
---
name: minha-skill-modular
description: >-
  [O que faz em 3ª pessoa]. Use quando [gatilhos concretos].
  Não use para [tarefas parecidas fora do escopo].
---

# Nome da Skill Modular

## Referências sob demanda

- Leia [references/detalhes.md](references/detalhes.md) apenas quando precisar de [schemas/tabelas/exemplos].
- Para automações, execute `scripts/meu-script.sh --help` antes de rodar; não leia o código do script sem necessidade.

## Árvore de decisão

```text
Condição?
├── Caso A -> Fluxo A
└── Caso B -> Fluxo B
```

## Checklist de conclusão

- [ ] [Verificação objetiva 1]
- [ ] [Verificação objetiva 2]
```
