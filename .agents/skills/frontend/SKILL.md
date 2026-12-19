---
name: frontend
description: >-
  Define arquitetura feature-first, stack Flutter Web (Flutter 3.50, Dart 3.14,
  BLoC, GetIt, GoRouter, Dio, flutter_lints), contratos com services/api e
  pipeline de validação para apps/web. Use ao planejar, implementar, refatorar ou
  testar o frontend (incluindo a migração de apps/legacy). Não use para backend
  em services/api (use backend), autonomia geral (use agent-boundaries), Git
  (use git) ou ensino didático (use educator).
---

# Frontend Engineering (`apps/web` — Flutter Web)

Guia técnico da aplicação **Flutter Web** (**Flutter 3.50 / Dart 3.14**) em `apps/web` (substituindo o frontend Astro anterior, que será movido para `apps/legacy` no início da migração).

> **Autonomia**: o agente tem autonomia completa em `apps/web` quando solicitado (consulte a skill `agent-boundaries`).

## Árvore de decisão (Progressive Disclosure)

Leia apenas a referência necessária para a tarefa atual:

```text
Qual é o foco da tarefa?
├── Estrutura feature-first, Design System (core/widgets), BLoC, GetIt, GoRouter, Dio, tema, responsividade ou contratos REST
│   └── Leia references/architecture.md
├── Tokens visuais, DESIGN.md ou telas prontas do Stitch via StitchMCP
│   └── Use a skill stitch-ui (.agents/skills/stitch-ui/SKILL.md)
└── Formatação, flutter analyze, testes unitários/BLoC/widget (bloc_test, mocktail) ou build web
    └── Leia references/testing.md
```

## Regras inegociáveis

1. **Fonte única de dados (`services/api`)**: consuma a API REST exclusivamente via **Dio** (`API_URL` injetada por `--dart-define`); nunca acesse banco diretamente nem duplique lógica de sincronização.
2. **Contratos preservados**: não altere endpoints ou payloads esperados do backend sem aprovação explícita.
3. **Identidade visual e Design System**: preserve o tema escuro (`AppTheme.dark`) e reutilize os componentes base de `lib/core/widgets/` (`AppButton`, `AppLink`, `AppCard`, `AppChip`, `AppSectionHeader`, `AppBreadcrumb`, `AppPageShell`) antes de criar estilizações ad-hoc.
4. **Testes limpos**: mantenha `*_test.dart` com **zero comentários** e blocos AAA separados por linha em branco.

## Comandos de validação

Execute a partir de `apps/web`:

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
flutter build web --release
```
