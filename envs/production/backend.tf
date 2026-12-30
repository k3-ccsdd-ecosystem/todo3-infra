# backend の bucket は書かず、terraform init -backend-config="bucket=<state のバケット>" で渡す
# （CI は secret TF_STATE_BUCKET）。region は backend では変数を使えないため直書きする
terraform {
  backend "s3" {
    key          = "todo3-infra/production/terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true
  }
}
