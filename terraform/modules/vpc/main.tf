resource "aws_vpc" "this" {
  cidr_block = var.cidr_block
  tags = {
    Name = "${var.applicationname}-${var.environment}-vpc"
  }
}
resource "aws_subnet" "public" {
  cidr_block = var.public_cidr_block
  vpc_id     = aws_vpc.this.id
  availability_zone = var.availability_zone
  tags = {
    Name = "${var.applicationname}-${var.environment}-vpc-pub-subnet"
  }
}
resource "aws_subnet" "private" {
  cidr_block = var.private_cidr_block
  vpc_id     = aws_vpc.this.id
  availability_zone = var.availability_zone
  tags = {
    Name = "${var.applicationname}-${var.environment}-vpc-pri-subnet"
  }
}
