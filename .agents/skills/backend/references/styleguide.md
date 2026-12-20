# Backend Java 25 & Spring Boot 4 Styleguide

Convenções de estilo, idioma moderno e boas práticas adotadas em `services/api`.

## 1. Formatação e Java 25

- **Indentação**: 4 espaços por nível.
- **Recursos modernos**:
  - Use `record` para DTOs imutáveis e respostas externas (ex.: `GitHubRepositoryResponse`).
  - Use *Pattern Matching* em `instanceof` e `switch` expressions quando apropriado.
  - Use `var` apenas quando o tipo estiver imediatamente evidente no lado direito.
  - Prefira `List.of()`, `Set.of()`, `Map.of()` para coleções imutáveis e `new ArrayList<>()` para coleções mutáveis controladas em entidades.

## 2. Nomenclatura

- **Pacotes**: sempre minúsculos, sem underscores (`br.com.thiagoodev.api.domain.entities`).
- **Classes e Records**: `PascalCase` substantivo (`About`, `SocialContact`, `AboutController`).
- **Interfaces de Casos de Uso**: `PascalCase` descrevendo a ação (`GetAboutUseCase`, `SyncProjectsUseCase`).
- **Implementações de Casos de Uso**: sufixo `Impl` (`GetAboutUseCaseImpl`).
- **Controllers**: sufixo `Controller` (`AboutController`).
- **Métodos e Variáveis**: `camelCase`.
- **Constantes**: `UPPER_SNAKE_CASE`.
- **Proibido abreviar**: use sempre nomes completos em variáveis, atributos, parâmetros e testes (`aboutRepository`, `workExperience`, `education`, `databaseException` — nunca `aboutRepo`, `workExp`, `edu`, `dbEx`).

## 3. Injeção de dependências e Lombok

- **Apenas Constructor Injection**: nunca use `@Autowired` em atributos. Declare dependências como `private final` e injete pelo construtor (explícito ou via `@RequiredArgsConstructor`).
- **Lombok permitido**: `@Getter`, `@RequiredArgsConstructor`, `@AllArgsConstructor`, `@NoArgsConstructor(access = AccessLevel.PROTECTED)`, `@Builder`.
- **Proibido em `@Entity`**: nunca use `@Data`, `@EqualsAndHashCode` ou `@ToString` irrestrito em entidades JPA (quebra lazy loading, pode causar loops bidirecionais e invalida o contrato antes/depois da persistência).

## 4. Entidades de domínio e `Sanitizer`

1. Construtor protegido para o JPA: `protected Entity() {}`.
2. Higienização centralizada no construtor de domínio via `Sanitizer.sanitize(...)` (`domain.utils.Sanitizer`), que converte `null` em `""` e aplica `.trim()`. Classes utilitárias puras devem ser `public final class` com construtor `private`.
3. Inicialização defensiva de coleções (`new ArrayList<>()`) e timestamps padrão (`LocalDateTime.now()` se nulos).
4. Validação explícita ao final do construtor com `this.validate()`, lançando `DomainValidationException` em violações.
5. Métodos de domínio encapsulam alterações em coleções (ex.: `addSkill`, `removeSkill`).

## 5. Fluxo limpo, `Optional` e exceções

- **Guard clauses / Early return**: valide pré-condições no topo do método para evitar `if/else` aninhados.
- **`Optional<T>`**: retorne em buscas de repositório que podem não achar registro e consuma com `.orElseThrow(() -> new ResourceNotFoundException(...))` no caso de uso. Nunca use `Optional` como parâmetro de método ou campo de entidade.
- **Exceções de domínio**: `DomainValidationException` e `ResourceNotFoundException` estendem `RuntimeException`.
- **Controllers sem `try/catch`**: delegam ao caso de uso e deixam o `GlobalExceptionHandler` (`@RestControllerAdvice`) mapear os erros HTTP.

## 6. Comentários

- Não adicione comentários explicativos óbvios nem mantenha código comentado.
- Em testes (`*Test.java`), a regra é **zero comentários** (ver [testing.md](testing.md)).
