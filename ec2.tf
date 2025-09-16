



# vpc & security groups
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}


resource "aws_security_group" "my-sg" {
  name        = "ec2-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.default.id


  # inbound rules ( ingress)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SHH open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "next app "
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "this is aws sg"
  }

}

# ec2 instance

resource "aws_instance" "terra-instance" {

  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = "user-alex-key-pair"

  vpc_security_group_ids = [aws_security_group.my-sg.id]

  # 📦 Set root volume size
  root_block_device {
    volume_size           = var.root_volume_size   # 15 GB
    volume_type           = "gp2" # General Purpose SSD (default)
    delete_on_termination = true
  }

  tags = {
    Name = "terra-ec2"
  }


}
