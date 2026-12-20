resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.health_center_vpc.id
  cidr_block        = var.subnet_cidr
  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = var.subnet_name
  }
}
