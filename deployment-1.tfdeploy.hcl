deployment_group "deployment-1_group" {
  auto_approve_checks = [
    deployment_auto_approve.auto_approve_all
  ]
}

deployment "deployment-1" {
  inputs = {
    run_id                 = "deployment-1"

  }

  deployment_group = deployment_group.deployment-1_group
}

publish_output "deployment-1_outputs" {
  description = "Published outputs for deployment-1"
  value       = deployment.deployment-1.component_outputs
}
