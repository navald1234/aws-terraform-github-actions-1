terraform {
  backend "s3" {
    bucket = "terraform-backend-tfstate-day-05"
    key    = "frontend/static/dev/terraform.tfstate"
    region = "eu-north-1"
  }
}