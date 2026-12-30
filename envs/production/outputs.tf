output "fe_bucket_name" {
  description = "FE の配信元の S3 バケット名（deploy-fe が読む）"
  value       = module.fe.bucket_name
}

output "fe_distribution_id" {
  description = "FE の CloudFront の配信の ID（deploy-fe が読む）"
  value       = module.fe.distribution_id
}

output "fe_url" {
  description = "FE の URL（smoke と system-test が読む）"
  value       = "https://${module.fe.distribution_domain_name}"
}

# 次の 3 つは BE のモジュール（RES-4・RES-5・RES-9）の Issue が module.be の値に差し替える。
# 番号の最も小さい RES の Issue（RES-1）が、デプロイの workflow が読む出力の名前を先に用意する
output "be_url" {
  description = "BE の URL（read-outputs・smoke・system-test が読む）"
  value       = ""
}

output "be_instance_id" {
  description = "BE の EC2 のインスタンスの ID（deploy-be が読む）"
  value       = ""
}

output "be_artifact_bucket_name" {
  description = "BE の配布物を置く S3 バケット名（deploy-be が読む）"
  value       = ""
}
