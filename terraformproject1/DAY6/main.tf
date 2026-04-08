provider "aws" {
  region = "ap-south-1"
}

variable "ami" {
  description = "AMI ID"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type = map(string)
  
  default = {
    "dev" = "t3.micro"
    "stg" = "t3.small"
    "prod" = "t3.small"
  }
}

# module "ec2_instance" {
#   source = "./modules/ec2_instance"
#   ami = var.ami
#   instance_type = var.instance_type   
# }

module "ec2_instance" {
  source        = "./modules/ec2_instance"
  ami           = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace, "t3.micro")
}

#terraform  workspace new stage
#terraform workspace new dev
#terraform workspace new prod
#terraform workspace select prod
#terraform workspace list
#terraform workspace show

