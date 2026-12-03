terraform {
  backend "s3" {

    bucket = "terraform-s3-bucket-02-m"
    key    = "security/fctp/dev/ec2/terraform.tfstate"
    region = "ap-south-1"

  }
}