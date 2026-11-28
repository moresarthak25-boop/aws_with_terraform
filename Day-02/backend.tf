terraform {
  backend "s3" {
    bucket = "terraform-s3-bucket-02-sarthak" #this  
    key    = "compute/fctp/dev/test/terraform.tfstate"
    region = "ap-south-1"
  }
}
