# Root reads the child's outputs as module.<NAME>.<OUTPUT>.
# Only outputs the child declares are accessible, not its internal resources.
output "bucket_name" {
  description = "Generated bucket name"
  value       = module.s3_bucket.s3_bucket_id
}

output "bucket_arn" {
  description = "Bucket ARN"
  value       = module.s3_bucket.s3_bucket_arn
}

output "bucket_region" {
  description = "Bucket region"
  value       = module.s3_bucket.s3_bucket_region
}
