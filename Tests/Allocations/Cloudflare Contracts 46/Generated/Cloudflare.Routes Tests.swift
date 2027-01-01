#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_46
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdQuery.route)
            }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdIssueId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.AuditLog.ListAccountOrZoneAccountOrZoneIdIssueId.route)
            }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Class.List.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Class.List.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Get.route)
            }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Scans.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Scans.Get.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Scans.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Scans.Create.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Severity.List.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Severity.List.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.TypeValue.List.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.TypeValue.List.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Classification.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Classification.Update.route)
            }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Dismiss.Replace.route", expected: 5) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Dismiss.Replace.route) }
            Self.record("CloudflareContracts46.SecurityCenter.Insights.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts46.SecurityCenter.Insights.Get.route) }
            Self.record("CloudflareContracts46.Stream.Usage.List.route", expected: 4) { Benchmark.consume(CloudflareContracts46.Stream.Usage.List.route) }
            Self.record("CloudflareContracts46.Tags.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts46.Tags.Get.route) }
            Self.record("CloudflareContracts46.Tags.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts46.Tags.Replace.route) }
            Self.record("CloudflareContracts46.Tags.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts46.Tags.Delete.route) }
            Self.record("CloudflareContracts46.WaitingRooms.List.route", expected: 4) { Benchmark.consume(CloudflareContracts46.WaitingRooms.List.route) }
        }
    }
#endif
