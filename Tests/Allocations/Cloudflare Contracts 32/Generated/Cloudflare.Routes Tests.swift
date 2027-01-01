#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_32
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts32.Radar.Bgp.Hijacks.Events.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Hijacks.Events.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Leaks.Events.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Leaks.Events.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Ases.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Moas.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Moas.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Paths.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Paths.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Realtime.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Realtime.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Stats.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Stats.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Top.Ases.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bgp.Top.Prefixes.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bgp.Top.Prefixes.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bots.Crawlers.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bots.Crawlers.Summary.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Bots.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bots.Summary.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bots.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bots.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bots.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Bots.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts32.Radar.Bots.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Bots.GetQuery.route) }
            Self.record("CloudflareContracts32.Radar.Bots.GetBotSlug.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Bots.GetBotSlug.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Authorities.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Authorities.GetQuery.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Authorities.GetCaSlug.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Authorities.GetCaSlug.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Logs.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Logs.GetQuery.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Logs.GetLogSlug.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Logs.GetLogSlug.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Summary.Get.route) }
            Self.record("CloudflareContracts32.Radar.Ct.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Ct.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Ct.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.Capecs.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Cves.Capecs.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.Cwes.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Cves.Cwes.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Cves.Summary.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Cves.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Cves.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.Epss.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts32.Radar.Cves.Epss.Get.route) }
            Self.record("CloudflareContracts32.Radar.Cves.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Cves.GetQuery.route) }
            Self.record("CloudflareContracts32.Radar.Cves.GetCveId.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Cves.GetCveId.route) }
            Self.record("CloudflareContracts32.Radar.Datasets.Download.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Datasets.Download.Create.route) }
            Self.record("CloudflareContracts32.Radar.Datasets.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Datasets.GetQuery.route) }
            Self.record("CloudflareContracts32.Radar.Datasets.GetAlias.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Datasets.GetAlias.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.CacheHit.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.CacheHit.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.Dnssec.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.Dnssec.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.DnssecAware.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.IpVersion.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.QueryType.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.QueryType.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Summary.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Timeseries.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Get.route)
            }
            Self.record("CloudflareContracts32.Radar.Dns.TimeseriesGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts32.Radar.Dns.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Top.Ases.Get.route) }
            Self.record("CloudflareContracts32.Radar.Dns.Top.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts32.Radar.Dns.Top.Locations.Get.route) }
        }
    }
#endif
