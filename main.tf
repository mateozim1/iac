terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = "us-west-2"
}

resource "aws_instance" "app_server" {
  ami           = "ami-03aa99ddf5498ceb9"
  instance_type = "t3.micro"
  key_name = "pc-farmgo"
  tags = {
    Name = "Primeira instancia"
  }
}