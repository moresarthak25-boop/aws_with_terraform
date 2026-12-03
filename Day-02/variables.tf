variable "instance_ami_id" {
    type = string 
    default = "ami-0fc046003f946a104"

}

variable "subnet_id" {
    type = string
    # default = "subnet-08c55491953ad4d89"
    default = "subnet-0335f7ae394e89951"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "environment" {
    type = string
    default = "dev"
}

#variable "instance_count" {
 #   type = number
  #  default = 1
#}

variable "public_ip" {
    type = bool
    default = true
    description = "this for public ip"
}