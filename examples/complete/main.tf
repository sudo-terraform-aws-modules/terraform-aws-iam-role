provider "aws" {
  region = "eu-west-1"
}

data "aws_partition" "current" {}

module "iam_role" {
  source = "../../"

  name                     = "example-complete"
  description              = "Read-only access for a trusted account"
  path                     = "/examples/"
  principals               = ["arn:${data.aws_partition.current.partition}:iam::${var.trusted_account_id}:root"]
  external_id              = var.external_id
  maximum_session_duration = 3600

  managed_policy_arns = [
    "arn:${data.aws_partition.current.partition}:iam::aws:policy/ReadOnlyAccess"
  ]

  tags = {
    Environment = "STG"
  }
}
