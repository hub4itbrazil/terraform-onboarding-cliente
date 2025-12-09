resource "grafana_dashboard" "application_overview" {
  folder = grafana_folder.dashboards.uid
  config_json = templatefile("${path.module}/templates/dashboards/application-overview.json", {
    client_name    = var.client_name
    datasource_uid = grafana_data_source.prometheus.uid
  })
}

resource "grafana_dashboard" "infrastructure" {
  folder = grafana_folder.dashboards.uid
  config_json = templatefile("${path.module}/templates/dashboards/infrastructure.json", {
    client_name    = var.client_name
    datasource_uid = grafana_data_source.prometheus.uid
  })
}

resource "grafana_dashboard" "business_metrics" {
  count  = var.enable_advanced_dashboards ? 1 : 0
  folder = grafana_folder.dashboards.uid
  config_json = templatefile("${path.module}/templates/dashboards/business-metrics.json", {
    client_name    = var.client_name
    datasource_uid = grafana_data_source.prometheus.uid
  })
}

