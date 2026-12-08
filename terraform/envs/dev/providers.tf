provider "aws" {
  region              = var.region
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      project    = "rewardstream"
      managed-by = "terraform"
      env        = "dev"
      root       = "envs/dev"
    }
  }
}
