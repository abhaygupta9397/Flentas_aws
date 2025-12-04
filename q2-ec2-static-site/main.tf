terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "prefix" {
  default = "Abhay_Gupta"
}

variable "aws_region" {
  default = "ap-south-1"
}

# From Q1 outputs
variable "vpc_id" {}
variable "public_subnet_id" {}
variable "key_name" {
  description = "Existing EC2 key pair name"
}

provider "aws" {
  region = var.aws_region
}

# Security Group
resource "aws_security_group" "web_sg" {
  name        = "${var.prefix}_web_sg"
  description = "Allow HTTP and SSH"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH (ideally restrict to your IP)"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # CHANGE to your IP/CIDR in real use
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.prefix}_web_sg"
  }
}

# Latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# User data to install Nginx and deploy resume
locals {
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install nginx1 -y || yum install -y nginx
              systemctl enable nginx
              systemctl start nginx

              cat << 'HTML' > /usr/share/nginx/html/index.html
              <!DOCTYPE html>
              <html>
              <head>
                  <title>Resume - Abhay Gupta</title>
              </head>
              <body>
                  <h1>Abhay Gupta</h1>
                  <h2>Software Developer</h2>
                  <p>Email: your.email@example.com</p>
                  <h3>Skills</h3>
                  <ul>
                      <li>JavaScript, React, Node.js</li>
                      <li>Python, Data Structures & Algorithms</li>
                      <li>AWS (EC2, VPC, S3)</li>
                  </ul>
                  <h3>Experience / Projects</h3>
                  <p>Add your main projects and experience here.</p>
              </body>
              </html>
              HTML
              EOF
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = var.key_name
  associate_public_ip_address = true
  user_data                   = local.user_data

  tags = {
    Name = "${var.prefix}_resume_ec2"
  }
}

output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}
