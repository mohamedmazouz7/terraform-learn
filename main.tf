provider "aws" {
  region = var.region
}

#variable avail_zone{}

variable "region" {
  type = string
  description = "The AWS region to deploy to"
}

variable "subnet_region" {
  type = string
  description = "The AWS subnet region"
}

resource "aws_vpc" "development-vpc" {
 cidr_block = "10.0.0.0/16"
 tags = {
   Name: "development"
 }
}

resource "aws_subnet" "dev-subnet-1" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = "10.0.10.0/24"
  availability_zone = var.subnet_region
  tags = {
    Name: "subnet-1-dev"
  }
}

output "dev-vpc-id" {
  description = "The ID of the VPC we just created"
  value = aws_vpc.development-vpc.id
}

output "dev-subnet-id" {
  description = "The ID of the Subnet we just created"
  value = aws_subnet.dev-subnet-1.id
}
