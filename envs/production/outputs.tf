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

output "be_url" {
  description = "BE の URL（read-outputs・smoke・system-test が読む）"
  value       = module.be.url
}

output "be_instance_id" {
  description = "BE の EC2 のインスタンスの ID（deploy-be が読む）"
  value       = module.be.instance_id
}

output "be_artifact_bucket_name" {
  description = "BE の配布物を置く S3 バケット名（deploy-be が読む）"
  value       = module.be.artifact_bucket_name
}

output "browser_application_id" {
  description = "ブラウザのアプリのアプリケーション ID（read-outputs が build-fe の VITE_NEW_RELIC_APPLICATION_ID へ渡す）"
  value       = module.monitoring.browser_application_id
}

output "browser_license_key" {
  description = "ブラウザエージェントのライセンスキー（read-outputs が build-fe の VITE_NEW_RELIC_LICENSE_KEY へ渡す）"
  value       = module.monitoring.browser_license_key
}
