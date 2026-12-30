output "browser_application_id" {
  description = "ブラウザのアプリ（SLI-1）のアプリケーション ID。デプロイの workflow が fe のビルドへ渡す"
  value       = newrelic_browser_application.fe.application_id
}

output "browser_license_key" {
  description = "ブラウザエージェントのライセンスキー。公開の配信物に入る値で、アカウント ID と trustKey を含めない（js_config の licenseKey だけを取り出す）"
  value       = jsondecode(newrelic_browser_application.fe.js_config).licenseKey
}
