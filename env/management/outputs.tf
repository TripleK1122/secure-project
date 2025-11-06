output "scp_dev" {
  value = {
    dev_ou_id = aws_organizations_organizational_unit.dev.id
    attached_policies = [
      module.scp_restrict_region.policy_name
    ]
  }
}

output "scp_prod" {
  value = {
    prod_ou_id = aws_organizations_organizational_unit.prod.id
    attached_policies = [
      module.scp_require_tags.policy_name
    ]
  }
}
