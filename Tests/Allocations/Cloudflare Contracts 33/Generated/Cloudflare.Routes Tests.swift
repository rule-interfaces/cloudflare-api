#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_33
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Routing.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.Summary.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Arc.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Arc.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Spam.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Spam.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Spf.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Spf.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Summary.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Get.route) }
            Self.record("CloudflareContracts33.Radar.Email.Security.Top.Tlds.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Get.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Get.route)
            }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.Ip.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.Ip.Get.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.AsSet.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.AsSet.Get.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.Rel.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.Rel.Get.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.GetQuery.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Asns.GetAsn.route", expected: 3) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Asns.GetAsn.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Ip.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Ip.Get.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Locations.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Locations.GetQuery.route) }
            Self.record("CloudflareContracts33.Radar.Entities.Locations.GetLocation.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Entities.Locations.GetLocation.route) }
            Self.record("CloudflareContracts33.Radar.Geolocations.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Geolocations.GetQuery.route) }
            Self.record("CloudflareContracts33.Radar.Geolocations.GetGeoId.route", expected: 2) { Benchmark.consume(CloudflareContracts33.Radar.Geolocations.GetGeoId.route) }
        }
    }
#endif
