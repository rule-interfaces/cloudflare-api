#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_34
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts34.Radar.Http.Summary.BotClass.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.BotClass.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.DeviceType.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.DeviceType.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.HttpProtocol.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.HttpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.HttpVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.IpVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.Os.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.Os.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.PostQuantum.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.PostQuantum.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.TlsVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.TlsVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Http.Summary.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Timeseries.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.BotClass.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.Browser.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.BrowserFamily.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.DeviceType.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpProtocol.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.HttpVersion.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.Os.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.PostQuantum.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.TlsVersion.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.TimeseriesGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts34.Radar.Http.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.BotClass.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.BrowserFamily.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.DeviceType.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.HttpProtocol.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.HttpVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.IpVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.Os.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.Os.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.TlsVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Ases.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Browser.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Browser.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.BrowserFamily.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.BrowserFamily.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.BotClass.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.BrowserFamily.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.DeviceType.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.HttpProtocol.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.HttpVersion.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.IpVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.Os.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.Os.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.TlsVersion.Get.route) }
            Self.record("CloudflareContracts34.Radar.Http.Top.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Http.Top.Locations.Get.route) }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts34.Radar.Netflows.Summary.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.Summary.GetQuery.route) }
            Self.record("CloudflareContracts34.Radar.Netflows.Summary.GetDimension.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.Summary.GetDimension.route) }
            Self.record("CloudflareContracts34.Radar.Netflows.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.Timeseries.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts34.Radar.Netflows.Top.Ases.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.Top.Ases.Get.route) }
            Self.record("CloudflareContracts34.Radar.Netflows.Top.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Netflows.Top.Locations.Get.route) }
            Self.record("CloudflareContracts34.Radar.Origins.Summary.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Origins.Summary.Get.route) }
            Self.record("CloudflareContracts34.Radar.Origins.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Origins.Timeseries.Get.route) }
            Self.record("CloudflareContracts34.Radar.Origins.TimeseriesGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Origins.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts34.Radar.Origins.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts34.Radar.Origins.GetQuery.route) }
            Self.record("CloudflareContracts34.Radar.Origins.GetSlug.route", expected: 3) { Benchmark.consume(CloudflareContracts34.Radar.Origins.GetSlug.route) }
        }
    }
#endif
