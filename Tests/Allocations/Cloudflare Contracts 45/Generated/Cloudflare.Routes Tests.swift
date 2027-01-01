#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_45
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts45.CustomCsrs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomCsrs.List.route) }
            Self.record("CloudflareContracts45.CustomCsrs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomCsrs.Create.route) }
            Self.record("CloudflareContracts45.CustomCsrs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomCsrs.Get.route) }
            Self.record("CloudflareContracts45.CustomCsrs.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomCsrs.Delete.route) }
            Self.record("CloudflareContracts45.CustomNs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomNs.List.route) }
            Self.record("CloudflareContracts45.CustomNs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomNs.Create.route) }
            Self.record("CloudflareContracts45.CustomPages.Assets.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Assets.List.route) }
            Self.record("CloudflareContracts45.CustomPages.Assets.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Assets.Create.route) }
            Self.record("CloudflareContracts45.CustomPages.Assets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Assets.Get.route) }
            Self.record("CloudflareContracts45.CustomPages.Assets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Assets.Replace.route) }
            Self.record("CloudflareContracts45.CustomPages.Assets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Assets.Delete.route) }
            Self.record("CloudflareContracts45.CustomPages.PreviewTokens.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.PreviewTokens.Create.route) }
            Self.record("CloudflareContracts45.CustomPages.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.List.route) }
            Self.record("CloudflareContracts45.CustomPages.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Get.route) }
            Self.record("CloudflareContracts45.CustomPages.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.CustomPages.Replace.route) }
            Self.record("CloudflareContracts45.DnsRecords.Usage.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.DnsRecords.Usage.Get.route) }
            Self.record("CloudflareContracts45.DnsSettings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.DnsSettings.Get.route) }
            Self.record("CloudflareContracts45.DnsSettings.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts45.DnsSettings.Update.route) }
            Self.record("CloudflareContracts45.Email.Routing.Rules.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Email.Routing.Rules.List.route) }
            Self.record("CloudflareContracts45.Entitlements.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Entitlements.List.route) }
            Self.record("CloudflareContracts45.Firewall.AccessRules.Rules.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.AccessRules.Rules.List.route) }
            Self.record("CloudflareContracts45.Firewall.AccessRules.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.AccessRules.Rules.Create.route) }
            Self.record("CloudflareContracts45.Firewall.AccessRules.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.AccessRules.Rules.Get.route) }
            Self.record("CloudflareContracts45.Firewall.AccessRules.Rules.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.AccessRules.Rules.Update.route) }
            Self.record("CloudflareContracts45.Firewall.AccessRules.Rules.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.AccessRules.Rules.Delete.route) }
            Self.record("CloudflareContracts45.Firewall.PayloadLogging.Key.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.PayloadLogging.Key.Get.route) }
            Self.record("CloudflareContracts45.Firewall.PayloadLogging.Key.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.PayloadLogging.Key.Replace.route) }
            Self.record("CloudflareContracts45.Firewall.PayloadLogging.Key.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Firewall.PayloadLogging.Key.Delete.route) }
            Self.record("CloudflareContracts45.Intel.Sinkholes.Ingresses.List.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Intel.Sinkholes.Ingresses.List.route) }
            Self.record("CloudflareContracts45.LoadBalancers.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.List.route) }
            Self.record("CloudflareContracts45.LoadBalancers.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.Create.route) }
            Self.record("CloudflareContracts45.LoadBalancers.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.Get.route) }
            Self.record("CloudflareContracts45.LoadBalancers.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.Replace.route) }
            Self.record("CloudflareContracts45.LoadBalancers.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.Update.route) }
            Self.record("CloudflareContracts45.LoadBalancers.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.LoadBalancers.Delete.route) }
            Self.record("CloudflareContracts45.Logpush.Datasets.Fields.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Logpush.Datasets.Fields.Get.route) }
            Self.record("CloudflareContracts45.Logpush.Datasets.Jobs.List.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Logpush.Datasets.Jobs.List.route) }
            Self.record("CloudflareContracts45.Logpush.Jobs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Jobs.List.route) }
            Self.record("CloudflareContracts45.Logpush.Jobs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Jobs.Create.route) }
            Self.record("CloudflareContracts45.Logpush.Jobs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Jobs.Get.route) }
            Self.record("CloudflareContracts45.Logpush.Jobs.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Jobs.Replace.route) }
            Self.record("CloudflareContracts45.Logpush.Jobs.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Jobs.Delete.route) }
            Self.record("CloudflareContracts45.Logpush.Ownership.Validate.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Ownership.Validate.Create.route) }
            Self.record("CloudflareContracts45.Logpush.Ownership.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Ownership.Create.route) }
            Self.record("CloudflareContracts45.Logpush.Validate.Destination.Exists.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts45.Logpush.Validate.Destination.Exists.Create.route)
            }
            Self.record("CloudflareContracts45.Logpush.Validate.Destination.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Validate.Destination.Create.route) }
            Self.record("CloudflareContracts45.Logpush.Validate.Origin.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logpush.Validate.Origin.Create.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.Available.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.Available.List.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.List.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.Get.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.Replace.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Datasets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Datasets.Delete.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Query.Sql.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Query.Sql.List.route) }
            Self.record("CloudflareContracts45.Logs.Explorer.Query.Sql.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Logs.Explorer.Query.Sql.Create.route) }
            Self.record("CloudflareContracts45.Media.Usage.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Media.Usage.List.route) }
            Self.record("CloudflareContracts45.Monetization.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Monetization.Get.route) }
            Self.record("CloudflareContracts45.Monetization.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Monetization.Create.route) }
            Self.record("CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.List.route)
            }
            Self.record("CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Get.route) }
            Self.record("CloudflareContracts45.Rulesets.Phases.Entrypoint.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Phases.Entrypoint.Get.route) }
            Self.record("CloudflareContracts45.Rulesets.Phases.Entrypoint.Replace.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Phases.Entrypoint.Replace.route) }
            Self.record("CloudflareContracts45.Rulesets.Rules.Create.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Rules.Create.route) }
            Self.record("CloudflareContracts45.Rulesets.Rules.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Rules.Update.route) }
            Self.record("CloudflareContracts45.Rulesets.Rules.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Rules.Delete.route) }
            Self.record("CloudflareContracts45.Rulesets.Versions.ByTag.Get.route", expected: 6) { Benchmark.consume(CloudflareContracts45.Rulesets.Versions.ByTag.Get.route) }
            Self.record("CloudflareContracts45.Rulesets.Versions.List.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Versions.List.route) }
            Self.record("CloudflareContracts45.Rulesets.Versions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Versions.Get.route) }
            Self.record("CloudflareContracts45.Rulesets.Versions.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts45.Rulesets.Versions.Delete.route) }
            Self.record("CloudflareContracts45.Rulesets.List.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Rulesets.List.route) }
            Self.record("CloudflareContracts45.Rulesets.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Rulesets.Create.route) }
            Self.record("CloudflareContracts45.Rulesets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Rulesets.Get.route) }
            Self.record("CloudflareContracts45.Rulesets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Rulesets.Replace.route) }
            Self.record("CloudflareContracts45.Rulesets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts45.Rulesets.Delete.route) }
        }
    }
#endif
