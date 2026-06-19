variable "aws_region" {
  type        = string
  description = "The AWS region to deploy resources into"
  default     = "us-east-1"
}

variable "email_address" {
  type        = string
  description = "The email address to receive Amazon Macie alert notifications"
  default     = "dhoang1401@gmail.com"
}

variable "bucket_prefix" {
  type        = string
  description = "Prefix for the S3 bucket name"
  default     = "macie-sensitive-data"
}
