data "aws_caller_identity" "current" {}

resource "aws_macie2_account" "primary" {
  status = "ENABLED"
}

resource "aws_macie2_classification_job" "s3_scan" {
  job_type = "ONE_TIME"
  name     = "scan-sensitive-data-v2-${random_id.bucket_suffix.hex}"

  s3_job_definition {
    bucket_definitions {
      account_id = data.aws_caller_identity.current.account_id
      buckets    = [aws_s3_bucket.macie_bucket.id]
    }
  }

  # Ensure Macie is enabled and the sample files are uploaded before running the scan
  depends_on = [
    aws_macie2_account.primary,
    aws_s3_object.clean_file,
    aws_s3_object.sensitive_file
  ]
}
