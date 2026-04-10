

provider "aws" {
  region = "ap-northeast-1"
}

# Terraform configuration for GCP with Cloud Run (v2 for service, v1 for domain mapping workaround)

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_artifact_registry_repository" "default" {
  provider = google
  location = var.region
  repository_id = "er-finder"
  format       = "DOCKER"
}

resource "google_service_account" "cloud_run_sa" {
  account_id   = "cloud-run-service-account"
  display_name = "Cloud Run Service Account"
}


