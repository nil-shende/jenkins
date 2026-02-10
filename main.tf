resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "Test-VPC"
    ManagedBy = "Terraform"
  }
}

resource "aws_subnet" "public_subnet1" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = var.public_subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = true
    tags = {
        Name = "Public-Subnet-1"
        ManagedBy = "Terraform"
    }
}
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}
resource "aws_route_table_association" "public_rt_assoc" {
  subnet_id      = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public_rt.id
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id
  tags = {
    Name = "Test-IGW"
    ManagedBy = "Terraform"
  }
}
resource "aws_instance" "ec21" {
  ami           = data.aws_ami.ubuntu_24_04.id
  instance_type = var.instance_type
  subnet_id = data.aws_subnet.public_subnet.id
  associate_public_ip_address = true

 user_data = file("nginix.sh")

  tags = {
    Name = "Test-Instance"
  }
}
resource "aws_security_group" "sg1" {
  name   = "sg"
  vpc_id = aws_vpc.myvpc.id

  ingress {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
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
