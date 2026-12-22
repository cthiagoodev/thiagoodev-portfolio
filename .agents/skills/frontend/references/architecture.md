# Frontend Architecture (`apps/web` — Flutter Web)

Arquitetura feature-first para o portfólio em **Flutter Web** (**Flutter 3.50** / **Dart 3.14**), migrando os módulos existentes do Astro (`apps/legacy`) sem alterar os contratos do backend (`services/api`).

## Contexto da migração

- `apps/legacy`: preservará o projeto Astro original apenas como referência histórica/visual durante a transição.
- `apps/web`: projeto **Flutter Web** ativo, consumindo os mesmos endpoints REST de `services/api`.

## Stack recomendada

| Camada | Pacote | Papel |
| --- | --- | --- |
| **Cliente HTTP** | `dio` | Requisições REST com `BaseOptions`, timeouts e interceptors de erro/log |
| **Estado** | `flutter_bloc` + `equatable` | BLoCs/Cubits previsíveis com estados imutáveis e separação clara de eventos |
| **DI** | `get_it` | Service locator centralizado (`core/di/injection.dart`) para datasources, repositórios e BLoCs |
| **Roteamento** | `go_router` | Navegação declarativa por URL (`/`, `/blog`, `/blog/:slug`, 404) |
| **Modelos JSON** | `freezed` + `json_serializable` | DTOs imutáveis e parsing seguro (ou `fromJson` manual para modelos simples) |
| **UI e Web** | `google_fonts`, `url_launcher`, `flutter_svg`, `flutter_animate` | Tipografia, links externos, ícones SVG e transições sutis (BlurFade/Dock) |
| **Lint** | `flutter_lints` | Regras oficiais de análise estática (`analysis_options.yaml`) |

## Estrutura Feature-First (`apps/web/lib/`)

```text
apps/web/lib/
├── main.dart
├── app.dart                         # MaterialApp.router + BlocProvider global (ex.: ThemeCubit) + ThemeMode
├── core/
│   ├── config/env.dart              # API_URL via String.fromEnvironment('API_URL')
│   ├── di/injection.dart            # Registro GetIt (registerLazySingleton / registerFactory)
│   ├── network/dio_client.dart      # Instância configurada do Dio + interceptors
│   ├── router/app_router.dart       # Rotas GoRouter (/, /blog, /blog/:slug, errorBuilder)
│   ├── theme/app_theme.dart         # ColorScheme light/dark, tokens e tipografia
│   └── widgets/                     # Componentes compartilhados (navbar/dock, badges, cards)
└── features/
    ├── home/                        # Composição da página inicial
    ├── about/                       # Hero e seção Sobre
    ├── social_contacts/             # Links e contatos sociais
    ├── work_experience/             # Histórico profissional
    ├── education/                   # Formação acadêmica
    ├── skills/                      # Grade/lista de competências
    ├── projects/                    # Cards e listagem de projetos
    ├── talks_events/                # Timeline de palestras e eventos
    ├── blog/                        # Listagem, paginação e leitura de artigos
    └── navigation/                  # Barra/dock flutuante e troca de tema
```

Dentro de cada feature, organize conforme a necessidade:
- `data/`: `*_remote_datasource.dart` (chamadas `Dio`), `*_model.dart` (`fromJson`), `*_repository.dart`.
- `domain/`: entidades puras ou interfaces de repositório quando houver regra de apresentação/transformação relevante.
- `presentation/`: `bloc/` (ou `cubit/`), `*_page.dart` e `widgets/`.

## Acesso a dados (`services/api`)

- **Configuração de ambiente**:
  - Leia `API_URL` com `const String.fromEnvironment('API_URL', defaultValue: 'http://localhost:8080/api')`.
  - Em produção, injete via `--dart-define=API_URL=...` no build ou container.
- **Endpoints consumidos**: `/about`, `/social-contacts`, `/work-experiences`, `/educations`, `/skills`, `/projects`.
- **Fronteira estrita**: nunca implemente regra de negócio, fallback para banco direto ou sincronização do GitHub no frontend.

## Responsividade, Tema e Acessibilidade

- Use `LayoutBuilder` e breakpoints explícitos (mobile, tablet, desktop) evitando overflows horizontais e mantendo leitura confortável (`ConstrainedBox` com largura máxima centralizada).
- Suporte completo a `ThemeMode.light` e `ThemeMode.dark` com alternância persistida ou reativa.
- Garanta `Semantics` em botões/links icônicos, contraste adequado e navegação por teclado na Web.

## Convenções de código Dart

- **Ordem em classes**: declare sempre os campos/parâmetros (`final`) **antes** do construtor.
- **Injeção de dependências (SOLID)**: receba dependências via construtor; evite abstrações desnecessárias ao redor de bibliotecas estáveis (por exemplo, `HttpClient` recebe `Dio` diretamente no construtor).
- **Extensions**: nomeie como `<NomeDescritivo>Extension` em `helpers/<nome_descritivo>_extension.dart` (ex.: `RegisterIfAbsentExtension` em `core/di/helpers/register_if_absent_extension.dart`), usando sufixos descritivos como `*IfAbsent` para operações idempotentes.
- **Imports completos**: use sempre imports de pacote (`package:portfolio_web/...`) em vez de imports relativos (`always_use_package_imports: true`).
- **Response próprio**: `HttpClient` retorna `Response<T>` (`core/network/response.dart`), isolando `dio` dentro de `core/network/`.
- **UseCases**: implemente o método `call()` (callable class) em vez de `execute()`, permitindo invocar a instância diretamente como função (`await _getAboutUseCase()`).
- **DI por feature (`injection/`)**: mantenha o arquivo de registro de cada feature em `features/<feature>/injection/<feature>_injection.dart`.
- **BLoCs/Cubits via `BlocProvider` (escopo global vs local)**: não registre BLoCs/Cubits no `GetIt`; instancie-os no `BlocProvider` injetando seus UseCases via `injection()` (a inferência de tipos do Dart resolve o parâmetro genérico automaticamente, evitando `injection<Tipo>()` explícito). Cubits globais e compartilhados de leitura (dados gerais do portfólio) ficam centralizados no `MultiBlocProvider` em `lib/app.dart` (com `lazy: true` padrão para só carregar sob demanda e compartilhar estado entre rotas). Cubits com estado efêmero/específico de página (detalhes individuais, filtros, formulários, artigos) devem usar `BlocProvider` local na própria página para serem descartados ao sair.
- **Seções da Home sem estado vazio/erro**: em seções da Home (`HomeProjectsSection`, `HomeTalksEventsSection`), evite exibir mensagens de erro ou estado vazio para manter a consistência visual — se não houver itens carregados (`state is! ...Loaded || items.isEmpty`), retorne `SizedBox.shrink()` (incluindo o espaçamento superior no próprio wrapper para não deixar vãos órfãos).
- **Barrel files por módulo**: cada módulo em `lib/features/<feature>/<feature>.dart` e o Design System em `lib/core/widgets/app_widgets.dart` devem expor apenas sua API pública compartilhada via barrel file; módulos externos devem importar somente o barrel file, sem importar arquivos internos de `data/`, `domain/` ou `presentation/`.
- **Componentização de Widgets**: siga `.agents/rules/flutter-widget-design.md` (prefira classes Widget dedicadas com SOLID a métodos `_build...()` para blocos com escopo definido).

## Design System (`lib/core/widgets/`)

Os componentes base seguem o sistema **Warm Analog Notebook** (`AppTheme.dark` e `AppTokens` em `lib/core/theme/`). Prefira esses widgets reutilizáveis e os temas nativos de `AppTheme` (`filledButtonTheme`, `outlinedButtonTheme`, `textButtonTheme`, `iconButtonTheme`, `cardTheme`) em vez de containers estilizados ad-hoc:

- `AppButton` (`app_button.dart`): botão nas variantes `primary`, `secondary` e `ghost` (`AppButtonVariant`) com suporte a ícones e `Semantics`.
- `AppLink` (`app_link.dart`): link editorial monoespaçado sublinhado com suporte a seta externa (`showExternalArrow`) e `Semantics(link: true)`.
- `AppCard` (`app_card.dart`): container matte (`surfaceContainer`, borda `outlineVariant`, raio `AppRadius.md`) com suporte opcional a `onTap`.
- `AppChip` (`app_chip.dart`): badge/tag nos tons `neutral`, `accent` e `muted` (`AppChipTone`) com suporte opcional a ícone e ação.
- `AppSectionHeader` (`app_section_header.dart`): cabeçalho padrão de seção (`// label`, `heading`, `description` opcional e ação `AppLink` opcional).
- `AppBreadcrumb` (`app_breadcrumb.dart`): mapa de rota / trilha de navegação clicável (`AppBreadcrumbItem`).
- `AppPageShell` (`app_page_shell.dart`): estrutura editorial centralizada (`maxWidth: 800`, padding responsivo `< 600 ? 20 : AppSpacing.lg`) com `header`, `breadcrumb`, `child` e `footer`.
- `AppCrossLinkBanner` (`app_cross_link_banner.dart`): faixa de atalho transversal com borda superior, mensagem editorial e ação secundária via `AppButton`.
- `AppEyebrowLabel` (`app_eyebrow_label.dart`): rótulo editorial monoespaçado em destaque (`monoXs` + `accentAmber`, ex.: `// carreira`).
