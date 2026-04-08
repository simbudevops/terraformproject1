provider "aws" {
    region = "ap-south-1"
}
resource "aws_instance" "example" {
    ami = "ami-05d2d839d4f73aafb"
    instance_type = "t3.micro"
    subnet_id = "subnet-01fbfc28ce390449a"
    key_name = "testing-1"  
}
resource "aws_s3_bucket" "s3_bucket" {
    bucket = "simburaegan1"
}

resource "aws_dynamodb_table" "terraform_lock" {
  name           = "terraform-lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

#terraform show


#terraform init (backend.tf full commented)
#first apply the main config (comment backend.tf)
#terraform init(unncomment backend.tf)
#terraform apply