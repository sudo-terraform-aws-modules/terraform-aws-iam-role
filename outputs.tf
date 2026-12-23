output "arn" {
  value       = try(aws_iam_role.this[0].arn, null)
  description = "IAM Role ARN"
}

output "name" {
  value       = try(aws_iam_role.this[0].name, null)
  description = "IAM Role name"
}

output "path" {
  value       = try(aws_iam_role.this[0].path, null)
  description = "IAM Role path"
}

output "unique_id" {
  value       = try(aws_iam_role.this[0].unique_id, null)
  description = "Stable and unique string identifying the IAM Role"
}
