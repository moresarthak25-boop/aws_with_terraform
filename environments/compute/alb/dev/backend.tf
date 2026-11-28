terraform {
  backend "s3" {

    bucket = "terraform-s3-bucket-02-sarthak" # this must be your s3 bucket name
    key    = "compute/fctp/dev/alb/terraform.tfstate"
    region = "ap-south-1"
  }
}