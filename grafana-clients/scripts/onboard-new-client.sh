#!/bin/bash
set -e

# Usage function
usage() {
    echo "Usage: $0 \"Client Name\" \"client-slug\" \"alert-email\" \"prometheus-url\" [slack-webhook] [enable-advanced]"
    echo "Example: $0 \"Beta Corp\" \"beta-corp\" \"ops@beta.com\" \"https://prom.beta.com\" \"\" true"
    exit 1
}

# Check dependencies
if ! command -v gh &> /dev/null; then
    echo "Error: gh CLI is required"
    exit 1
fi

# Input validation
CLIENT_NAME="$1"
CLIENT_SLUG="$2"
ALERT_EMAIL="$3"
PROM_URL="$4"
SLACK_WEBHOOK="$5"
ENABLE_ADVANCED="${6:-false}"

if [ -z "$CLIENT_NAME" ] || [ -z "$CLIENT_SLUG" ] || [ -z "$ALERT_EMAIL" ] || [ -z "$PROM_URL" ]; then
    usage
fi

echo "🚀 Iniciando onboarding para $CLIENT_NAME ($CLIENT_SLUG)..."

# Trigger workflow
echo "Disparando GitHub Action..."
gh workflow run onboard-client.yml \
  -f client_name="$CLIENT_NAME" \
  -f client_slug="$CLIENT_SLUG" \
  -f alert_email="$ALERT_EMAIL" \
  -f datasource_prometheus_url="$PROM_URL" \
  -f alert_slack_webhook="$SLACK_WEBHOOK" \
  -f enable_advanced_dashboards="$ENABLE_ADVANCED"

echo "✅ Workflow disparado com sucesso! Acompanhe em:"
gh run list --workflow=onboard-client.yml --limit 1

