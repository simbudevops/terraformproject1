terraform {
  backend "s3" {
    bucket = "simburaegan1"
    region = "ap-south-1"
    key =  "simbu/terraform.tfstate"
    dynamodb_table = "terraform-lock"
  }
}

