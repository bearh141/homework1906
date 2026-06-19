output "s3_bucket_name" {
  description = "The name of the S3 bucket scanned by Macie"
  value       = aws_s3_bucket.macie_bucket.id
}

output "sns_topic_arn" {
  description = "The ARN of the SNS topic receiving Macie findings"
  value       = aws_sns_topic.macie_findings_topic.arn
}

output "macie_job_id" {
  description = "The ID of the Macie classification job"
  value       = aws_macie2_classification_job.s3_scan.id
}

output "macie_job_name" {
  description = "The name of the Macie classification job"
  value       = aws_macie2_classification_job.s3_scan.name
}
