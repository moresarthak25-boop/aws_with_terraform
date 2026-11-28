output "hosted_zone_id" {
  description = "Route 53 hosted zone ID"
  value       = module.dns_module.hostedzone_id
}