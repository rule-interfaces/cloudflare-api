#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_11
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Accounts.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdRequest.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdRequest.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdIpAddress.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.DeleteAccountIdAddressMapIdIpAddress.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdRequest.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdRequest.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdMemberZoneId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.DeleteAccountIdAddressMapIdMemberZoneId.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.List.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Create.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Get.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Update.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.AddressMaps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.AddressMaps.Delete.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Leases.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Leases.List.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.LoaDocuments.Download.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.LoaDocuments.Download.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.LoaDocuments.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.LoaDocuments.List.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.LoaDocuments.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.LoaDocuments.Create.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.List.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Create.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Get.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Update.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Delete.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.Prefixes.Validate.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Prefixes.Validate.route) }
            Self.record("CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.Addressing.Services.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.Addressing.Services.List.route) }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Sessions.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Sessions.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Ingest.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Ingest.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Recall.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Recall.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Remember.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Remember.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Summary.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Summary.route)
            }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.List.route) }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Create.route) }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AgentMemory.Namespaces.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AgentMemory.Namespaces.Delete.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.CreditBalance.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.CreditBalance.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.InvoicePreview.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.InvoicePreview.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Limits.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Limits.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Create.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.List.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.List.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.CustomProviders.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.CustomProviders.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.List.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.List.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Request.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Request.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Response.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Response.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.List.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Delete.route", expected: 6) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Delete.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayId.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayIdId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayIdId.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.List.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Replace.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Test.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Test.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Get.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Deployments.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdQuery.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdVersionId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Versions.GetAccountIdGatewayIdIdVersionId.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdQuery.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Create.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.GetAccountIdGatewayIdId.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Update.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Delete.route)
            }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Url.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.List.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.List.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Create.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Replace.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.Gateways.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.Gateways.Delete.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.LoggingState.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.LoggingState.Get.route) }
            Self.record("CloudflareContracts11.Accounts.AiGateway.LoggingState.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts11.Accounts.AiGateway.LoggingState.Update.route) }
        }
    }
#endif
