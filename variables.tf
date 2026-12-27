variable "aws_region" { type = string, default = "ap-south-1" }
variable "project_name" { type = string, default = "devops-platform" }
variable "ssh_cidr" {
  description = "Restrict SSH to your public IP/32. Do not use 0.0.0.0/0."
  type        = string
  default     = "127.0.0.1/32"
  validation {
    condition     = can(cidrhost(var.ssh_cidr, 0))
    error_message = "ssh_cidr must be a valid CIDR."
  }
}
variable "tags" {
  type    = map(string)
  default = {}
}
