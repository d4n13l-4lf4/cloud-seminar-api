include .env.tf

local:
	dotenvx run -f .env.development -- uvicorn src.csapi.main:app --port 8089 --reload
docker:
	docker build --build-arg PORT=8089 -t daaghub/csapi:0.0.1-beta.1 .
run-docker:
	docker run --rm --env-file .env.docker -p 8089:8089 daaghub/csapi:0.0.1-beta.1
retrieve-identity-client-id:
	az identity show \
      --resource-group $(RESOURCE_GROUP_NAME) \
      --name cloud-seminar-7839-api-identity \
      --query clientId \
      --output tsv
set-connection-secret:
	az keyvault secret set \
      --vault-name cloud-seminar-7839-kv \
      --name database-connection-string \
      --value "$(DATABASE_CONNECTION_STRING)"
aks-get-credentials:
	az aks get-credentials \
      --resource-group $(RESOURCE_GROUP_NAME) \
      --name $(AKS_CLUSTER_NAME) \
      --context az-aks \
      --overwrite-existing
tf-init:
	dotenvx run -f .env.tf -- terraform -chdir=$(TF_BASE_DIR)/environments/$(ENV) init -backend-config=backend-config.hcl
tf-validate:
	dotenvx run -f .env.tf -- terraform -chdir=$(TF_BASE_DIR)/environments/$(ENV) validate
tf-destroy:
	dotenvx run -f .env.tf -- terraform -chdir=$(TF_BASE_DIR)/environments/$(ENV) destroy