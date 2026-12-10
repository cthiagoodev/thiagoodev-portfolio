# 🛡️ Guia de Segurança com Aqua Trivy

Este documento explica como interpretar os relatórios gerados pelo workflow [`.github/workflows/security.yml`](../.github/workflows/security.yml) e como evoluir a esteira até o bloqueio automático (*Quality Gate*).

---

## 1. Como ler os relatórios no GitHub Actions

Ao abrir uma execução do workflow **Security Scan (Aqua Trivy)** na aba **Actions**, role até o **Summary** e expanda os 3 blocos `<details>`:

### a) CVEs de Sistema Operacional (OS) vs Dependências (Java / Node)
- **OS Packages (Debian, Alpine, Ubuntu):** São pacotes da imagem base do Docker (ex: `openssl`, `curl`, `zlib`). Geralmente são resolvidos atualizando a tag da imagem base no `Dockerfile` ou rodando `apt-get upgrade` / `apk upgrade`.
- **Dependências da Aplicação (`jar`, `pom.xml`, `package-lock.json`):** São bibliotecas do Spring Boot ou do Astro/Node.js. A correção é feita atualizando a versão da dependência no `build.gradle.kts` ou `package.json`.

### b) Alertas de `misconfig` (IaC)
- Apontam más práticas nos `Dockerfile` ou `docker-compose*.yml` (ex: container rodando como `root`, falta de `HEALTHCHECK`, uso da tag `:latest`).

### c) Alertas de `secrets`
- Detectam tokens, chaves privadas ou senhas expostas diretamente no código-fonte. **Qualquer alerta aqui deve ser tratado com prioridade máxima** (revogar a chave imediatamente e mover para GitHub Secrets / `.env`).

---

## 2. Roadmap de Evolução em 3 Estágios

### Estágio 1 — Auditoria e Observação (Estado Atual)
- `exit-code: '0'` em todos os scans.
- O workflow roda em `push` (`main`), `pull_request` e `workflow_dispatch` sem quebrar o deploy.
- **Objetivo:** Mapear o estado atual das imagens e dependências, e documentar eventuais falsos positivos no `.trivyignore.yaml`.

### Estágio 2 — Hardening e Atualização
- Corrigir alertas de `misconfig` nos `Dockerfile` (ex: usuário não-root, imagens base menores/distroless).
- Atualizar dependências `HIGH` e `CRITICAL` no `services/api` e `apps/web`.

### Estágio 3 — Quality Gate Bloqueante
- Alterar `exit-code: '0'` para `exit-code: '1'` no `.github/workflows/security.yml`.
- Integrar o job `security-scan` como `needs:` antes do job `deploy` no `.github/workflows/deploy.yml`, garantindo que nenhuma imagem com vulnerabilidade `HIGH` ou `CRITICAL` corrigível chegue na VPS Contabo.
