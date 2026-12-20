# Backend Testing (`services/api`)

Todo código em `services/api` segue **TDD** e testes unitários/slice rápidos e isolados.

## Ciclo TDD: Red → Green → Refactor

1. **RED**: escreva o teste primeiro definindo o comportamento esperado e confirme a falha com `./gradlew test`.
2. **GREEN**: escreva a implementação mínima para o teste passar.
3. **REFACTOR**: melhore legibilidade e design mantendo a suíte verde.

## Padrão AAA e regra de zero comentários

- **Zero comentários em `*Test.java`**: nunca adicione `// Arrange`, `// Act`, `// Assert`, `// Given / When / Then` ou qualquer outro comentário.
- Separe os três blocos exclusivamente com **uma linha em branco**:
  1. **Arrange**: fixtures, estado inicial e stubs Mockito (`when(...).thenReturn(...)`).
  2. **Act**: chamada única ao construtor, método, caso de uso ou requisição `MockMvc`.
  3. **Assert**: verificações (`assertNotNull`, `assertEquals`, `assertThrows`, `verify(...)`, `jsonPath(...)`).

## Nomenclatura de testes

Use nomes descritivos, sem abreviações e focados no comportamento observável (nunca `test1()`, `validate()`, etc.). Escolha um padrão consistente por suíte:

- `should<ExpectedBehavior>_when<Condition>`: ex. `shouldThrowDomainValidationException_whenNameIsBlank()`
- `given<InitialState>_when<Action>_then<ExpectedResult>`: ex. `givenEmptyRepository_whenExecutingGetAbout_thenThrowResourceNotFoundException()`
- `<methodName>_<stateOrCondition>_should<ExpectedBehavior>`: ex. `addSkill_withDuplicateLabel_shouldIgnoreDuplicate()`

## Estratégia por camada

1. **Domínio (`domain/entities/*Test.java`, `domain/utils/*Test.java`)**: JUnit 5 puro, sem Spring e sem mocks.
2. **Aplicação (`application/usecases/*Test.java`)**: JUnit 5 + Mockito (`@ExtendWith(MockitoExtension.class)`), `@Mock` e `@InjectMocks`.
3. **Infraestrutura (`infrastructure/github/*Test.java`)**: testes unitários isolados para clients (`RestClient`) e mappers.
4. **Apresentação (`presentation/controllers/*Test.java`, `presentation/exception/*Test.java`, `presentation/scheduler/*Test.java`)**: `@WebMvcTest` com `MockMvc` e `@MockitoBean` (ou `MockMvcBuilders.standaloneSetup` com `GlobalExceptionHandler`), verificando status HTTP, headers e `jsonPath`.
5. **Repositórios (`domain/repositories`)**: interfaces padrão do Spring Data JPA não exigem testes unitários salvo `@Query` ou specifications customizadas.

## Execução, tags de integração e cobertura (JaCoCo)

Configuração real em `services/api/build.gradle.kts`:
- Por padrão, `./gradlew test` **exclui** testes marcados com `@Tag("integration")` e gera automaticamente o relatório XML do JaCoCo (`jacocoTestReport`).
- Para incluir testes de integração: `./gradlew test -Pintegration`.
- Mantenha testes 100% determinísticos (sem `Thread.sleep`, chamadas de rede reais ou estado estático mutável) e nunca enfraqueça ou remova testes válidos para passar a suíte.
