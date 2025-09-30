# C4 — Nível 1: Contexto

## Sistema
Breve descrição do sistema "Plataforma de Catálogos e Pedidos".

## Atores
- Consumidor Web/Mobile
- Backoffice
- Sistemas terceiros (Pagamento, Entrega)

## Relações
- Consumidor → API Gateway → Serviços
- Serviços ↔ Mensageria (Kafka/PubSub)
- Serviços ↔ Bancos (Postgres)
