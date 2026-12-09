# The ONE place module versions are pinned. Every module block builds its
# source from these locals, so bumping a bundle is a one-line change here.
#
# Module sources must be known before anything else is evaluated, so these
# locals may only use literals and other static locals: no data sources,
# resources or module outputs. Needs OpenTofu >= 1.8 (what Spacelift runs) or a
# Terraform release that supports variables in module sources.
#
# After changing a version, run `init -upgrade` to fetch the new modules.
locals {
  modules_repo = "git::https://github.com/Temecez/temecez_modules.git"

  module_versions = {
    aws = "aws/v2.0.0"
  }

  # Usage: source = "${local.aws_modules}/s3-bucket?ref=${local.module_versions.aws}"
  aws_modules = "${local.modules_repo}//modules/aws"
}
