---
name: backend
description: >-
  Define arquitetura em camadas, estilo Java 25 e Spring Boot 4, migrations
  Flyway/PostgreSQL 18 e regras de TDD para o serviço backend em services/api.
  Use ao ler, planejar, revisar, testar ou modificar código do backend.
  Não use para frontend em apps/web, regras gerais de autonomia (use agent-boundaries)
  ou explicações didáticas genéricas (use educator).
---

# Backend Engineering (`services/api`)

Guia técnico do serviço backend em **Java 25** e **Spring Boot 4.1+** com Gradle (Kotlin DSL), JPA/Hibernate, Flyway e PostgreSQL 18.

> **Autonomia**: `services/api` segue autonomia exclusiva do desenvolvedor (consulte a skill `agent-boundaries`). Nunca edite arquivos nem execute mutações Git sem pedido explícito e alinhamento prévio.

## Árvore de decisão (Progressive Disclosure)

Leia apenas a referência necessária para a tarefa atual:

```text
Qual é o foco da tarefa?
├── Entidades, camadas, gateways, schedulers, Flyway/PostgreSQL 18 ou NocoDB
│   └── Leia references/architecture.md
├── Java 25, Spring Boot 4, Lombok, Sanitizer, exceções ou nomenclatura
│   └── Leia references/styleguide.md
└── TDD, JUnit 5, Mockito, @WebMvcTest, tags de integração ou JaCoCo
    └── Leia references/testing.md
```

## Regras inegociáveis

1. **Dependências apontam para `domain`**: `presentation` depende apenas de interfaces em `domain.usecases`; nunca injete `Repository` em `@RestController`.
2. **Alinhamento de entidades**: cruze migrations Flyway (`NOT NULL`, tamanhos, constraints) e confirme as regras de validação com o desenvolvedor antes de implementar.
3. **Sem abreviações**: use nomes completos em variáveis, campos, parâmetros e testes (ex.: `aboutRepository`, `workExperience`).
4. **Schema sob controle do Flyway**: `spring.jpa.hibernate.ddl-auto=validate`; colunas array no PostgreSQL devem usar `DEFAULT '{}'`.
5. **Testes limpos**: siga TDD (Red → Green → Refactor) e mantenha `*Test.java` com **zero comentários** e blocos AAA separados por linha em branco.

## Comandos de validação

Execute a partir de `services/api`:

```bash
./gradlew test                # Testes unitários/slice (exclui @Tag("integration")) + relatório XML JaCoCo
./gradlew test -Pintegration  # Inclui testes marcados com @Tag("integration")
```
