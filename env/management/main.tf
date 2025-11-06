data "aws_organizations_organization" "main" {}

resource "aws_organizations_organizational_unit" "dev" {
  name      = "Development"
  parent_id = data.aws_organizations_organization.main.roots[0].id
}

resource "aws_organizations_organizational_unit" "prod" {
  name      = "Production"
  parent_id = data.aws_organizations_organization.main.roots[0].id
}

# === Применяем SCP для DEV ===
module "scp_restrict_region" {
  source       = "../../modules/scp"
  name         = "RestrictRegion"
  description  = "Allow only us-east-1 region"
  policy_json  = file("../../modules/scp/policies/restrict_region.json")
  target_ou_id = aws_organizations_organizational_unit.dev.id
}

# === Применяем SCP для PROD ===
module "scp_require_tags" {
  source       = "../../modules/scp"
  name         = "RequireTags"
  description  = "Require Environment and Owner tags"
  policy_json  = file("../../modules/scp/policies/require_tags.json")
  target_ou_id = aws_organizations_organizational_unit.prod.id
}
