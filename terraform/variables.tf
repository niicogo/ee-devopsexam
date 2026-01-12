variable "gitea_url" {
  description = "The base URL of the Gitea instance."
  type        = string
  default     = "http://localhost:3000"
}

variable "gitea_username" {
  description = "The username for the Gitea account."
  type        = string
  sensitive   = true
  default     = "niicogo"
}

variable "gitea_repo_name" {
  description = "The name of the repository to create."
  type        = string
  default     = "terraform-docker-exam"
}

variable "gitea_token" {
  description = "The access token for the Gitea API."
  type        = string
  sensitive   = true
}