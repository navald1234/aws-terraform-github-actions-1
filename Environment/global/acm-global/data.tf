#################################################
# DNS REMOTE STATE
#################################################

data "terraform_remote_state" "dns" {

  backend = "s3"

  config = {

    bucket = "terraform-backend-tfstate-day-05"
    key    = "global/dns/terraform.tfstate"
    region = "eu-north-1"
  }
}