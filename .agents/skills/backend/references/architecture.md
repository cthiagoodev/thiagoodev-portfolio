# Backend Architecture (`services/api`)

O backend vive em `services/api` e segue Clean Architecture pragmática em camadas com **Java 25** e **Spring Boot 4.1+**, usando Gradle (Kotlin DSL).

## Visão geral da stack

- **REST API (`presentation/controllers`)**: `spring-boot-starter-webmvc`.
- **Persistência e Migrations (`domain/repositories`, `db/migration`)**: `spring-boot-starter-data-jpa` (Hibernate/JPA), HikariCP e `spring-boot-starter-flyway` com PostgreSQL 18.
- **Sincronização em segundo plano (`infrastructure/github`, `presentation/scheduler`)**: `@Scheduled` (`SyncProjectsScheduler`) e cliente HTTP moderno com Spring `RestClient`.
- **Qualidade e Cobertura**: JaCoCo (relatório XML automático após `test`) e SonarQube (`sonar.projectKey = thiagoodev-portfolio-api`).

## Estrutura real de pacotes

```text
services/api/
├── build.gradle.kts
├── settings.gradle.kts
├── docker-compose.dev.yaml
├── docker-compose.prod.yaml
└── src/
    ├── main/
    │   ├── java/br/com/thiagoodev/api/
    │   │   ├── ApiApplication.java
    │   │   ├── domain/
    │   │   │   ├── entities/        # About, Education, Project, Skill, SocialContact, WorkExperience
    │   │   │   ├── exceptions/      # DomainValidationException, ResourceNotFoundException
    │   │   │   ├── gateways/        # Contratos de integração externa (ProjectsGateway)
    │   │   │   ├── repositories/    # Interfaces JpaRepository<Entity, UUID>
    │   │   │   ├── usecases/        # Contratos de casos de uso
    │   │   │   └── utils/           # Utilitários puros (Sanitizer)
    │   │   ├── application/
    │   │   │   └── usecases/        # Implementações @Service (*UseCaseImpl)
    │   │   ├── infrastructure/
    │   │   │   ├── config/          # RestClientConfig, SchedulingConfig, WebConfig
    │   │   │   └── github/          # GitHubProjectClient, GitHubProjectMapper, GitHubRepositoryResponse
    │   │   └── presentation/
    │   │       ├── controllers/     # @RestController (*Controller)
    │   │       ├── exception/       # @RestControllerAdvice (GlobalExceptionHandler)
    │   │       └── scheduler/       # SyncProjectsScheduler
    │   └── resources/
    │       ├── application.properties
    │       └── db/migration/        # Migrations Flyway (V1__*.sql ... V7__*.sql)
    └── test/
        └── java/br/com/thiagoodev/api/   # Espelho dos pacotes de produção
```

## O que o Spring Boot 4 resolve nativamente (não reinventar)

- Sem camada manual de wiring: o container IoC conecta `@Repository` → `@Service` → `@RestController` via construtor.
- Sem roteador manual: rotas declaradas com `@RestController`, `@RequestMapping` e `@GetMapping` / `@PostMapping`.
- Sem gerenciamento manual de pool: HikariCP gerencia conexões via `spring.datasource.*`.
- Sem helpers manuais de resposta JSON ou `switch` de erro por endpoint: WebMVC + Jackson serializam entidades/records e `GlobalExceptionHandler` (`@RestControllerAdvice`) traduz exceções globalmente.

## Direção de dependências e camadas

```text
Presentation (Controllers / Scheduler) → Domain (UseCases) ← Application (*UseCaseImpl)
Application (*UseCaseImpl) → Domain (Entities, Repositories, Gateways, Exceptions)
Infrastructure (GitHubClient, Config) → Domain (Gateways, Entities)
```

### 1. Domínio (`domain`)
- **Entidades ricas + JPA**: classes em `domain.entities` unem regras de domínio e mapeamento Jakarta Persistence (`@Entity`, `@Table`, `@Column`).
- **Construtores e invariantes**: além do construtor `protected Entity() {}` exigido pelo JPA, o construtor de domínio higieniza strings com `Sanitizer.sanitize(...)`, inicializa coleções defensivamente (`new ArrayList<>()`, nunca `null`), define timestamps padrão quando ausentes e chama `validate()`, lançando `DomainValidationException` em violações.
- **Alinhamento obrigatório com migrations**: nunca decida ou assuma validações de entidade por conta própria. Cruze as migrations Flyway (`NOT NULL`, tamanhos, constraints), sugira as validações e confirme explicitamente com o desenvolvedor antes de implementar.
- **Relacionamentos N:N**: tabelas associativas como `projects_skills` não viram entidade própria; são mapeadas na entidade agregadora (`Project` com `@ManyToMany` e `@JoinTable(name = "projects_skills")`), expondo métodos como `addSkill` e `removeSkill`.
- **Exceções**: `DomainValidationException` (HTTP 400) e `ResourceNotFoundException` (HTTP 404).

### 2. Aplicação (`application`)
- Classes `@Service` em `application.usecases` implementando as interfaces de `domain.usecases`.
- Injeção exclusiva por construtor com campos `private final` e nomes completos sem abreviações.

### 3. Infraestrutura (`infrastructure`)
- Clientes HTTP externos (`GitHubProjectClient` com `RestClient` implementando `ProjectsGateway`), mappers (`GitHubProjectMapper`), DTOs de resposta (`GitHubRepositoryResponse`) e configurações Spring (`RestClientConfig`, `SchedulingConfig`, `WebConfig`).

### 4. Apresentação (`presentation`)
- **Controllers**: dependem apenas das interfaces em `domain.usecases`, delegam para `useCase.execute(...)` e retornam `ResponseEntity` sem blocos `try/catch`.
- **GlobalExceptionHandler**: mapeia `ResourceNotFoundException` → `404`, `DomainValidationException` / `MethodArgumentNotValidException` → `400`, e `Exception` → `500`.
- **Schedulers**: `SyncProjectsScheduler` dispara sincronizações periódicas delegando ao caso de uso.

## Flyway & PostgreSQL 18

- **Migrations** em `src/main/resources/db/migration/` (`V1__create_about_table.sql` até `V7__create_projects_skills_table.sql`).
- **Validação de schema**: `spring.jpa.hibernate.ddl-auto=validate` garante que entidades JPA correspondem exatamente às migrations.
- **Arrays no PostgreSQL**: colunas array (`VARCHAR(255)[]`, `TEXT[]`) devem declarar `DEFAULT '{}'` para evitar `NULL` no Hibernate (`@JdbcTypeCode(SqlTypes.ARRAY)`) e proteger consumidores JSON (ex.: `.map()` no frontend).
- **Volume PostgreSQL 18**: nos arquivos `docker-compose.*.yaml`, montar o volume em `/var/lib/postgresql` (nunca em `/var/lib/postgresql/data`).

## Interface administrativa (NocoDB)

A API expõe endpoints públicos de leitura (`GET`) e sincronização de projetos do GitHub (`POST /api/projects/sync` e `SyncProjectsScheduler`). O gerenciamento administrativo dos dados é feito via **NocoDB**:
- `noco-db` roda em `${NOCO_PORT}:8080` (padrão `8081`), aguardando `api-db` ficar saudável.
- `NC_DB` fica omitido propositalmente para isolar metadados do NocoDB em SQLite (`noco_data:/usr/app/data`), mantendo o PostgreSQL sob controle exclusivo do Flyway.
- `NC_ALLOW_LOCAL_EXTERNAL_DBS: "true"` libera conexão ao `api-db:5432` na rede Docker com **Allow Data Edit** habilitado e **Allow Schema Edit** desabilitado.
