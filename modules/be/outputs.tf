# 環境のルートモジュールが、デプロイの workflow が読む出力に差し替える
output "url" {
  description = "BE の URL（前段 CloudFront の HTTPS。read-outputs・smoke・system-test が読む）"
  value       = "https://${aws_cloudfront_distribution.be.domain_name}"
}

output "instance_id" {
  description = "BE の EC2 のインスタンスの ID（deploy-be が読む）"
  value       = aws_instance.be.id
}

output "artifact_bucket_name" {
  description = "BE の配布物を置く S3 バケット名（deploy-be が読む）"
  value       = aws_s3_bucket.artifact.bucket
}
