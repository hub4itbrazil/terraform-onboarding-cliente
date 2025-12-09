# Guia de Onboarding

## Processo de Onboarding

O processo é automatizado via GitHub Actions.

### Passo a Passo

1. **Reunir Informações**:
   - Nome do Cliente
   - Slug (identificador único, sem espaços)
   - Email de alertas
   - URL do Prometheus
   - (Opcional) Webhook do Slack

2. **Executar Onboarding**:
   
   Via Script:
   ```bash
   ./scripts/onboard-new-client.sh \
     "Beta Corp" \
     "beta-corp" \
     "ops@beta.com" \
     "https://prom.beta.com"
   ```

   Via GitHub UI:
   1. Vá para Actions -> "Onboard New Client"
   2. Clique em "Run workflow"
   3. Preencha o formulário

### O que acontece?

1. O workflow cria um arquivo `terraform/client-<slug>.tf`.
2. O Terraform cria:
   - Folder e Subfolders
   - Datasources
   - Dashboards
   - Regras de Alerta e Contact Points
3. O PR/Commit é aplicado automaticamente.

### Checklist

- [ ] URL do Prometheus está acessível?
- [ ] Email de alertas é um grupo ou alias?
- [ ] O slug é único?

