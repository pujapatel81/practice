provider "aws" {
  region = "ap-northeast-3"
}

resource "aws_instance" "web" {
  ami           = "ami-0492f9568011555e8" 
  instance_type = "t3.micro"

  key_name = "asiakey"

  tags = {
    Name = "nginx-server"
  }
}