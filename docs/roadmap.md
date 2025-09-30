# docs/roadmap.md

> **Roadmap de 16 semanas para o papel de Arquiteto de Software**
>
> Capstone: **Plataforma de Catálogos e Pedidos** (microservices + event-driven + APIs REST + OAuth2/OIDC). Infra em GCP (GKE/Cloud Run), Kafka ou Pub/Sub, Postgres gerenciado, Terraform, CI/CD GitHub Actions, Observabilidade (OTel + Prometheus + Grafana), Segurança (OWASP, IAM, Zero Trust), Padrões Corporativos e Governança.

---

## 📦 Visão Geral
- **Domínios**: Catálogo, Pedido, Pagamento, Entrega (bounded contexts)
- **Arquitetura**: Microservices + Event-Driven + Hexagonal/Screaming + (opcional CQRS em Pedido)
- **Qualidade**: Desempenho, Escalabilidade, Segurança, Manutenibilidade, Observabilidade, Custos
- **Entregáveis macro**: C4 (N1-N3), ADRs, contratos (OpenAPI/Protobuf), pipelines, SLO/SLI, RBAC/IAM, plano de migração, runbooks SRE, matriz de ameaças, handbook de padrões

---

## 🗂️ Estrutura sugerida de diretórios
```
/docs/
  /architecture/c4/
  /architecture/adrs/
  /governance/
  /integration/
  /observability/
  /security/
  /modernization/
  /executive/
/contracts/openapi/
/contracts/events/
/infra/terraform/
/deploy/(helm|kustomize)/
/services/<serviço>/
/policies/opa/
/sre/
/finops/
```

---

## ✅ Checklists Semanais
Use as seções abaixo como **to-dos do repositório** (GitHub marca "[ ]" e "[x]").

### Semana 1 — Fundamentos & C4
- [ ] Revisar atributos de qualidade e táticas (cache, sharding, bulkheads, idempotência, backpressure)
- [ ] Criar **C4 Nível 1 (Contexto)** do capstone
- [ ] Criar **C4 Nível 2 (Containers)** (serviços, DBs, mensageria, gateway, CI/CD)
- [ ] ADR-0001: Microservices vs. Modular Monolith
- [ ] ADR-0002: Kafka vs. Pub/Sub

**Entregáveis**
- [ ] `/docs/architecture/c4/context.md`
- [ ] `/docs/architecture/c4/containers.md`
- [ ] `/docs/architecture/adrs/0001-architecture-style.md`
- [ ] `/docs/architecture/adrs/0002-messaging-platform.md`

---

### Semana 2 — DDD & Hexagonal/Screaming
- [ ] Mapear bounded contexts e **Context Map**
- [ ] Modelagem tática (Aggregates, Entities, VOs) em Catálogo e Pedido
- [ ] Portas/Adaptadores por serviço (HTTP, DB, Kafka)
- [ ] ADR-0003: CQRS para Pedido — adotar ou não

**Entregáveis**
- [ ] `/docs/domain/context-map.md`
- [ ] `/services/<serviço>/domain/*.go` (hexagonal)
- [ ] `/docs/architecture/adrs/0003-cqrs.md`

---

### Semana 3 — Contratos (APIs & Eventos)
- [ ] **OpenAPI** por serviço (incluindo erros padronizados)
- [ ] Definir **eventos** (PedidoCriado, PagamentoAprovado, etc.) com versionamento
- [ ] Políticas de compatibilidade (backward/forward) e schema registry

**Entregáveis**
- [ ] `/contracts/openapi/*.yaml`
- [ ] `/contracts/events/*.proto` (ou JSON Schema)
- [ ] `/docs/integration/versioning.md`

---

### Semana 4 — Cloud Foundation (GCP) & IaC (Terraform)
- [ ] Layout de projetos/ambientes (prod/stage/dev) e redes (VPC, sub-redes)
- [ ] IAM (service accounts, papéis mínimos), buckets, secrets/KMS
- [ ] ADR-0004: Cloud Run vs. GKE

**Entregáveis**
- [ ] `/infra/terraform/main.tf` (+ módulos)
- [ ] `/docs/cloud/foundation.md`
- [ ] `/docs/architecture/adrs/0004-runtime-platform.md`

---

### Semana 5 — CI/CD & Supply Chain Security (GitHub Actions)
- [ ] `.github/workflows/ci.yml` com jobs: test → build → scan → deploy
- [ ] Linters (golangci-lint), testes com coverage, quality gate
- [ ] SCA/Container scan (Trivy/Grype), SBOM (Syft) e assinatura (Cosign)

**Entregáveis**
- [ ] `/.github/workflows/ci.yml`
- [ ] `/docs/devsecops/supply-chain.md`

---

### Semana 6 — Contêineres & Deploy
- [ ] Dockerfiles multi-stage com base mínima (distroless/ubi-minimal)
- [ ] Helm Charts ou Kustomize por serviço
- [ ] Estratégia de rollout (Blue/Green/Canary) + HPA

**Entregáveis**
- [ ] `/deploy/helm/*` ou `/deploy/kustomize/*`
- [ ] `/docs/deploy/strategies.md`

---

### Semana 7 — Observabilidade (Logs/Traces/Métricas)
- [ ] Instrumentação **OpenTelemetry** (HTTP/gRPC/Kafka)
- [ ] Expor métricas Prometheus + dashboards Grafana
- [ ] Logs estruturados (JSON) correlacionados com trace_id

**Entregáveis**
- [ ] `/observability/otel/` (código/boilerplates)
- [ ] `/observability/grafana/*.json` (dashboards)
- [ ] `/docs/observability/runbook.md`

---

### Semana 8 — Eventos & Resiliência
- [ ] **Outbox** + publicador assíncrono
- [ ] **Idempotência** por chave de negócio
- [ ] **DLQ** + política de reprocessamento

**Entregáveis**
- [ ] Implementações nos serviços de Pedido/Pagamento
- [ ] `/docs/integration/reliability-patterns.md`

---

### Semana 9 — Segurança Aplicada (OWASP/IAM/OAuth2/OIDC)
- [ ] Autenticação OIDC (Keycloak/Auth0/Cloud IAP)
- [ ] Autorização RBAC/ABAC por escopos/roles
- [ ] Gestão de secrets (KMS), TLS end-to-end, security headers

**Entregáveis**
- [ ] `/docs/security/threat-model.md`
- [ ] `/docs/security/controls.md`
- [ ] Middlewares de auth nos serviços

---

### Semana 10 — Zero Trust, Policies & Compliance
- [ ] Policies as code (**OPA/Gatekeeper**)
- [ ] NetworkPolicies e (opcional) service mesh mTLS
- [ ] Mapa de dados sensíveis + LGPD (retenção, masking)

**Entregáveis**
- [ ] `/policies/opa/*.rego`
- [ ] `/docs/security/data-governance.md`

---

### Semana 11 — SRE: SLI/SLO, Capacidade, HA/DR
- [ ] Definir SLIs: latência p95, taxa de erro, sucesso de consumo em tópicos
- [ ] SLOs por serviço (ex.: 99,9%/30 dias) + error budget
- [ ] Testes de carga (k6/Vegeta) e (opcional) chaos testing

**Entregáveis**
- [ ] `/sre/slos.yaml`
- [ ] `/sre/reports/` (resultados de carga)
- [ ] `/sre/chaos/experiments.md`

---

### Semana 12 — Custos & FinOps
- [ ] Tags/labels de custo por serviço/ambiente
- [ ] Otimizações: tamanho de imagem, autoscaling, storage class/TTL, cold-start
- [ ] Relatório mensal de custo + recomendações

**Entregáveis**
- [ ] `/finops/cost-allocation.md`
- [ ] `/finops/optimizations.md`

---

### Semana 13 — Migração de Legado
- [ ] Inventário de sistemas + riscos + dependências
- [ ] Estratégia por “fatias” (Strangler Fig, ACL, lift-and-shift vs refactor)
- [ ] Ensaio de cutover e rollback

**Entregáveis**
- [ ] `/modernization/assessment.md`
- [ ] `/modernization/plan.md`

---

### Semana 14 — Governança & Padrões Corporativos
- [ ] Handbook de padrões: nomenclatura, stack, observabilidade, segurança, eventos
- [ ] Processo de ARB (Architecture Review Board) + RACI
- [ ] Template de RFC/ADR

**Entregáveis**
- [ ] `/docs/governance/architecture-handbook.md`
- [ ] `/docs/governance/rfc-template.md`

---

### Semana 15 — Auditoria & Segurança Operacional
- [ ] Trilha de auditoria (admin/IAM/config)
- [ ] Alertas de ameaça (anomalias, DDoS, picos de erro)
- [ ] Playbooks de resposta a incidentes

**Entregáveis**
- [ ] `/security/playbooks/*.md`
- [ ] Regras de alerta no stack de observabilidade

---

### Semana 16 — Fechamento & Apresentação Executiva
- [ ] Demo ponta-a-ponta (pedido→eventos→pagamento→entrega)
- [ ] Postmortem simulado (queda de serviço, downstream lento)
- [ ] Relatório executivo (trade-offs, riscos, custos, roadmap 6–12 meses)
- [ ] Checklist de NFRs atendidos

**Entregáveis**
- [ ] `/docs/executive/summary.pdf`
- [ ] `/docs/postmortems/pm-001.md`
- [ ] `/docs/quality/nfr-checklist.md`
