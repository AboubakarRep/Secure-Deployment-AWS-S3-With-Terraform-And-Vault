output "bucket_name" {
  description = "Nom du bucket S3 créé"
  value       = aws_s3_bucket.mon_bucket.bucket
}

output "bucket_arn" {
  description = "ARN du bucket S3"
  value       = aws_s3_bucket.mon_bucket.arn
}

output "bucket_region" {
  description = "Région du bucket S3"
  value       = aws_s3_bucket.mon_bucket.region
}

output "bucket_domain_name" {
  description = "Nom de domaine du bucket S3"
  value       = aws_s3_bucket.mon_bucket.bucket_domain_name
}