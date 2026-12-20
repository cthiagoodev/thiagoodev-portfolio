---
name: skill-creator
description: >-
  Cria, estrutura e refatora skills do Antigravity (SKILL.md, references/ e scripts/)
  seguindo limites de tokens, progressive disclosure e negative triggers. Use ao criar
  uma nova skill ou otimizar uma existente. Não use para criar rules (AGENTS.md ou
  .agents/rules/), custom subagents (.agents/agents/) ou plugins (plugin.json).
---

# Skill Creator

Protocolo para criar ou refatorar skills do Antigravity mantendo `SKILL.md` enxuto, descoberta precisa e carregamento em passagem única.

## Quando consultar a referência

Leia [references/antigravity-spec.md](references/antigravity-spec.md) sob demanda quando precisar de:
- Limites exatos de linhas, bytes e orçamento de tokens.
- Caminhos de descoberta por superfície (Workspace, Antigravity App, CLI, IDE).
- Exemplos de negative triggers ou templates prontos (skill simples vs. modular).

## Árvore de decisão

```text
Qual é o pedido?
├── Criar nova skill
│   ├── Coletar: objetivo único, escopo (workspace vs. global), gatilhos positivos e negativos.
│   └── Escolher anatomia:
│       ├── Workflow direto (< 200 linhas, sem tabelas extensas) -> Apenas SKILL.md
│       └── Workflow com tabelas, schemas, templates ou automações -> SKILL.md + references/ / scripts/ / examples/ / resources/
└── Refatorar skill existente
    ├── Auditar: wc -l -c no SKILL.md + qualidade da description (3ª pessoa + negative triggers).
    └── Enxugar: mover tabelas/exemplos longos para references/, extrair receitas repetitivas para scripts/, remover conselhos genéricos.
```

## Protocolo passo a passo

### 1. Definir escopo e foco único
- Garanta que a skill faça **uma coisa bem feita**. Se cobrir workflows independentes, divida em skills separadas.
- Confirme o local de destino conforme o escopo:
  - **Workspace**: `<workspace-root>/.agents/skills/<skill-name>/`
  - **Global Antigravity**: `~/.gemini/config/skills/<skill-name>/`
  - **Global cross-tool**: `~/.agents/skills/<skill-name>/`

### 2. Escrever o frontmatter YAML
- `name`: kebab-case, minúsculo, máximo **64 caracteres**, idêntico ao nome da pasta.
- `description`: obrigatório, escrito em **3ª pessoa**, objetivo e conciso (máximo **1.024 caracteres**; prefira < 450 para economizar o orçamento compartilhado de 20.000 tokens).
  - Inclua palavras-chave de ativação (o que faz + quando usar).
  - Termine com 1 frase curta de **negative trigger** (`Não use para...`) listando tarefas parecidas que não pertencem à skill e nomeando a alternativa correta entre parênteses, se houver.
- `disable-slash-command`: opcional (`false` por padrão). Use `true` apenas se a skill não dever aparecer no menu `/`.

### 3. Estruturar o corpo do `SKILL.md`
- Mantenha o corpo abaixo de **500 linhas** e **24.000 bytes** (idealmente < 250 linhas).
- Remova explicações básicas e boas práticas genéricas que o agente já domina.
- Priorize instruções acionáveis: árvore de decisão, passos ordenados, comandos exatos e casos de borda específicos do fluxo.

### 4. Aplicar Progressive Disclosure
- **Documentação extensa (`references/`)**: mova tabelas de API, schemas, listas longas de regras e exemplos detalhados para arquivos `.md` dentro de `references/` (sempre **1 nível de profundidade**). Linke cada arquivo no `SKILL.md` explicando brevemente **quando** o agente deve lê-lo.
- **Lógica repetitiva (`scripts/`)**: extraia sequências de comandos longas ou validações repetitivas para scripts executáveis em `scripts/`. No `SKILL.md`, instrua o agente a executar o script com `--help` primeiro como caixa-preta, em vez de ler o código-fonte inteiro.
- **Templates e dados (`resources/`, `examples/`)**: armazene arquivos estáticos ou implementações de referência fora do `SKILL.md`.

### 5. Validar antes de concluir
Execute `wc -l -c` nos arquivos criados/editados e confirme todos os itens abaixo:
- [ ] `name` em kebab-case, <= 64 caracteres, igual ao nome do diretório.
- [ ] `description` em 3ª pessoa, concisa, com palavras-chave e negative trigger explícito.
- [ ] `SKILL.md` < 500 linhas e < 24.000 bytes.
- [ ] `references/` com no máximo 1 nível de profundidade e linkado no `SKILL.md` com critério de leitura.
- [ ] Scripts (se houver) instruídos para uso via `--help` como caixa-preta.
- [ ] Sem conselhos genéricos ou preenchimento desnecessário.
- [ ] Se estiver usando a Antigravity CLI, lembrar o usuário de rodar `/skills reload` para ativar a skill sem reiniciar a sessão.
