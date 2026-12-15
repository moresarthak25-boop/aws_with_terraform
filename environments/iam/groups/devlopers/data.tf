data "terraform_remote_state" "iam_user_dave" {

  backend = "s3"

  config = {

    bucket = "terraform-s3-bucket-02-m" # this must be your s3 bucket name
    key    = "iam/fctp/users/terraform.tfstate"
    region = "ap-south-1"
  }
}