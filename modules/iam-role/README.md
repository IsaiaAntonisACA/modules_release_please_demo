# IAM Role Module

Terraform module to provision an AWS IAM role with support for assume role policies, attached managed policies, and optional inline policies.

## Usage

```hcl
data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

module "iam_role" {
  source = "./modules/iam-role"

  role_name          = "my-app-execution-role"
  role_description   = "IAM role for app execution on EC2"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  ]

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `role_name` | Name of the IAM role | `string` | n/a | yes |
| `assume_role_policy` | Assume role policy JSON document | `string` | n/a | yes |
| `role_path` | Path to the IAM role | `string` | `"/"` | no |
| `role_description` | Description of the role | `string` | `null` | no |
| `managed_policy_arns` | List of managed policy ARNs | `list(string)` | `[]` | no |
| `inline_policy` | Inline policy JSON document | `string` | `null` | no |
| `max_session_duration` | Max session duration in seconds | `number` | `3600` | no |
| `permissions_boundary` | ARN of the permissions boundary policy | `string` | `null` | no |
| `tags` | Map of tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `role_arn` | ARN of the IAM role |
| `role_name` | Name of the IAM role |
| `role_id` | ID of the IAM role |
| `role_unique_id` | Unique ID assigned by AWS |
