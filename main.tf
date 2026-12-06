provider "aws" {
    region = "us-east-2"
}

data "aws_ami" "amzn2" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-ecs-kernel-5.10-gpu-hvm-*-x86_64-ebs"]
  }

  owners = ["591542846629"]
}

resource "aws_instance" "app_server" {
    ami = data.aws_ami.amzn2.id
    instance_type = "t3.micro"
}