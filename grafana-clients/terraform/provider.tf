terraform {
  required_version = ">= 1.6.0"
  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = "~> 3.0"
    }
  }
  backend "s3" {
    # Configuração via backend-config ou variáveis de ambiente
    # key será passada dinamicamente ou fixa
    key = "terraform.tfstate"
  }
}

provider "grafana" {
  url  = var.grafana_url
  auth = var.grafana_token
}

