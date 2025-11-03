# Data source to find the latest custom AMI
data "aws_ami" "custom_ami" {
  most_recent = true
  owners      = ["self"]

  filter {
    name   = "name"
    values = ["csye6225-spring-boot-*"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}



# EC2 Instance
resource "aws_instance" "app_server" {
  ami           = var.custom_ami_id != "" ? var.custom_ami_id : data.aws_ami.custom_ami.id
  instance_type = var.instance_type
  
  subnet_id                   = aws_subnet.public[0].id
  vpc_security_group_ids      = [aws_security_group.application.id]
  associate_public_ip_address = true
  
 
  key_name = "csye6225-dev-key"
  
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
  disable_api_termination = false
  
  root_block_device {
    volume_size           = 25
    volume_type           = "gp2"
    delete_on_termination = true
  }

 user_data = templatefile("${path.module}/user_data.sh", {
  db_host = aws_db_instance.csye6225_db.address
  db_name = "csye6225"
  db_user = "csye6225"
  db_pass = var.db_password
  s3_bucket_name  = aws_s3_bucket.private_bucket.id
  aws_region      = var.region
  environment     = var.environment
})

  tags = {
    Name        = "${var.project_name}-app-server-${var.environment}"
    Environment = var.environment
    Project     = var.project_name
    AMI_ID      = var.custom_ami_id != "" ? var.custom_ami_id : data.aws_ami.custom_ami.id
    CloudWatch  = "Enabled"
  }

  lifecycle {
    create_before_destroy = true
  }
}

# =========================================
# CloudWatch Log Group
# =========================================
resource "aws_cloudwatch_log_group" "app_logs" {
  name              = "/aws/ec2/csye6225-webapp"
  retention_in_days = 7

  tags = {
    Name        = "CSYE6225-App-Logs"
    Environment = var.environment
    Project     = var.project_name
  }
}