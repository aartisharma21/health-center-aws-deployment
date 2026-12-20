variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
}

variable "vpc_name" {
  description = "Name of our VPC"
  type        = string
}

variable "subnet_name" {
  description = "Name of our public subnet"
  type        = string
}
