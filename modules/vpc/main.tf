resource "aws_vpc" "main" {
  cidr_block = var.cidr_block
  tags = {
    Name = "wgate-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
}

# Public subnets (ALB)
resource "aws_subnet" "public" {
  count = 2
  vpc_id = aws_vpc.main.id
  cidr_block = cidrsubnet(var.cidr_block, 4, count.index)
  map_public_ip_on_launch = true
}

# Private subnets (ECS + DB)
resource "aws_subnet" "private" {
  count = 2
  vpc_id = aws_vpc.main.id
  cidr_block = cidrsubnet(var.cidr_block, 4, count.index + 2)
}