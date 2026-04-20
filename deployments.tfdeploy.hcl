



deployment_auto_approve "auto_approve_all" {
  check {
    condition = context.plan.applyable
    reason    = "Plan is not applyable."
  }
}
