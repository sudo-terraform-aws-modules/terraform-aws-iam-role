<!-- prettier-ignore-start -->
# terraform-aws-iam-role

| [![Terraform CI](https://github.com/sudo-terraform-aws-modules/terraform-aws-iam-role/actions/workflows/main.yml/badge.svg)](https://github.com/sudo-terraform-aws-modules/terraform-aws-iam-role/actions/workflows/main.yml) | [![Terraform](https://img.shields.io/badge/terraform-%3E%3D1.3.0-7B42BC?logo=terraform)](versions.tf) | [![AWS provider](https://img.shields.io/badge/aws%20provider-%3E%3D6.0.0-FF9900)](versions.tf) | [![License](https://img.shields.io/github/license/sudo-terraform-aws-modules/terraform-aws-iam-role)](LICENSE) |
| --- | --- | --- | --- |

<img width="600" alt="SUDO x AWS" src="https://github.com/user-attachments/assets/f7044ff9-afce-4811-91c6-2f3c95635abb" />

Creates an AWS IAM Role with a configurable trust policy, optional ExternalId condition, and policy attachments.

## Usage

### Basic Role (EC2 service principal)

```hcl
module "iam_role" {
  source  = "sudo-terraform-aws-modules/iam-role/aws"
  version = "2.0.0"

  name       = "my-ec2-role"
  principals = ["ec2.amazonaws.com"]
  condition  = []

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  ]
}
```

### ECS Task Execution Role

```hcl
module "ecs_execution_role" {
  source  = "sudo-terraform-aws-modules/iam-role/aws"
  version = "2.0.0"

  name       = "ecs-execution-role"
  principals = ["ecs-tasks.amazonaws.com"]
  condition  = []

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  ]

  tags = { Environment = "prod" }
}
```

### Cross-Account Role with ExternalId

```hcl
module "cross_account_role" {
  source  = "sudo-terraform-aws-modules/iam-role/aws"
  version = "2.0.0"

  name       = "cross-account-role"
  principals = ["arn:aws:iam::123456789012:root"]

  # Omit condition entirely to auto-generate a random ExternalId (recommended)
  # Or pass a specific external_id:
  external_id = "my-secret-id"

  custom_policy_arns = [aws_iam_policy.my_policy.arn]
}
```

### Disable ExternalId (service-to-service trust)

```hcl
module "lambda_role" {
  source  = "sudo-terraform-aws-modules/iam-role/aws"
  version = "2.0.0"

  name       = "lambda-role"
  principals = ["lambda.amazonaws.com"]
  condition  = []   # pass empty list to disable ExternalId

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  ]
}
```

See [examples/minimal](examples/minimal) and [examples/complete](examples/complete).

## Things to know before you apply

**Roles for AWS services need `condition = []`.** Without it the trust policy requires an `sts:ExternalId`, which AWS services do not send, so they cannot assume the role.

**The default ExternalId is random.** Version 1.x used `CHANGEME`. Set `external_id` to share a known value with a third party.

<!-- prettier-ignore-end -->

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.1.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.1.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.custom](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [random_password.this](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |
| [random_string.this](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |
| [aws_iam_policy_document.assume_role_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_condition"></a> [condition](#input\_condition) | (optional) Trust policy conditions. Pass an empty list [] to disable the default ExternalId condition. | <pre>list(object({<br/>    test     = string<br/>    variable = string<br/>    values   = list(string)<br/>  }))</pre> | `null` | no |
| <a name="input_custom_policy_arns"></a> [custom\_policy\_arns](#input\_custom\_policy\_arns) | (optional) ARNs of customer-managed policies to attach to the role. | `list(string)` | `[]` | no |
| <a name="input_description"></a> [description](#input\_description) | (optional) IAM role description. | `string` | `null` | no |
| <a name="input_enabled"></a> [enabled](#input\_enabled) | (optional) Set to false to disable resource creation entirely. Default: true | `bool` | `true` | no |
| <a name="input_external_id"></a> [external\_id](#input\_external\_id) | (optional) Explicit ExternalId value for the trust policy. Conflicts with condition. When neither is set, a random ExternalId is generated automatically. | `string` | `null` | no |
| <a name="input_managed_policy_arns"></a> [managed\_policy\_arns](#input\_managed\_policy\_arns) | (optional) ARNs of AWS-managed policies to attach to the role. | `list(string)` | `[]` | no |
| <a name="input_maximum_session_duration"></a> [maximum\_session\_duration](#input\_maximum\_session\_duration) | (optional) Maximum session duration in seconds. Default: 3600 | `number` | `3600` | no |
| <a name="input_name"></a> [name](#input\_name) | (optional) IAM role name. Conflicts with name\_prefix. Default: randomly generated | `string` | `null` | no |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | (optional) IAM role name prefix. Conflicts with name. | `string` | `null` | no |
| <a name="input_path"></a> [path](#input\_path) | (optional) IAM role path. Default: / | `string` | `"/"` | no |
| <a name="input_permissions_boundary"></a> [permissions\_boundary](#input\_permissions\_boundary) | (optional) ARN of the permissions boundary policy to attach to the role. | `string` | `null` | no |
| <a name="input_principals"></a> [principals](#input\_principals) | (optional) List of principals to trust. Use full ARNs for AWS principals (treated as AWS type) or service names like 'ec2.amazonaws.com' (treated as Service type). | `list(string)` | <pre>[<br/>  "ec2.amazonaws.com"<br/>]</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (optional) Tags to apply to the IAM role. | `map(string)` | `{}` | no |
| <a name="input_trusted_role_actions"></a> [trusted\_role\_actions](#input\_trusted\_role\_actions) | (optional) STS actions allowed in the trust policy. Default: [sts:AssumeRole] | `list(string)` | <pre>[<br/>  "sts:AssumeRole"<br/>]</pre> | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_arn"></a> [arn](#output\_arn) | IAM Role ARN |
| <a name="output_name"></a> [name](#output\_name) | IAM Role name |
| <a name="output_path"></a> [path](#output\_path) | IAM Role path |
| <a name="output_unique_id"></a> [unique\_id](#output\_unique\_id) | Stable and unique string identifying the IAM Role |
<!-- END_TF_DOCS -->
