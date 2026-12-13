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
  description = "HTTPS from anywhere"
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
