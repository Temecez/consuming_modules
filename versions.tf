terraform {
  # >= 1.8: module sources are built from locals (module_versions.tf).
  required_version = ">= 1.8.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # No backend block: Spacelift manages state for each stack and injects its
  # own backend at run time (state-credentials.tf). Declaring one here causes
  # "Duplicate backend configuration".
}
