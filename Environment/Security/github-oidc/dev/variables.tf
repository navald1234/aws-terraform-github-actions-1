
#############################################################
# AWS
#############################################################

variable "aws_region" {
  type    = string
  default = "eu-north-1"
}

#############################################################
# ENVIRONMENT
#############################################################

variable "environment" {
  type = string
}

#############################################################
# PROJECT
#############################################################

variable "project_name" {
  type = string
}

#############################################################
# GITHUB OWNER
#############################################################

variable "github_owner" {
  type = string
}

variable "terraform_repository" {
  description = "GitHub repository for Terraform infrastructure"
  type        = string
}

variable "frontend_repository" {
  description = "GitHub repository for frontend deployment"
  type        = string
}

variable "backend_repository" {
  description = "GitHub repository for backend deployment"
  type        = string
}

#############################################################
# BRANCHES
#############################################################

variable "github_branch" {
  type = string
}

variable "terraform_branch" {
  type = string
}

variable "frontend_branch" {
  type = string
}

variable "backend_branch" {
  type = string
}

#############################################################
# GITHUB ENVIRONMENT
#############################################################

variable "github_environment" {
  description = "GitHub Environment Name"
  type        = string
}
