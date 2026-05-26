# -----------------------------------------------------
# Atom: IAM Instance Profile
# Creates an IAM instance profile for EC2 role assumption.
# -----------------------------------------------------
resource "aws_iam_instance_profile" "this" {
  count = module.this.enabled ? 1 : 0

  name = module.this.id
  role = var.role_name
  path = var.path

  tags = local.tags
}
