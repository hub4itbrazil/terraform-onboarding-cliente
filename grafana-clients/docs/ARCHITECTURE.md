# Arquitetura da Solução

## Visão Geral

A solução segue o padrão **Monorepo GitOps**. Um único repositório contém a definição de todos os clientes. O Terraform mantém um estado único (backend S3) para garantir consistência.

## Fluxo de Dados

1. **Input**: Script ou UI dispara Workflow.
2. **Processamento**: Workflow gera arquivo `.tf` na raiz do módulo Terraform.
3. **Provisionamento**: `terraform apply` lê todos os arquivos `.tf`, chama o módulo `client-onboarding` e provisiona no Grafana Cloud via API.

## Convenções

- **Nomenclatura de Recursos**: `${client_slug}-${resource_type}`
- **Labels**: Todos os recursos recebem label `client` e `managed_by`.
- **Dashboards**: Gerados via JSON Templates e injetados via Terraform.

## Segredos Necessários

Configure no GitHub Repository Secrets:

| Secret | Descrição |
|--------|-----------|
| `GRAFANA_CLOUD_URL` | URL da instância Grafana |
| `GRAFANA_SERVICE_ACCOUNT_TOKEN` | Token Admin |
| `AWS_ACCESS_KEY_ID` | Para S3 Backend |
| `AWS_SECRET_ACCESS_KEY` | Para S3 Backend |

