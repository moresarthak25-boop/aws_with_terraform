data "terraform_remote_state" "sg_backend" {
  backend = "s3"

  config = {
    bucket = "terraform-s3-bucket-02-sarthak"
    key    = "security/fctp/dev/ec2/terraform.tfstate"
    region = "ap-south-1"
  }
}