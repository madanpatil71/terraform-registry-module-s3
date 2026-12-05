# Where state is stored.
# Local backend: creates terraform.tfstate in this folder on the first apply.
# (Swap to an S3 backend later; changing backends needs `terraform init -migrate-state`.)
terraform {
  backend "s3" {
    bucket       = "backend-s3-modules"   # must ALREADY exist
    key          = "labs/s3-registry/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
