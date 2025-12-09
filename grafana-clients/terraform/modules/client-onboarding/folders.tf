resource "grafana_folder" "main" {
  title = var.client_name
  uid   = "${var.client_slug}-main"
}

resource "grafana_folder" "dashboards" {
  title      = "Dashboards"
  uid        = "${var.client_slug}-dashboards"
  parent_uid = grafana_folder.main.uid
}

resource "grafana_folder" "alerts" {
  title      = "Alerts"
  uid        = "${var.client_slug}-alerts"
  parent_uid = grafana_folder.main.uid
}

resource "grafana_folder" "slos" {
  title      = "SLOs"
  uid        = "${var.client_slug}-slos"
  parent_uid = grafana_folder.main.uid
}

