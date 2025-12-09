variable "client_name" {
  description = "Nome completo do cliente"
  type        = string
}

variable "client_slug" {
  description = "Identificador único do cliente (slug)"
  type        = string
}

variable "alert_email" {
  description = "Email para envio de alertas"
  type        = string
}

variable "alert_slack_webhook" {
  description = "Webhook do Slack para alertas (opcional)"
  type        = string
  default     = ""
}

variable "datasource_prometheus_url" {
  description = "URL do datasource Prometheus"
  type        = string
}

variable "datasource_loki_url" {
  description = "URL do datasource Loki (opcional)"
  type        = string
  default     = ""
}

variable "enable_advanced_dashboards" {
  description = "Habilitar dashboards avançados (Business Metrics)"
  type        = bool
  default     = false
}

variable "custom_labels" {
  description = "Labels customizadas para os recursos"
  type        = map(string)
  default     = {}
}

