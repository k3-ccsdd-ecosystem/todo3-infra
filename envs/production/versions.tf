terraform {
  required_version = ">= 1.14, < 2.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0, < 7.0"
    }
    newrelic = {
      source  = "newrelic/newrelic"
      version = ">= 3.102, < 4.0"
    }
  }
}

provider "aws" {
  region = local.region

  default_tags {
    tags = {
      Project     = local.name_prefix
      Environment = local.environment
      ManagedBy   = "terraform"
      Stack       = "envs/production"
    }
  }
}

# New Relic の認証の値（アカウント ID、キー、リージョン）はコードに書かない。
# plan と apply の job が環境変数 NEW_RELIC_API_KEY・NEW_RELIC_ACCOUNT_ID・NEW_RELIC_REGION で渡す
provider "newrelic" {
}
