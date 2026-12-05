module "s3_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "~> 5.0"                         # check the registry page: see note below

  bucket        = "madan-registry-lab-0512" # must be globally unique; NOT the backend bucket
  force_destroy = true                        # lab only: lets destroy delete a non-empty bucket

  versioning = {
    enabled = true
  }

  tags = {
    Environment = "lab"
    ManagedBy   = "terraform"
  }
}
