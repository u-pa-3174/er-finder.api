variable "project_id" {
  description = "GCPのプロジェクトID"
  type        = string
}

variable "region" {
  description = "リソースを作成するリージョン（例: asia-northeast1）"
  type        = string
  default     = "asia-northeast1"
}

variable "project_name" {
  description = "プロジェクト名（リソース命名のprefix用）"
  type        = string
}

variable "rails_image_url" {
  description = "Rails APIのDockerイメージURL（Artifact Registry）"
  type        = string
}

variable "nginx_image_url" {
  description = "NGINXのDockerイメージURL（Artifact Registry）"
  type        = string
}

variable "rails_master_key" {
  description = "Railsの本番環境用マスターキー"
  type        = string
}

variable "db_username" {
  description = "Cloud SQL（MySQL）のユーザー名"
  type        = string
}

variable "db_password" {
  description = "Cloud SQL（MySQL）のパスワード"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Cloud SQLで作成するデータベース名"
  type        = string
}

variable "custom_domain" {
  description = "独自ドメイン名（例: api.er-finder.com）"
  type        = string
  default     = "api.er-finder.com"
}

variable "route53_zone_id" {
  description = "Route53のホストゾーンID（GCPドメイン所有確認用）"
  type        = string
}

variable "database_url" {
  description = "DATABASE_URL for connecting to Cloud SQL"
  type        = string
  sensitive   = true
}

