output "vpc_id" {
  value       = aws_vpc.main.id
  description = "VPC ID"
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "List of public subnet IDs"
}

output "private_subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "List of private subnet IDs"
}

output "internet_gateway_id" {
  value       = aws_internet_gateway.main.id
  description = "Internet Gateway ID"
}

output "public_route_table_id" {
  value       = aws_route_table.public.id
  description = "Public route table ID"
}

output "private_route_table_id" {
  value       = aws_route_table.private.id
  description = "Private route table ID"
}



output "application_url" {
  value       = "http://${aws_instance.app_server.public_ip}:8080"
  description = "Application URL"
}

output "health_check_url" {
  value       = "http://${aws_instance.app_server.public_ip}:8080/healthz"
  description = "Health check endpoint URL"
}

output "s3_bucket_name" {
  description = "Name of the private S3 bucket"
  value       = aws_s3_bucket.private_bucket.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the private S3 bucket"
  value       = aws_s3_bucket.private_bucket.arn
}

# --- RDS Instance Info ---
output "rds_endpoint" {
  description = "RDS endpoint (hostname)"
  value       = aws_db_instance.csye6225_db.address
}

output "rds_db_name" {
  description = "Database name in RDS instance"
  value       = aws_db_instance.csye6225_db.db_name
}

output "rds_username" {
  description = "RDS master username"
  value       = aws_db_instance.csye6225_db.username
  sensitive   = true
}

# --- IAM Role & Instance Profile ---
output "ec2_iam_role_name" {
  description = "Name of IAM role attached to EC2"
  value       = aws_iam_role.ec2_role.name
}

output "ec2_instance_profile" {
  description = "Instance profile name for EC2"
  value       = aws_iam_instance_profile.ec2_profile.name
}

# --- EC2 Information (Optional) ---
output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "ec2_instance_id" {
  description = "Instance ID of the EC2 server"
  value       = aws_instance.app_server.id
}

# --- Security Groups ---
output "app_security_group_id" {
  description = "ID of the Application Security Group"
  value       = aws_security_group.application.id
}

output "db_security_group_id" {
  description = "ID of the Database Security Group"
  value       = aws_security_group.db_sg.id
}

output "cloudwatch_log_group" {
  description = "CloudWatch Log Group name"
  value       = aws_cloudwatch_log_group.app_logs.name
}

output "metrics_namespace" {
  description = "CloudWatch Metrics Namespace"
  value       = "CSYE6225/WebApp"
}

output "statsd_endpoint" {
  description = "StatsD endpoint for application metrics"
  value       = "localhost:8125"
}