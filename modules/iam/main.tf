resource "aws_iam_role" "devops_role" {
  name = "${var.environment}-DevOpsRole"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

resource "aws_iam_policy" "boundary_policy" {
  name        = "${var.environment}-Boundary"
  description = "IAM Boundary Policy to limit privilege escalation"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Deny"
      Action = [
        "iam:*AccessKey*",
        "iam:*LoginProfile*",
        "iam:PassRole"
      ]
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "boundary_attach" {
  role       = aws_iam_role.devops_role.name
  policy_arn = aws_iam_policy.boundary_policy.arn
}
