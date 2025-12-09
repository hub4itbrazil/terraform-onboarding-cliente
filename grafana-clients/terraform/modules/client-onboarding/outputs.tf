output "folder_uid" {
  value = grafana_folder.main.uid
}

output "dashboards_uids" {
  value = {
    application_overview = grafana_dashboard.application_overview.uid
    infrastructure       = grafana_dashboard.infrastructure.uid
    business_metrics     = try(grafana_dashboard.business_metrics[0].uid, null)
  }
}

output "datasource_uid" {
  value = grafana_data_source.prometheus.uid
}

output "alert_rules_uids" {
  value = [for rule in grafana_rule_group.client_alerts.rule : rule.uid]
}
