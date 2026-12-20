---
name: git
description: >-
  Define o fluxo de Git, formato de mensagens de commit ([escopo] Ação executada)
  e permissões de commit/push por área no monorepo. Use antes de rodar comandos
  Git ou redigir mensagens de commit. Não use para implementar código em apps/ ou
  services/, nem para regras gerais de edição fora de Git (use agent-boundaries,
  frontend ou backend).
---

# Git Workflow (`portfolio`)

Regras de operação Git e padronização de commits para o monorepo.

## Árvore de decisão (comandos mutantes: `commit`, `push`, `reset`, `rebase`)

```text
Qual área foi alterada?
├── apps/web (Frontend)
│   └── Autonomia para commitar e fazer push em main quando solicitado -> escopo [portfolio-web]
├── services/ (Backend)
│   └── BLOQUEADO autonomamente (ver agent-boundaries): exige pedido explícito + revisão prévia -> escopo [api]
└── Raiz, .agents/ ou infra global (ex.: docker-compose)
    └── Seguir instrução explícita do usuário -> escopo [repo]
```

## Padrão obrigatório de mensagem de commit

Formato em **linha única** (sem corpo extenso):

```text
[escopo] Ação executada
```

### Escopos válidos
- `[portfolio-web]`: alterações em `apps/web`.
- `[api]`: alterações em `services/api`.
- `[repo]`: alterações na raiz do monorepo, orquestração global ou `.agents/`.

### Exemplos
- `[portfolio-web] Cria arquivo Dockerfile`
- `[portfolio-web] Configura porta do preview`
- `[api] Cria entidade Project e testes de unidade`
- `[repo] Atualiza documentação de arquitetura`
