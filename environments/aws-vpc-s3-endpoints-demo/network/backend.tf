terraform {
  backend "s3" {

    bucket = "terraform-s3-bucket-02-m" # this must be your s3 bucket name
    key    = "network/fctp/aws-vpc-s3-endpoints-demo/terraform.tfstate"
    region = "ap-south-1"
  }
}