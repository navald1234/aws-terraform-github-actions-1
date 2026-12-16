terraform {
  backend "s3" {
    bucket = "terraform-backend-tfstate-day-05"
    key    = "Network/VPC/dev/gh/terraform.tfstate"
    region = "eu-north-1"
  }
}