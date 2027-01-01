#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_40
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.List.route)
            }
            Self.record("CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Get.route)
            }
            Self.record("CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Get.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Replace.route)
            }
            Self.record("CloudflareContracts40.Zones.Rulesets.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Rules.Create.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Rules.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Rules.Update.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Rules.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Rules.Delete.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Versions.ByTag.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Versions.ByTag.Get.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Versions.List.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Versions.List.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Versions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Versions.Get.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Versions.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Versions.Delete.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.List.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Create.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Get.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Replace.route) }
            Self.record("CloudflareContracts40.Zones.Rulesets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.Rulesets.Delete.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.List.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.List.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Create.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Get.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Update.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Schemas.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Schemas.Delete.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Update.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Get.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Replace.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Delete.route)
            }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Get.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Replace.route) }
            Self.record("CloudflareContracts40.Zones.SchemaValidation.Settings.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts40.Zones.SchemaValidation.Settings.Update.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.ForceAxfr.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.ForceAxfr.Create.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Incoming.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Incoming.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Incoming.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Incoming.Create.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Incoming.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Incoming.Replace.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Incoming.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Incoming.Delete.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Disable.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Disable.Create.route)
            }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Enable.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Enable.Create.route)
            }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.ForceNotify.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.ForceNotify.Create.route)
            }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Status.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Status.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Create.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Replace.route) }
            Self.record("CloudflareContracts40.Zones.SecondaryDns.Outgoing.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecondaryDns.Outgoing.Delete.route) }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdQuery.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdIssueId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.ListZoneIdIssueId.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Class.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Class.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.PartnerCount.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.PartnerCount.Get.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.List.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Update.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Replace.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Insights.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Insights.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Get.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Get.route) }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Replace.route)
            }
            Self.record("CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Delete.route) }
            Self.record("CloudflareContracts40.Zones.SessionIdentifier.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SessionIdentifier.Get.route) }
            Self.record("CloudflareContracts40.Zones.SessionIdentifier.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SessionIdentifier.Replace.route) }
            Self.record("CloudflareContracts40.Zones.SessionIdentifier.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts40.Zones.SessionIdentifier.Delete.route) }
        }
    }
#endif
