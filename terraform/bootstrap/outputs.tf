output "state_bucket" {
  description = "Name of the Terraform state bucket (use it in backend.hcl)."
  value       = aws_s3_bucket.state.bucket
}

output "state_bucket_arn" {
  description = "ARN of the state bucket (for IAM policies, e.g. the CI role)."
  value       = aws_s3_bucket.state.arn
}
