# Provider Vault pour récupérer les secrets
provider "vault" {
  address = "http://127.0.0.1:8200"
  token   = "root"
}

# Data source pour lire les secrets depuis Vault
data "vault_kv_secret" "aws_creds" {
    path = "aws/creds/my-app"
}

# Provider AWS configuré avec les secrets de Vault
provider "aws" {
  region     = data.vault_kv_secret.aws_creds.data["region"]
  access_key = data.vault_kv_secret.aws_creds.data["aws_access_key_id"]
  secret_key = data.vault_kv_secret.aws_creds.data["aws_secret_access_key"]
}