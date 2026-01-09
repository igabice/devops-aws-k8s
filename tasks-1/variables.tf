variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-west-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones for the region"
  type        = list(string)
  default     = ["eu-west-1a", "eu-west-1b"]
}

variable "allowed_ip" {
  description = "IP address allowed to connect to EC2"
  type        = string
  default     = "88.196.208.91/32"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for EC2 instance (Amazon Linux 2023 in eu-west-1)"
  type        = string
  default     = "ami-0d71ea30463e0ff8d" # Amazon Linux 2023 AMI
}

variable "ebs_volume_size" {
  description = "Size of additional EBS volumes in GB"
  type        = number
  default     = 20
}
