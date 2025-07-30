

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

resource "google_cloud_run_service_iam_member" "public_access" {
  service  = google_cloud_run_service.rails_api.name
  location = google_cloud_run_service.rails_api.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}


resource "google_cloud_run_service" "nginx" {
  name     = "nginx"
  location = var.region

  template {
    spec {
      containers {
        image = var.nginx_image_url
        ports {
          container_port = 80
        }
      }
      service_account_name = google_service_account.cloud_run_sa.email
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }

  autogenerate_revision_name = true
}

resource "google_cloud_run_service" "rails_api" {
  name     = "rails-api"
  location = var.region

  template {
    spec {
      containers {
        image = var.rails_image_url
        ports {
          container_port = 3000
        }
        env {
          name  = "RAILS_ENV"
          value = "production"
        }
        env {
          name  = "RAILS_MASTER_KEY"
          value = var.rails_master_key
        }
        env {
          name  = "DATABASE_URL"
          value = var.database_url
        }
      }
      service_account_name = google_service_account.cloud_run_sa.email
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }

  autogenerate_revision_name = true
}


