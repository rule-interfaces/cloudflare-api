#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_39
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Get.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Create.route)
            }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.Available.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Available.List.route)
            }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.List.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Create.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Get.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Datasets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Datasets.Delete.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.List.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Create.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Rayids.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Rayids.Get.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Received.Fields.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Received.Fields.Get.route) }
            Self.record("CloudflareContracts39.Zones.Logs.Received.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Logs.Received.Get.route) }
            Self.record("CloudflareContracts39.Zones.ManagedHeaders.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.ManagedHeaders.Get.route) }
            Self.record("CloudflareContracts39.Zones.ManagedHeaders.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.ManagedHeaders.Update.route) }
            Self.record("CloudflareContracts39.Zones.ManagedHeaders.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.ManagedHeaders.Delete.route) }
            Self.record("CloudflareContracts39.Zones.Media.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Media.Usage.List.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.GetZoneId.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.GetZoneId.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneId.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneId.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.GetZoneIdRuleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.GetZoneIdRuleId.route)
            }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.Update.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneIdRuleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Monetization.Rules.DeleteZoneIdRuleId.route)
            }
            Self.record("CloudflareContracts39.Zones.Monetization.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Get.route) }
            Self.record("CloudflareContracts39.Zones.Monetization.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Monetization.Create.route) }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Rules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Rules.Get.route) }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Rules.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Rules.Replace.route)
            }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Rules.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Rules.Delete.route)
            }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Settings.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Settings.Get.route)
            }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Settings.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Settings.Update.route)
            }
            Self.record("CloudflareContracts39.Zones.Observability.Tracing.Settings.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts39.Zones.Observability.Tracing.Settings.Delete.route)
            }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Delete.route) }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Get.route)
            }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.List.route) }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.Get.route) }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Origin.CloudRegions.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.Origin.CloudRegions.Delete.route) }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.List.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Create.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Get.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Delete.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.List.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Replace.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Get.route) }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Get.route) }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Replace.route)
            }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.List.route) }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Create.route) }
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts39.Zones.OriginTlsClientAuth.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.OriginTlsClientAuth.Delete.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Connections.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Connections.List.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Connections.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Connections.Get.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Cookies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Cookies.List.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Cookies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Cookies.Get.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Policies.List.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Policies.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Policies.Create.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Policies.Get.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Policies.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Policies.Replace.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Policies.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Policies.Delete.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Scripts.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Scripts.List.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Scripts.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Scripts.Get.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Get.route) }
            Self.record("CloudflareContracts39.Zones.PageShield.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PageShield.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Settings.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Settings.List.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.List.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Create.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Get.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Replace.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Update.route) }
            Self.record("CloudflareContracts39.Zones.Pagerules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Pagerules.Delete.route) }
            Self.record("CloudflareContracts39.Zones.PayPerCrawl.CanBeEnabled.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PayPerCrawl.CanBeEnabled.Get.route) }
            Self.record("CloudflareContracts39.Zones.PayPerCrawl.Configuration.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PayPerCrawl.Configuration.Get.route) }
            Self.record("CloudflareContracts39.Zones.PayPerCrawl.Configuration.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PayPerCrawl.Configuration.Create.route) }
            Self.record("CloudflareContracts39.Zones.PayPerCrawl.Configuration.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PayPerCrawl.Configuration.Update.route) }
            Self.record("CloudflareContracts39.Zones.Precursor.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Precursor.Get.route) }
            Self.record("CloudflareContracts39.Zones.Precursor.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.Precursor.Replace.route) }
            Self.record("CloudflareContracts39.Zones.PurgeCache.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PurgeCache.Create.route) }
            Self.record("CloudflareContracts39.Zones.PurgeCache.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.PurgeCache.Delete.route) }
            Self.record("CloudflareContracts39.Zones.RateLimitAnalytics.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimitAnalytics.Get.route) }
            Self.record("CloudflareContracts39.Zones.RateLimits.GetZoneIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimits.GetZoneIdQuery.route) }
            Self.record("CloudflareContracts39.Zones.RateLimits.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimits.Create.route) }
            Self.record("CloudflareContracts39.Zones.RateLimits.GetZoneIdRateLimitId.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimits.GetZoneIdRateLimitId.route) }
            Self.record("CloudflareContracts39.Zones.RateLimits.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimits.Replace.route) }
            Self.record("CloudflareContracts39.Zones.RateLimits.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts39.Zones.RateLimits.Delete.route) }
        }
    }
#endif
