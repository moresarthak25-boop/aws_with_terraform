variable "aws_region" {
  default = "ap-south-1"
}

variable "project_name" {
  default = "ec2-scheduler"
}


variable "ami_id" {
  type = string 
  default = "ami-03f206bb0bfba3e7b"
}

variable "instance_type" {
  type = string 
  default = "t2.micro"
}

variable "key_name" {
  sensitive = true
  type = string
  default = "fctp-key-new"
}



variable "instance_name" {
  default = "ec2_start_stop"
}

variable "environment" {
  default = "dev"
  
}