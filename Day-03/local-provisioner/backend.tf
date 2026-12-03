terraform {
  backend "s3" {
    bucket = "terraform-s3-bucket-02-m" #this  
    key    = "compute/fctp/dev/Day-03/terraform.tfstate"
    region = "ap-south-1"
  }
}
