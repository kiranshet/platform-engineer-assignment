
output "drift_detected" {
  description = "Boolean indicating whether AMI drift exists"
  value       = local.drift_detected
}

output "drift_status" {
  description = "Human-readable AMI drift detection status"
  value       = local.drift_status
}

