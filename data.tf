data "aws_ami" "ubuntu_24_04" {
  most_recent = true

  owners = ["099720109477"] # Canonical (Official Ubuntu publisher)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20251212"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}
data "aws_subnet" "public_subnet" {
  filter {
    name   = "tag:Name"
    values = ["Public_Subnet"]
  }
}