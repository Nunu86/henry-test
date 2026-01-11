resource "aws_vpc" "nunu" {
  cidr_block = "10.0.0.0/16"
}
resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.nunu.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"  

  tags = {
    Name = "nunu-1-vpc"
  }
}
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.nunu.id

  tags = {
    Name = "nunu-1-gw"
  }
}
resource "aws_route_table" "route_table" {
  vpc_id = aws_vpc.nunu.id   
  tags = {
    Name = "nunu-1-route-table"
  }
}
resource "aws_route_table_association" "public-subnet-a" {
  subnet_id      = aws_subnet.main.id
  route_table_id = aws_route_table.route_table.id
}
resource "aws_route" "route" {
  route_table_id = aws_route_table.route_table.id
  destination_cidr_block     = "0.0.0.0/0"
  gateway_id     = aws_internet_gateway.gw.id
}
resource "aws_instance" "nunu-1-instance" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = aws_subnet.main.id
  tags = {
    Name = "nunu-1-instance"
  }
}
  