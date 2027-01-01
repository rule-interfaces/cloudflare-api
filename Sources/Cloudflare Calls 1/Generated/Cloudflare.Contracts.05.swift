public import Cloudflare_Contracts_31
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public struct EdnsStep: Sendable {
        package let contract: CloudflareContracts.API
        package let edns: String
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public func edns(_ edns: String) -> Cloudflare.Path.Radar.As112.Top.Locations.EdnsStep { .init(contract: contract, edns: edns) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations.EdnsStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.as112.top.locations.edns.get(
            edns: self.edns,
            CloudflareContracts31.Radar.As112.Top.Locations.Edns.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public struct IpVersionStep: Sendable {
        package let contract: CloudflareContracts.API
        package let ipVersion: String
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public func ipVersion(_ ipVersion: String) -> Cloudflare.Path.Radar.As112.Top.Locations.IpVersionStep { .init(contract: contract, ipVersion: ipVersion) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations.IpVersionStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.as112.top.locations.ipVersion.get(
            ipVersion: self.ipVersion,
            CloudflareContracts31.Radar.As112.Top.Locations.IpVersion.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Attacks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var attacks: Cloudflare.Path.Radar.Attacks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks {
    public struct Layer3: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks {
    public var layer3: Cloudflare.Path.Radar.Attacks.Layer3 { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public var summary: Cloudflare.Path.Radar.Attacks.Layer3.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Bitrate: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var bitrate: Cloudflare.Path.Radar.Attacks.Layer3.Summary.Bitrate { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Bitrate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Reply.Get {
        try await self.contract.radar.attacks.layer3.summary.bitrate.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Bitrate.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Duration: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var duration: Cloudflare.Path.Radar.Attacks.Layer3.Summary.Duration { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Duration {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Reply.Get {
        try await self.contract.radar.attacks.layer3.summary.duration.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Duration.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer3.Summary.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Industry {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer3.summary.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Industry.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var ipVersion: Cloudflare.Path.Radar.Attacks.Layer3.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
        try await self.contract.radar.attacks.layer3.summary.ipVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.IpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                protocol: `protocol`,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var `protocol`: Cloudflare.Path.Radar.Attacks.Layer3.Summary.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.IpVersion]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Reply.Get {
        try await self.contract.radar.attacks.layer3.summary.protocolValue.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.ProtocolValue.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Vector: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var vector: Cloudflare.Path.Radar.Attacks.Layer3.Summary.Vector { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Vector {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer3.summary.vector.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vector.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer3.Summary.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Vertical {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer3.summary.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Vertical.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Attacks.Layer3.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.ProtocolValue]? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.attacks.layer3.summary.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Attacks.Layer3.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                direction: direction,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public var timeseries: Cloudflare.Path.Radar.Attacks.Layer3.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Timeseries {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Normalization? = nil,
        metric: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Metric? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.attacks.layer3.timeseries.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                normalization: normalization,
                metric: metric,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public var timeseriesGroups: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Bitrate: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var bitrate: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Reply.Get {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.bitrate.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Bitrate.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                normalization: normalization,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Duration: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var duration: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Duration { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Duration {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Reply.Get {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.duration.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Duration.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                normalization: normalization,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Industry {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Industry.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                normalization: normalization,
                direction: direction,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}
