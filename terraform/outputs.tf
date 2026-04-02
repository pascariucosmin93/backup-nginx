output "primary_public_ip" {
  description = "Public IP for the primary node."
  value       = aws_instance.nodes["primary"].public_ip
}

output "dr_public_ip" {
  description = "Public IP for the DR node."
  value       = aws_instance.nodes["dr"].public_ip
}

output "backup_bucket_name" {
  description = "S3 bucket used by restic."
  value       = aws_s3_bucket.backups.bucket
}
