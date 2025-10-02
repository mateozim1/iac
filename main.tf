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
#   user_data = <<-EOF
#                 #!/bin/bash
#                 cd /home/ubuntu
#                 echo "<h1>Mensagem a ser mostrada</h1>" > index.html
#                 nohup busybox httpd -f -p 8080 &
#                 EOF
  tags = {
    Name = "Terraform Ansible Python"
  }
}