output "bucket_name" {
  description = "Provisioned S3 Bucket Name via CI/CD"
  value       = aws_s3_bucket.pipeline_artifact_bucket.bucket
}
