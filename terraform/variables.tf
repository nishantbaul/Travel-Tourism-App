variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t2.small"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type = string
}