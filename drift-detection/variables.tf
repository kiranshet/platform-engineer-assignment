
variable "current_ami_id" {
  description = "The AMI ID currently running on the EC2 instance"
  type        = string
}

variable "approved_ami_id" {
  description = "The latest approved AMI ID from the Golden Image registry"
  type        = string
}

