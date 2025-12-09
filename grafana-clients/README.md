# Grafana Clients GitOps

Solução GitOps para gerenciamento de clientes no Grafana Cloud usando Terraform e GitHub Actions.

## Estrutura do Projeto

- `terraform/`: Código Infrastructure as Code
  - `modules/client-onboarding/`: Módulo reutilizável para criar recursos do cliente
  - `clients/`: (Opcional) Configurações específicas
- `.github/workflows/`: Pipelines de automação
- `scripts/`: Ferramentas de linha de comando
- `docs/`: Documentação detalhada

## Pré-requisitos

- Terraform >= 1.6.0
- GitHub CLI (`gh`)
- Conta no Grafana Cloud (Service Account Token)
- AWS S3 para Backend Terraform

## Instalação Inicial

1. Clone o repositório
2. Configure as variáveis de ambiente (ver `.env.example`)
3. Configure os Secrets no GitHub (ver `ARCHITECTURE.md`)

## Como Usar

Para fazer o onboarding de um novo cliente:

```bash
./scripts/onboard-new-client.sh "Cliente Exemplo" "cliente-exemplo" "ops@exemplo.com" "https://prometheus.exemplo.com"
```

Veja [docs/ONBOARDING.md](docs/ONBOARDING.md) para detalhes.

## Troubleshooting

- Erros de Terraform: Verifique `terraform plan` no GitHub Actions
- Erros de JSON: Execute `./scripts/validate-config.sh`

