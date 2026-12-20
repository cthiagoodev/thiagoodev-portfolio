---
name: stitch-ui
description: >-
  Consome projetos, telas, DESIGN.md e tokens visuais do Stitch via StitchMCP para
  refatorar a UI Flutter Web em apps/web. Use quando o usuario mencionar Stitch,
  StitchMCP, @stitch:, DESIGN.md ou pedir para aplicar ou ajustar o design pronto
  no frontend. Nao use para arquitetura BLoC/DI/API do Flutter (use frontend),
  backend em services/api (use backend) ou Git (use git).
---

# Stitch UI (`apps/web` — StitchMCP)

Workflow para ler o design já pronto no Stitch via ferramentas **`stitch_StitchMCP`** (sem depender de Node.js ou `stitch` CLI) e aplicá-lo nos temas e widgets Flutter Web em `apps/web`.

## Quando consultar a referência

Leia [references/mcp-tools.md](references/mcp-tools.md) sob demanda quando precisar da lista completa de ferramentas `stitch_StitchMCP` (`project_*`, `canvas_*`, `file_*`, `comment_*`, `conversation_*`) e seus papéis.

## Fluxo de refatoração Stitch → Flutter Web

1. **Localizar projeto e telas**:
   - Se o usuário passou `@stitch:` ou `projects/<id>`, use o `projectId` e os `nodeIds` diretamente.
   - Caso contrário, chame `project_list` e depois `project_get` / `canvas_list` para identificar os cards (telas, variantes e `DESIGN.md`).
2. **Inspecionar tokens e estrutura visual**:
   - Liste arquivos do projeto com `file_list` e leia `DESIGN.md` ou HTML/CSS gerados com `file_get` (ou baixe imagens/assets pontuais com `download_file` / `file_save`).
   - Use `canvas_render` ou `file_render` quando precisar da referência visual fiel do card antes de escrever widgets.
   - Use `project_preview` (inline) ou `project_open` (side-pane) apenas quando o usuário pedir para visualizar o projeto no chat.
3. **Aplicar no Flutter Web (`apps/web`)**:
   - Mapeie cores, tipografia, raios e espaçamentos do `DESIGN.md` para `AppTheme` (`lib/core/theme/app_theme.dart`) mantendo suporte a `ThemeMode.light` e `ThemeMode.dark`.
   - Refatore apenas a camada `presentation/` das features (`widgets/` e `pages/`), preservando `domain/`, `data/`, contratos REST de `services/api`, `Semantics` e responsividade.
4. **Pedir ajustes ao agente do Stitch (se necessário)**:
   - Use `conversation_send_message` para solicitar variações ou correções pontuais no canvas antes de portar para Dart.
   - Para comentários de revisão no canvas, leia com `comment_list_threads`, trate em lote e resolva com `comment_resolve_thread`.
5. **Validar em `apps/web`**:
   - Execute `dart format --output=none --set-exit-if-changed .`, `flutter analyze` e `flutter test` antes de concluir.
