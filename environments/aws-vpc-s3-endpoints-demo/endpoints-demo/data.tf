#################################################
# NETWORK REMOTE STATE
#################################################

data "terraform_remote_state" "network" {

  backend = "s3"

  config = {

    bucket = "terraform-s3-bucket-02-m" # this must be your s3 bucket name
    key    = "network/fctp/aws-vpc-s3-endpoints-demo/terraform.tfstate"
    region = "ap-south-1"
  }
}