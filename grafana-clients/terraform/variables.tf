variable "grafana_url" {
  description = "URL da instância do Grafana Cloud"
  type        = string
}

variable "grafana_token" {
  description = "Token de Service Account do Grafana com permissões de Admin"
  type        = string
  sensitive   = true
}

