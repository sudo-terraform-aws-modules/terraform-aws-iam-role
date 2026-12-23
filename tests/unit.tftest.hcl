# Unit tests run against mock providers, so they need no AWS credentials.

mock_provider "aws" {
  mock_data "aws_iam_policy_document" {
    defaults = {
      json = "{}"
    }
  }
}
mock_provider "random" {}

variables {
  name = "unit-test"
}

run "random_external_id_by_default" {
  command = plan

  assert {
    condition     = length(random_password.this) == 1 && local.condition[0].variable == "sts:ExternalId"
    error_message = "The trust policy must require a generated ExternalId by default."
  }
}

run "service_role_without_condition" {
  command = plan

  variables {
    condition           = []
    principals          = ["ec2.amazonaws.com", "arn:aws:iam::123456789012:root"]
    managed_policy_arns = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  }

  assert {
    condition     = length(random_password.this) == 0 && length(local.condition) == 0
    error_message = "An empty condition must disable the ExternalId."
  }

  assert {
    condition     = local.principals[0].type == "Service" && local.principals[1].type == "AWS"
    error_message = "Principal types must be derived from their format."
  }

  assert {
    condition     = length(aws_iam_role_policy_attachment.managed) == 1
    error_message = "Managed policies must be attached."
  }
}

run "disabled" {
  command = plan

  variables {
    enabled   = false
    condition = []
  }

  assert {
    condition     = length(aws_iam_role.this) == 0 && output.arn == null
    error_message = "Nothing must be created when disabled."
  }
}

run "rejects_long_session" {
  command = plan

  variables {
    maximum_session_duration = 50000
  }

  expect_failures = [var.maximum_session_duration]
}
