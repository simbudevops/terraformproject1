provider "aws" {
    region = "ap-south-1"  # Set your desired AWS region
}

resource "aws_instance" "day1" {
    ami           = "ami-05d2d839d4f73aafb"  # Specify an appropriate AMI ID
    instance_type = "t3.micro"
    key_name = "testing-1"
    subnet_id = "subnet-01fbfc28ce390449a"
}