terraform {
  required_version = ">= 1.3"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
  backend "gcs" {
    bucket = "<tfstate-bucket>"
    prefix = "environtments/staging/image-instance-template/<template-name>"
  }
}
