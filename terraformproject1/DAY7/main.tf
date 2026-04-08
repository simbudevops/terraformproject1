provider "aws" {
  region = "ap-south-1"
}

provider "vault" {
  address = "http://65.1.144.242:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "835679ed-956a-f887-0d0c-2c6b1d5c1c29"
      secret_id = "16ed141a-fd3e-aa54-c16b-280e300b3571"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "secret" // change it according to your mount
  name  = "test-secret" // change it according to your secret
}

resource "aws_instance" "my_instance" {
  ami           = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"

  tags = {
    Name = "kv"
    Secret = data.vault_kv_secret_v2.example.data["username"]
  }
}

#terraform init -upgrade