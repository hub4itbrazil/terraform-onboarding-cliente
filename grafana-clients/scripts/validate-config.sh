#!/bin/bash
set -e

echo "🔍 Iniciando validação..."

# Validate JSON files
echo "Validando JSONs..."
find terraform/modules/client-onboarding/templates -name "*.json" -print0 | while IFS= read -r -d '' file; do
  if jq empty "$file" > /dev/null 2>&1; then
    echo "OK: $file"
  else
    echo "ERROR: Invalid JSON in $file"
    exit 1
  fi
done

# Validate Terraform
echo "Validando Terraform..."
cd terraform
terraform init -backend=false
terraform validate

echo "✅ Validação concluída com sucesso!"

