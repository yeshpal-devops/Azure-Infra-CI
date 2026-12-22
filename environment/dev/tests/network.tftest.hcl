mock_provider "azurerm" {}

run "network_baseline" {
  command = plan

  variables {
    subscription_id = "00000000-0000-0000-0000-000000000000"
  }

  assert {
    condition     = !module.vnet.subnet_default_outbound_access_enabled
    error_message = "The workload subnet must disable default outbound access."
  }

  assert {
    condition     = module.vnet.ingress_rule_count == 1
    error_message = "The initial network should have one explicit inbound deny rule."
  }
}

run "reject_invalid_subscription" {
  command = plan

  variables {
    subscription_id = "not-a-subscription"
  }

  expect_failures = [var.subscription_id]
}
