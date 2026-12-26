output "ami_id" {
  value       = data.aws_ami.joindevops.id
  sensitive   = false
  description = "joindevops ami id"  
}
