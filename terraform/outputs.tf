
output "vpc_id" {
  description = "SENTINEL-AWS VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = {
    for az, subnet in aws_subnet.public :
    az => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = {
    for az, subnet in aws_subnet.private :
    az => subnet.id
  }
}

output "audit_bucket_name" {
  description = "Private audit S3 bucket name"
  value       = aws_s3_bucket.audit.id
}

output "kms_key_arn" {
  description = "Storage encryption key ARN"
  value       = aws_kms_key.storage.arn
}
