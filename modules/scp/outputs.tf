output "scp_id" {
  description = "ID созданной SCP"
  value       = aws_organizations_policy.this.id
}
