variable "aws_region" {
  description = "AWS Region for the lab."
  type        = string
  default     = "us-east-1"
}

variable "name_prefix" {
  description = "A short lowercase label used in the globally unique bucket name."
  type        = string
  default     = "learner"

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.name_prefix))
    error_message = "name_prefix must be 3–20 lowercase letters, digits, or hyphens."
  }
}

