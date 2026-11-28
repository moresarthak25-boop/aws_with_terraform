terraform {
  backend "s3" {

    bucket = "terraform-s3-bucket-02-sarthak"
    key    = "security/fctp/dev/ec2/terraform.tfstate"
    region = "ap-south-1"

  }
}