# Terraform AWS Modules

This directory contains reusable Terraform modules for AWS infrastructure:

- **[`s3-bucket`](./s3-bucket)**: Configures an Amazon S3 bucket with default server-side encryption, versioning, and public access blocks.
- **[`vpc`](./vpc)**: Provisions a standard AWS VPC with customizable public and private subnets, route tables, and an Internet Gateway.
- **[`iam-role`](./iam-role)**: Provisions an AWS IAM role with support for assume role policies, AWS managed policies, and inline policies.
