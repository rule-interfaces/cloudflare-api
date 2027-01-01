#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_38
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts38.Zones.Filters.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.List.route) }
            Self.record("CloudflareContracts38.Zones.Filters.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.Create.route) }
            Self.record("CloudflareContracts38.Zones.Filters.ReplaceZoneIdRequest.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.ReplaceZoneIdRequest.route) }
            Self.record("CloudflareContracts38.Zones.Filters.DeleteZoneIdQuery.route", expected: 5) { Benchmark.consume(CloudflareContracts38.Zones.Filters.DeleteZoneIdQuery.route) }
            Self.record("CloudflareContracts38.Zones.Filters.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.Get.route) }
            Self.record("CloudflareContracts38.Zones.Filters.ReplaceZoneIdFilterId.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.ReplaceZoneIdFilterId.route) }
            Self.record("CloudflareContracts38.Zones.Filters.DeleteZoneIdFilterId.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Filters.DeleteZoneIdFilterId.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.AccessRules.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Create.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Update.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Lockdowns.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Lockdowns.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Lockdowns.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Lockdowns.Create.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Lockdowns.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Lockdowns.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Lockdowns.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Lockdowns.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Lockdowns.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Lockdowns.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Replace.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Delete.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.Create.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRequest.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRequest.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRequest.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRuleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.ReplaceZoneIdRuleId.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRuleId.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.UpdateZoneIdRuleId.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRuleId.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Rules.DeleteZoneIdRuleId.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.UaRules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.UaRules.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.UaRules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.UaRules.Create.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.UaRules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.UaRules.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.UaRules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.UaRules.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.UaRules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.UaRules.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdQuery.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Overrides.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Create.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdOverridesId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Overrides.GetZoneIdOverridesId.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Overrides.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Overrides.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Overrides.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Update.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.List.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.List.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Get.route) }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Update.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdQuery.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdPackageId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdPackageId.route)
            }
            Self.record("CloudflareContracts38.Zones.Firewall.Waf.Packages.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Firewall.Waf.Packages.Update.route) }
            Self.record("CloudflareContracts38.Zones.FraudDetection.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.FraudDetection.Settings.Get.route) }
            Self.record("CloudflareContracts38.Zones.FraudDetection.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.FraudDetection.Settings.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Preview.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Preview.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts38.Zones.Healthchecks.Preview.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Preview.Get.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Preview.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Preview.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.List.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Create.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Get.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Update.route) }
            Self.record("CloudflareContracts38.Zones.Healthchecks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Healthchecks.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Hold.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hold.Get.route) }
            Self.record("CloudflareContracts38.Zones.Hold.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hold.Create.route) }
            Self.record("CloudflareContracts38.Zones.Hold.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hold.Update.route) }
            Self.record("CloudflareContracts38.Zones.Hold.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hold.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Hostnames.Settings.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hostnames.Settings.List.route) }
            Self.record("CloudflareContracts38.Zones.Hostnames.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hostnames.Settings.Get.route) }
            Self.record("CloudflareContracts38.Zones.Hostnames.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hostnames.Settings.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Hostnames.Settings.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Hostnames.Settings.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Images.V1.Flows.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Images.V1.Flows.Get.route) }
            Self.record("CloudflareContracts38.Zones.Images.V1.Flows.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Images.V1.Flows.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Create.route) }
            Self.record("CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Get.route) }
            Self.record("CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses.Delete.route) }
            Self.record("CloudflareContracts38.Zones.KeylessCertificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.KeylessCertificates.List.route) }
            Self.record("CloudflareContracts38.Zones.KeylessCertificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.KeylessCertificates.Create.route) }
            Self.record("CloudflareContracts38.Zones.KeylessCertificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.KeylessCertificates.Get.route) }
            Self.record("CloudflareContracts38.Zones.KeylessCertificates.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.KeylessCertificates.Update.route) }
            Self.record("CloudflareContracts38.Zones.KeylessCertificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.KeylessCertificates.Delete.route) }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.List.route)
            }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Create.route)
            }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Get.route)
            }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Replace.route)
            }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Delete.route)
            }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Get.route) }
            Self.record("CloudflareContracts38.Zones.LeakedCredentialChecks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LeakedCredentialChecks.Create.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.List.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.Create.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.Get.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.Replace.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.Update.route) }
            Self.record("CloudflareContracts38.Zones.LoadBalancers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.LoadBalancers.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Datasets.Fields.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Datasets.Fields.Get.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Datasets.Jobs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Datasets.Jobs.List.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Edge.Jobs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Edge.Jobs.List.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Edge.Jobs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Edge.Jobs.Create.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Jobs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Jobs.List.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Jobs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Jobs.Create.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Jobs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Jobs.Get.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Jobs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Jobs.Replace.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Jobs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Jobs.Delete.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Ownership.Validate.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Ownership.Validate.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts38.Zones.Logpush.Ownership.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Ownership.Create.route) }
            Self.record("CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Create.route)
            }
            Self.record("CloudflareContracts38.Zones.Logpush.Validate.Destination.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts38.Zones.Logpush.Validate.Destination.Create.route)
            }
            Self.record("CloudflareContracts38.Zones.Logpush.Validate.Origin.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts38.Zones.Logpush.Validate.Origin.Create.route) }
        }
    }
#endif
