output "ec2-id" {
  description = "value of the EC2 instance ID"
  value       = aws_instance.ec2_instance.id
}

output "ec2-arn" {
  description = "value of the EC2 instance ARN"
  value       = aws_instance.ec2_instance.arn
}

output "ami-id" {
  description = "value of the AMI ID used for the EC2 instance"
  value       = aws_instance.ec2_instance.ami
}