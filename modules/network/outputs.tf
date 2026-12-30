# BE のモジュール（RES-5・RES-7）がホストとセキュリティグループを置くために読む
output "vpc_id" {
  description = "BE のネットワーク基盤の VPC の ID"
  value       = aws_vpc.this.id
}

output "subnet_id" {
  description = "BE のホストを置く公開サブネットの ID"
  value       = aws_subnet.public.id
}
