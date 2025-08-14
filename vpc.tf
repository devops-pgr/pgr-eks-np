
# Create a VPC
resource "aws_vpc" "pgr-vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "${var.vpc_name}"
  }
  lifecycle {
    create_before_destroy = true
  }

}

## Create subnets
# This file contains the logic for creating subnets in the VPC

resource "aws_subnet" "public" {
  for_each          = local.subnet_public
  vpc_id            = aws_vpc.pgr-vpc.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  map_public_ip_on_launch  = true
  tags = {
    Name = each.value.name
    "kubernetes.io/role/elb" = "1"
  }

}

# This file contains the logic for creating private subnets in the VPC

resource "aws_subnet" "private" {
  for_each          = local.subnet_private
  vpc_id            = aws_vpc.pgr-vpc.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  tags = {
    Name = each.value.name
    "kubernetes.io/role/internal-elb" = "1"
  }

}

# Create a Internet gateway
resource "aws_internet_gateway" "pgr-igw" {
  vpc_id = aws_vpc.pgr-vpc.id
  tags = {
    Name = "${var.vpc_name}-igw"
  }
  depends_on = [aws_vpc.pgr-vpc]

}
# Create an Elastic IP for the NAT gateway
resource "aws_eip" "pgr-eip" {
  domain = "vpc"
  tags = {
    Name = "${var.vpc_name}-eip"
  }
  depends_on = [aws_internet_gateway.pgr-igw]

}
# Create NAT gateway in the public subnet
resource "aws_nat_gateway" "pgr-nat-gw" {
  allocation_id = aws_eip.pgr-eip.id
  subnet_id     = values(aws_subnet.public)[0].id
  tags = {
    Name = "${var.vpc_name}-nat-gw"
  }
  depends_on = [aws_internet_gateway.pgr-igw]

}
# Create a route table  
resource "aws_route_table" "pgr-rt" {
  vpc_id = aws_vpc.pgr-vpc.id
  tags = {
    Name = "${var.vpc_name}-rt"
  }

}
# Create a route for the Internet gateway in the public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.pgr-vpc.id
  depends_on = [ aws_internet_gateway.pgr-igw, aws_nat_gateway.pgr-nat-gw ]
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.pgr-igw.id
  }
  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
  
}
# Associate the public route table with the public subnets
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}
# Create a route table for private subnets
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.pgr-vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.pgr-nat-gw.id
  }
  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
  depends_on = [aws_nat_gateway.pgr-nat-gw]
}
# Associate the private route table with the private subnets
resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}