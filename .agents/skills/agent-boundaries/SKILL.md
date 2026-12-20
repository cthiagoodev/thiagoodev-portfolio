---
name: agent-boundaries
description: >-
  Define limites de autonomia do agente entre backend e frontend, regras de
  revisão prévia e fronteiras de atuação no monorepo. Ative antes de criar,
  editar, remover arquivos ou executar comandos Git em apps/ ou services/.
  Não use para convenções de linguagem/framework, arquitetura técnica ou
  explicações didáticas (use frontend, backend ou educator).
---

# Agent Boundaries

Diretrizes agnósticas a tecnologia que definem o grau de autonomia do agente em cada área do monorepo.

## Árvore de decisão por área

```text
Onde está o alvo da tarefa?
├── services/ (Backend — autonomia do desenvolvedor)
│   └── Apenas inspecionar, revisar, explicar e propor; nunca editar ou commitar sem pedido explícito e revisão prévia.
├── apps/ (Frontend — autonomia total do agente)
│   └── Pode implementar, refatorar, polir, validar e commitar/enviar alterações quando solicitado.
└── Raiz / configurações compartilhadas
    └── Seguir instruções explícitas do usuário; não alterar contratos entre áreas sem aprovação.
```

## Backend (`services/`) — Autonomia do desenvolvedor

O backend tem propósito educacional e pertence ao proprietário do repositório.

- **Proibição de escrita autônoma**: nunca crie, modifique ou remova arquivos em `services/` por conta própria.
- **Comandos Git bloqueados**: nunca faça commit, push ou qualquer mutação Git em `services/` de forma autônoma.
- **Escopo permitido**: inspecionar código, explicar funcionamento, revisar implementações, identificar bugs, sugerir refatorações e propor código ou testes para revisão.
- **Alterações sob demanda**: só escreva ou refatore arquivos em `services/` após pedido explícito, apresentação prévia da proposta e alinhamento com o desenvolvedor.
- **Sem suposições de domínio**: nunca decida ou assuma regras de negócio, validações ou mudanças arquiteturais sem confirmação explícita.

## Frontend (`apps/`) — Autonomia total do agente

O agente tem autonomia completa para implementar, refatorar e manter o frontend quando solicitado.

- **Entrega ágil**: pode editar arquivos, validar builds/testes e realizar commit/push das alterações em `apps/` dentro do fluxo solicitado.
- **Preservação visual**: mantenha a identidade visual existente e prefira mudanças incrementais.
- **Fronteira de responsabilidade**:
  - Não implemente lógica de backend no frontend.
  - Não altere contratos de API sem aprovação explícita.
  - Não consulte fontes externas diretamente nem duplique rotinas de sincronização do backend.

## Fronteiras gerais de código

- **Código limpo**: não adicione comentários desnecessários ou explicações óbvias; escreva código autoexplicativo e documente apenas quando solicitado.
- **Isolamento arquitetural**: não altere limites de sistema, propriedade de persistência ou contratos entre serviços sem instrução explícita.
