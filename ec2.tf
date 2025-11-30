

#key pair
resource "aws_key_pair" "my-key_new" {
  key_name   = "terra-key"
  public_key = file("my-variable-ec2-key.pub")
}

#vpc
resource "aws_default_vpc" "my-vpc" {
}

#security group
resource "aws_security_group" "my-security-sg" {
  name        = "my-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.my-vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all ssh port to open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all HTTP port to open"
  }
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all HTTP port to open"
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }


  tags = {
    Name = "my-ec2-sg"
  }
}


#ec2 instance
resource "aws_instance" "my-instance" {
    #count = 2 #meta argument
    for_each = tomap({
        gokul-dev-medium = "t3.micro"
        gokul-prod-large = "t3.micro"
    })

    depends_on = [ aws_security_group.my-security-sg ] #meta arguments

    user_data = file("install_ngnix.sh")
  key_name        = aws_key_pair.my-key_new.key_name
  security_groups = [aws_security_group.my-security.name]
  instance_type   = each.value
  ami             = var.ami_id
 
  root_block_device {
    volume_size = var.env == "prod" ? 20 : var.default_volume_size
    volume_type = var.volume_type
  }
  tags = {
    Name = each.key
  }
}
