#######################################################
# Route53 Hosted Zone
#######################################################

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

#######################################################
# ACM Remote State
#######################################################

data "terraform_remote_state" "acm_global" {

  backend = "s3"

  config = {

    bucket = "terraform-backend-tfstate-day-05"
    key    = "global/acm-global/terraform.tfstate"
    region = "eu-north-1"
  }

}