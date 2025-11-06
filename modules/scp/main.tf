# === Создание SCP ===
resource "aws_organizations_policy" "this" {
  name        = var.name
  description = var.description
  type        = "SERVICE_CONTROL_POLICY"
  content     = var.policy_json
}

# === Привязка SCP к OU ===
resource "aws_organizations_policy_attachment" "this" {
  policy_id = aws_organizations_policy.this.id
  target_id = var.target_ou_id
}

output "policy_id" {
  description = "ID созданной SCP"
  value       = aws_organizations_policy.this.id
}

output "policy_name" {
  description = "Имя SCP"
  value       = aws_organizations_policy.this.name
}

output "policy_arn" {
  description = "ARN SCP"
  value       = aws_organizations_policy.this.arn
}
