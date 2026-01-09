variable "vpc_id" {
  description = "VPC ID where resources will be created"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the Auto Scaling Group"
  type        = list(string)
}

variable "allowed_ip" {
  description = "IP address allowed to connect to EC2"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "ebs_volume_size" {
  description = "Size of additional EBS volumes in GB"
  type        = number
}

variable "environment" {
  description = "Environment name"
  type        = string
}
