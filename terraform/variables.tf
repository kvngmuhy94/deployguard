
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "deployguard"
}

variable "vpc_cidr" {
  description = "VPC network address range"
  type        = string
  default     = "10.30.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet address ranges"
  type        = list(string)

  default = [
    "10.30.1.0/24",
    "10.30.2.0/24"

  ]
}
variable "admin_cidr" {
  description = "Trusted public IPv4 address for cluster administration"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.admin_cidr)) &&
      endswith(var.admin_cidr, "/32")
    )

    error_message = "Enter a trusted IPv4 address with a /32 prefix."
  }
}