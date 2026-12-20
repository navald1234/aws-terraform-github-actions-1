terraform {
  backend "s3" {
    bucket       = "terraform-backend-tfstate-day-05"
    key          = "global/acm-global/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}