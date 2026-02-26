terraform {
  backend "s3" {
    endpoint   = "https://storage.yandexcloud.net"
    bucket     = var.backend_bucket
    region     = "ru-central1"
    key        = "terraform/stage/terraform.tfstate"
    access_key = var.access_key
    secret_key = var.secret_key
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
  }
}