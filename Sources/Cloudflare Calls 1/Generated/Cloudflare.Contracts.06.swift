public import Cloudflare_Contracts_31
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.ipVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                protocol: `protocol`,
                normalization: normalization,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var `protocol`: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.IpVersion]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Direction? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Reply.Get {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.protocolValue.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.ProtocolValue.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                normalization: normalization,
                direction: direction,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Vector: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var vector: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Vector { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Vector {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.vector.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vector.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Vertical {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Vertical.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        direction: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Direction? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer3.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Attacks.Layer3.TimeseriesGroups.Request.GetQuery(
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

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3 {
    public var top: Cloudflare.Path.Radar.Attacks.Layer3.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public struct Attacks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public var attacks: Cloudflare.Path.Radar.Attacks.Layer3.Top.Attacks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Attacks {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.ProtocolValue]? = nil,
        limitDirection: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.LimitDirection? = nil,
        limitPerLocation: Int64? = nil,
        magnitude: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Magnitude? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Reply.Get {
        try await self.contract.radar.attacks.layer3.top.attacks.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Top.Attacks.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                limitDirection: limitDirection,
                limitPerLocation: limitPerLocation,
                magnitude: magnitude,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer3.Top.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Industry {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.ProtocolValue]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.attacks.layer3.top.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Top.Industry.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public var locations: Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations {
    public var origin: Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations.Origin { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations.Origin {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.ProtocolValue]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply {
        try await self.contract.radar.attacks.layer3.top.locations.origin.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Origin.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations {
    public struct Target: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations {
    public var target: Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations.Target { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Locations.Target {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Request.GetQuery.ProtocolValue]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply {
        try await self.contract.radar.attacks.layer3.top.locations.target.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Top.Locations.Target.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer3.Top.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer3.Top.Vertical {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Request.GetQuery.IpVersion]? = nil,
        protocol: [CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Request.GetQuery.ProtocolValue]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.attacks.layer3.top.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer3.Top.Vertical.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                protocol: `protocol`,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks {
    public struct Layer7: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks {
    public var layer7: Cloudflare.Path.Radar.Attacks.Layer7 { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public var summary: Cloudflare.Path.Radar.Attacks.Layer7.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct HttpMethod: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var httpMethod: Cloudflare.Path.Radar.Attacks.Layer7.Summary.HttpMethod { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.HttpMethod {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Request.GetQuery.HttpVersion]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Request.GetQuery.MitigationProduct]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer7.summary.httpMethod.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                mitigationProduct: mitigationProduct,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var httpVersion: Cloudflare.Path.Radar.Attacks.Layer7.Summary.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.HttpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Reply.Get {
        try await self.contract.radar.attacks.layer7.summary.httpVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer7.Summary.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.Industry {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery.MitigationProduct]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer7.summary.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var ipVersion: Cloudflare.Path.Radar.Attacks.Layer7.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get {
        try await self.contract.radar.attacks.layer7.summary.ipVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}
