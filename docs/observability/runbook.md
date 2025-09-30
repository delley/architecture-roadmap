# Runbook — Serviço Pedido

## SLOs/SLIs
- Latência p95 < 300ms, Taxa de erro < 0.5%, Consumo de eventos > 0

## Dashboards
- Grafana: pedido-overview, kafka-lag, db-performance

## Alertas
- p95 acima do threshold por 15min
- Erro 5xx acima de 1% por 10min
- Kafka consumer lag > N por 10min

## Diagnóstico rápido
1. Verificar alertas ativos
2. Checar latência DB / downstream
3. Conferir deploys recentes (CI/CD)
4. Aumentar réplicas / ajustar HPA (se necessário)

## Rollback/Remediação
- `helm rollback` N versões
- Feature flag OFF para rotas críticas
