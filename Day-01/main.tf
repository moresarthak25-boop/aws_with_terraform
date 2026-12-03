terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "example" {
  count         = 2
  ami           = "ami-0fc046003f946a104"
  instance_type = "t3.micro"
  subnet_id     = "subnet-05d0f982fb214b988"

  tags = {
    Name = "terraform.instance"
  }
}


