output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "instance_profile_arn" {
  description = "ARN of the instance profile"
  value       = try(aws_iam_instance_profile.this[0].arn, null)
}

output "instance_profile_name" {
  description = "Name of the instance profile"
  value       = try(aws_iam_instance_profile.this[0].name, null)
}

output "instance_profile_id" {
  description = "ID of the instance profile"
  value       = try(aws_iam_instance_profile.this[0].id, null)
}
