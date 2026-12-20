resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.health_center_vpc.id

  tags = {
    Name = "health-center-igw"
  }
}
