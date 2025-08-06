resource "aws_instance" "linux_instance" {
  ami           = var.ami_id # Example AMI ID, replace with a valid one
  instance_type = var.instance_type # Example instance type, replace with a valid one
  key_name      = var.key_name
  security_groups = ["${aws_security_group.linuxsg.name}"]
  tags = {
    Name = "ExampleInstance"
  }
}

resource "aws_security_group" "linuxsg" {
  name        = "linux_security_group"
  description = "Allow SSH and HTTP access for Linux instances"
  tags = {
    Name = "LinuxSecurityGroup"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.cidr]
    description = "Allow SSH access"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.cidr]
    description = "Allow HTTP access"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.cidr]
  }
}
