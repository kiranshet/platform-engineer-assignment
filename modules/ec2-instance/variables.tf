
variable "instance_type" {
  description = "The EC2 instance type to be provisioned"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI ID used to launch the EC2 instance"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, staging, or prod)"
  type        = string

  validation {
    condition = contains(
      ["dev", "staging", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "name" {
  description = "Name of the EC2 instance"
  type        = string
}
