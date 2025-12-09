# Arquivo principal do Terraform
# Novos clientes serão adicionados aqui ou via arquivos .tf separados neste diretório
# gerados pelo processo de onboarding.

locals {
  common_tags = {
    managed_by = "terraform"
    source     = "github-actions"
  }
}

