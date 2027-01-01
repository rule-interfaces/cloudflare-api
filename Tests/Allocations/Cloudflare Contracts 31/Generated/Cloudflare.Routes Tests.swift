#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_31
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Bots.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Bots.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Bots.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Bots.Timeseries.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Annotations.Outages.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Annotations.Outages.Locations.Get.route) }
            Self.record("CloudflareContracts31.Radar.Annotations.Outages.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Annotations.Outages.Get.route) }
            Self.record("CloudflareContracts31.Radar.Annotations.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Annotations.GetQuery.route) }
            Self.record("CloudflareContracts31.Radar.Annotations.GetId.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Annotations.GetId.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.Dnssec.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.Dnssec.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.Edns.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.Edns.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.IpVersion.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.QueryType.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.QueryType.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.As112.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Timeseries.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.As112.TimeseriesGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts31.Radar.As112.TimeseriesGroups.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Top.Locations.Edns.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Top.Locations.Edns.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Get.route) }
            Self.record("CloudflareContracts31.Radar.As112.Top.Locations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.As112.Top.Locations.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Summary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Summary.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Get.route) }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Get.route", expected: 2) {
                Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Get.route)
            }
            Self.record("CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Get.route) }
        }
    }
#endif
