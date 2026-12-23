provider "aws" {
  region = "eu-west-1"
}

module "iam_role" {
  source = "../../"

  name       = "example-minimal"
  principals = ["ec2.amazonaws.com"]
  condition  = []
}
