# StitchMCP Tools Reference

Referência das ferramentas do servidor MCP `stitch_StitchMCP` (acessíveis via `call_mcp_tool` ou ferramentas eager `project_open` / `project_preview`).

## Projetos e Navegação

| Ferramenta | Papel |
| :--- | :--- |
| `project_list` | Lista projetos disponíveis na conta Stitch |
| `project_get` | Lê metadados e `design_theme` do projeto |
| `project_create` / `project_update` | Cria ou atualiza título/metadados do projeto |
| `project_delete` | Remove projeto (sempre confirmar com usuário antes) |
| `project_preview` | Renderiza Focus Mode inline no chat (1–8 `node_ids`) |
| `project_open` | Abre o canvas completo ou nós específicos no viewer |
| `project_open_file` | Abre um arquivo específico do projeto no viewer |

## Canvas e Renderização

| Ferramenta | Papel |
| :--- | :--- |
| `canvas_list` / `canvas_show` | Lista cards do canvas com coordenadas e IDs |
| `canvas_render` | Renderiza imagem visual de nós do canvas |
| `canvas_add` / `canvas_set` / `canvas_resize` | Adiciona, posiciona ou redimensiona cards no canvas |
| `canvas_batch_update` | Atualiza múltiplos nós em lote |
| `canvas_remove` / `canvas_undelete` | Remove ou restaura nós do canvas |
| `canvas_punctual_poll` | Acompanha atualizações assíncronas do canvas |

## Arquivos e Assets

| Ferramenta | Papel |
| :--- | :--- |
| `file_list` | Lista arquivos do projeto (`DESIGN.md`, HTML, assets) |
| `file_get` | Lê conteúdo textual de um arquivo do projeto |
| `file_render` | Renderiza preview visual de um arquivo HTML/SVG |
| `file_save` | Salva arquivo pequeno (ex.: `DESIGN.md` ou HTML) em disco |
| `download_file` | Baixa arquivo/asset do projeto Stitch |

## Conversa e Comentários

| Ferramenta | Papel |
| :--- | :--- |
| `conversation_list` / `conversation_list_messages` | Lista conversas e histórico com o agente de design |
| `conversation_send_message` | Envia brief ou pedidos de ajuste ao agente Stitch |
| `comment_list_threads` / `comment_get_thread` / `comment_list` | Lê threads e comentários ancorados no canvas |
| `comment_create_thread` / `comment_create` / `comment_update` | Cria ou atualiza comentários e respostas |
| `comment_reposition_thread` / `comment_resolve_thread` / `comment_delete_thread` / `comment_delete` | Reposiciona, resolve ou remove comentários |
