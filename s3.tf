resource "random_id" "bucket_suffix" {
  byte_length = 6
}

resource "aws_s3_bucket" "macie_bucket" {
  bucket        = "${var.bucket_prefix}-${random_id.bucket_suffix.hex}"
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "macie_bucket_public_access" {
  bucket = aws_s3_bucket.macie_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "clean_file" {
  bucket       = aws_s3_bucket.macie_bucket.id
  key          = "clean_data.txt"
  content      = "This is a normal text file. It does not contain any sensitive information or PII. Everything is safe."
  content_type = "text/plain"
}

resource "aws_s3_object" "sensitive_file" {
  bucket       = aws_s3_bucket.macie_bucket.id
  key          = "sensitive_data.txt"
  content      = <<EOF
Here is some sensitive customer data:
Name: John Doe
Credit Card: 4242-4242-4242-4242
SSN: 123-45-6789
Email: john.doe@example.com
Phone: +1-555-0199
EOF
  content_type = "text/plain"
}
