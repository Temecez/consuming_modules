data "aws_caller_identity" "current" {}

locals {
  # Bucket names are global; the account ID keeps them unique.
  name_prefix = "temecez-poc-${var.environment}-${data.aws_caller_identity.current.account_id}"

  # Tags every module call passes. aws modules >= v2.0.0 require `repository`.
  module_tags = {
    repository = "https://github.com/Temecez/consuming_modules"
  }
}

# Module versions are pinned once, in module_versions.tf. The version is
# promoted across environments by the pipeline: try it in dev from a branch,
# and test/prod pick it up once it's merged to main.
module "logs_bucket" {
  source = "${local.aws_modules}/s3-bucket?ref=${local.module_versions.aws}"

  bucket_name   = "${local.name_prefix}-${var.region}"
  force_destroy = var.bucket_force_destroy

  tags = merge(local.module_tags, {
    purpose = "logs"
  })
}
