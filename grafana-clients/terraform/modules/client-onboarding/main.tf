terraform {
  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = "~> 3.0"
    }
  }
}

# Datasources
resource "grafana_data_source" "prometheus" {
  type = "prometheus"
  name = "${var.client_slug}-prometheus"
  uid  = "${var.client_slug}-prometheus"
  url  = var.datasource_prometheus_url

  json_data_encoded = jsonencode({
    httpMethod = "POST"
    manageAlerts = true
  })
}

resource "grafana_data_source" "loki" {
  count = var.datasource_loki_url != "" ? 1 : 0

  type = "loki"
  name = "${var.client_slug}-loki"
  uid  = "${var.client_slug}-loki"
  url  = var.datasource_loki_url
}

