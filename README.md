# Lab: Using a public registry module (S3)

Creates a versioned, private S3 bucket using the `terraform-aws-modules/s3-bucket/aws` registry module.

## What it shows
- Root vs child module: this folder is the root; the registry code (downloaded to `.terraform/modules`) is the child
- Registry source pinned with `version = "~> 5.0"`
- Passing values into the module (`bucket`, `versioning`, `tags`)
- Reading module outputs (`module.s3_bucket.s3_bucket_arn`) and re-exporting them from the root
- Remote state in S3 with native locking (`use_lockfile = true`)

## Usage
terraform init
terraform plan
terraform apply
terraform output
terraform destroy

## Notes
- The backend bucket must exist before `init` and must not be managed by this configuration.
- `force_destroy = true` is for lab use only.
