resource "aws_instance" "web-app" {
    ami = var.instance_ami_id
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    #count = var.instance_count
    associate_public_ip_address = var.public_ip


    tags = {
        Name = "${var.environment} web-server"
        Environment = var.environment
        
    }
}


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
  region = "ap-southeast-2"
}

resource "aws_instance" "example" {
  ami           = "ami-02a81e6fef210ed9e"
  instance_type = "t3.micro"
  subnet_id     = "subnet-0c6a0b5fae3d3cb86"

  tags = {
    Name = "tf.instance"
  }
}


