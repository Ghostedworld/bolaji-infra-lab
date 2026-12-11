terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "lab_bucket" {
  bucket_prefix = "bolaji-infra-lab-37-"
  force_destroy = true
}

resource "aws_security_group" "web_sg" {
  name = "web-server-sg"
  description = "Allow HTTP/HTTPS inbound and all outbound traffic"
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "web-server-sg"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.web_sg.id
  description = "SSH from anywhere"
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 22
  to_port = 22
  ip_protocol = "tcp"
}
resource "aws_vpc_security_group_ingress_rule" "allow_https" {
  security_group_id = aws_security_group.web_sg.id
  description = "HTTPS from anywhwere"
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 80
  to_port = 80
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.web_sg.id
  description = "Allow all outbound IPv4 traffic"
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1" # "-1"
}
data "aws_ami" "ubuntu" {
  most_recent = true
  owners = ["099720109477"]
  
  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "web_server" {
  ami = data.aws_ami.ubuntu.id
  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name = "bolaji-ec2"
  instance_type = "t3.micro"
  associate_public_ip_address = true

  tags = {
    Name = "bolaji-day40-ec2"
  }
}
