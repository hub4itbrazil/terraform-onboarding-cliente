resource "grafana_contact_point" "main" {
  name = "${var.client_slug}-contact-point"

  email {
    addresses = [var.alert_email]
  }

  dynamic "slack" {
    for_each = var.alert_slack_webhook != "" ? [1] : []
    content {
      url = var.alert_slack_webhook
    }
  }
}

resource "grafana_rule_group" "client_alerts" {
  name             = "Client Alerts"
  folder_uid       = grafana_folder.alerts.uid
  interval_seconds = 300
  org_id           = 1

  rule {
    name           = "High CPU Usage"
    for            = "5m"
    condition      = "C"
    no_data_state  = "OK"
    exec_err_state = "Alerting"
    annotations = {
      summary = "High CPU usage on ${var.client_name}"
    }
    labels = merge(var.custom_labels, {
      severity = "critical"
      client   = var.client_slug
    })

    data {
      ref_id = "A"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = grafana_data_source.prometheus.uid
      model = jsonencode({
        expr = "100 - (avg by (instance) (rate(node_cpu_seconds_total{mode='idle'}[5m])) * 100)"
        refId = "A"
      })
    }
    
    data {
      ref_id = "B"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = "__expr__"
      model = jsonencode({
        expression = "A"
        reducer    = "mean"
        type       = "reduce"
        refId      = "B"
      })
    }

    data {
      ref_id = "C"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = "__expr__"
      model = jsonencode({
        expression = "$B > 80"
        type       = "math"
        refId      = "C"
      })
    }
  }

  rule {
    name           = "High Memory Usage"
    for            = "5m"
    condition      = "C"
    no_data_state  = "OK"
    exec_err_state = "Alerting"
    annotations = {
      summary = "High Memory usage on ${var.client_name}"
    }
    labels = merge(var.custom_labels, {
      severity = "warning"
      client   = var.client_slug
    })

    data {
      ref_id = "A"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = grafana_data_source.prometheus.uid
      model = jsonencode({
        expr = "100 * (1 - ((node_memory_MemFree_bytes + node_memory_Buffers_bytes + node_memory_Cached_bytes) / node_memory_MemTotal_bytes))"
        refId = "A"
      })
    }
    
    data {
      ref_id = "B"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = "__expr__"
      model = jsonencode({
        expression = "A"
        reducer    = "mean"
        type       = "reduce"
        refId      = "B"
      })
    }

    data {
      ref_id = "C"
      relative_time_range {
        from = 600
        to   = 0
      }
      datasource_uid = "__expr__"
      model = jsonencode({
        expression = "$B > 85"
        type       = "math"
        refId      = "C"
      })
    }
  }
}

