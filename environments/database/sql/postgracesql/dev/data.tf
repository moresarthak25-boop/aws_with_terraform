#############################################################
# Network Remote State
#############################################################

data "terraform_remote_state" "network" {

  backend = "s3"

  config = {
    bucket = "terraform-s3-bucket-02-m" # this must be your s3 bucket name
    key    = "Network/fctp/dev/vpc/terraform.tfstate"
    region = "ap-south-1"
  }
}




#############################################################
# KMS Remote State
#############################################################

data "terraform_remote_state" "kms" {

  backend = "s3"

  config = {
    bucket = "terraform-s3-bucket-02-m" # this must be your s3 bucket name
    key    = "security/fctp/dev/kms/terraform.tfstate"
    region = "ap-south-1"
  }

}