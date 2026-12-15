# S3 Bucket Module

Terraform module to provision an Amazon S3 bucket with sensible production defaults, including server-side encryption, versioning, and public access blocking.

## Usage

```hcl
module "s3_bucket" {
  source = "./modules/s3-bucket"

  bucket_name        = "my-app-secure-bucket"
  enable_versioning  = true

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `bucket_name` | Name of the bucket | `string` | n/a | yes |
| `enable_versioning` | Enable bucket versioning | `bool` | `true` | no |
| `force_destroy` | Allow bucket deletion when non-empty | `bool` | `false` | no |
| `sse_algorithm` | Server-side encryption algorithm | `string` | `"AES256"` | no |
| `kms_master_key_id` | KMS key ID for SSE-KMS | `string` | `null` | no |
| `bucket_key_enabled` | Enable S3 Bucket Keys for KMS | `bool` | `true` | no |
| `block_public_acls` | Block public ACLs | `bool` | `true` | no |
| `block_public_policy` | Block public bucket policies | `bool` | `true` | no |
| `ignore_public_acls` | Ignore public ACLs | `bool` | `true` | no |
| `restrict_public_buckets` | Restrict public bucket policies | `bool` | `true` | no |
| `tags` | Map of tags | `map(string)` | `{}` | no |
| `lifecycle_rules` | List of lifecycle rules | `list(object)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| `bucket_id` | Name of the bucket |
| `bucket_arn` | ARN of the bucket |
| `bucket_domain_name` | Bucket domain name |
| `bucket_regional_domain_name` | Bucket regional domain name |
