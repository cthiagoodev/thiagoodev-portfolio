# Frontend Testing and Validation (`apps/web` — Flutter Web)

Inspecione `apps/web/pubspec.yaml` antes de adicionar pacotes ou rodar comandos. Nunca suprima avisos ou erros apenas para passar a validação.

## Pipeline obrigatório antes de concluir

Execute a partir de `apps/web`:

```bash
flutter pub get                                    # Apenas quando pubspec.yaml mudar
dart format --output=none --set-exit-if-changed .  # Formatação Dart
flutter analyze                                    # Análise estática
flutter test                                       # Testes unitários e de widget
flutter build web --release                        # Build de produção Web
```

Ao final, revise o `git diff` antes de considerar a tarefa concluída.

## Estratégia de testes

1. **Testes unitários (`test/features/**/data/*_test.dart`, `test/core/**/*_test.dart`)**:
   - Valide parsing `fromJson`, mapeamento de erros HTTP e repositórios com `Dio`.
   - Use `mocktail` (ou `http_mock_adapter`) para simular respostas do `Dio`; nunca faça chamadas HTTP reais.
2. **Testes de BLoC/Cubit (`test/features/**/presentation/bloc/*_test.dart`)**:
   - Use `bloc_test` + `mocktail` para verificar sequências de estados emitidos para cada evento/ação, incluindo cenários de erro.
3. **Testes de widget (`test/features/**/presentation/**/*_test.dart`)**:
   - Use `WidgetTester` com `BlocProvider.value` / `MultiBlocProvider` (e BLoCs/Cubits mockados via `mocktail` quando necessário) para validar renderização, alternância de tema e layouts responsivos (`tester.view.physicalSize`).

## Legibilidade e regra de zero comentários

- **Zero comentários em `*_test.dart`**: não adicione `// Arrange`, `// Act`, `// Assert` ou explicações inline.
- Separe preparação (Arrange), execução (Act) e asserções (Assert) exclusivamente com **linhas em branco**.
- Use nomes descritivos (`testWidgets` / `test` / `group`) focados em um único comportamento observável por caso e mantenha os testes 100% determinísticos.
