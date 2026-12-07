provider "aws" {
  region = "us-east-2"
}

data "aws_ami" "amzn2" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-amd-hvm-2.0.*-x86_64-gp2"]
  }

  owners = ["137112412989"]
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.amzn2.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.allow_port_80.id]

  user_data                   = file("${path.module}/startup.sh")
  user_data_replace_on_change = true
}

resource "aws_security_group" "allow_port_80" {
  name        = "allow_port_80"
  description = "Allow inbound traffic to port 80 and all outbound traffic"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "server_ip" {
  description = "IP Address of Server"
  value       = aws_instance.app_server.public_ip
}