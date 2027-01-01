public import Cloudflare_Contracts_31
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.As112.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var ipVersion: Cloudflare.Path.Radar.As112.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
        try await self.contract.radar.as112.summary.ipVersion.get(
            CloudflareContracts31.Radar.As112.Summary.IpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var `protocol`: Cloudflare.Path.Radar.As112.Summary.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply {
        try await self.contract.radar.as112.summary.protocolValue.get(
            CloudflareContracts31.Radar.As112.Summary.ProtocolValue.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct QueryType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var queryType: Cloudflare.Path.Radar.As112.Summary.QueryType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.QueryType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.ResponseCode]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.as112.summary.queryType.get(
            CloudflareContracts31.Radar.As112.Summary.QueryType.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                protocol: `protocol`,
                responseCode: responseCode,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct ResponseCodes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var responseCodes: Cloudflare.Path.Radar.As112.Summary.ResponseCodes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.ResponseCodes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.ProtocolValue]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.as112.summary.responseCodes.get(
            CloudflareContracts31.Radar.As112.Summary.ResponseCodes.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.As112.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.As112.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.ResponseCode]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.as112.summary.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.As112.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112 {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112 {
    public var timeseries: Cloudflare.Path.Radar.As112.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Timeseries {
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.as112.timeseries.get(
            CloudflareContracts31.Radar.As112.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112 {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112 {
    public var timeseriesGroups: Cloudflare.Path.Radar.As112.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var dnssec: Cloudflare.Path.Radar.As112.TimeseriesGroups.Dnssec { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.Dnssec {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply {
        try await self.contract.radar.as112.timeseriesGroups.dnssec.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.Dnssec.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct Edns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var edns: Cloudflare.Path.Radar.As112.TimeseriesGroups.Edns { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.Edns {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply {
        try await self.contract.radar.as112.timeseriesGroups.edns.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.Edns.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.As112.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.as112.timeseriesGroups.ipVersion.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var `protocol`: Cloudflare.Path.Radar.As112.TimeseriesGroups.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply {
        try await self.contract.radar.as112.timeseriesGroups.protocolValue.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.ProtocolValue.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct QueryType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var queryType: Cloudflare.Path.Radar.As112.TimeseriesGroups.QueryType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.QueryType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.as112.timeseriesGroups.queryType.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.QueryType.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                protocol: `protocol`,
                responseCode: responseCode,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct ResponseCodes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public var responseCodes: Cloudflare.Path.Radar.As112.TimeseriesGroups.ResponseCodes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.ResponseCodes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.ProtocolValue]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.as112.timeseriesGroups.responseCodes.get(
            CloudflareContracts31.Radar.As112.TimeseriesGroups.ResponseCodes.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.As112.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.As112.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.ResponseCode]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.as112.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.As112.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112 {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112 {
    public var top: Cloudflare.Path.Radar.As112.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Top {
    public var locations: Cloudflare.Path.Radar.As112.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.as112.top.locations.get(
            CloudflareContracts31.Radar.As112.Top.Locations.Request.GetQuery(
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
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public var dnssec: Cloudflare.Path.Radar.As112.Top.Locations.Dnssec { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public struct Edns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public var edns: Cloudflare.Path.Radar.As112.Top.Locations.Edns { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public var ipVersion: Cloudflare.Path.Radar.As112.Top.Locations.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public struct DnssecStep: Sendable {
        package let contract: CloudflareContracts.API
        package let dnssec: String
    }
}

extension Cloudflare.Path.Radar.As112.Top.Locations {
    public func dnssec(_ dnssec: String) -> Cloudflare.Path.Radar.As112.Top.Locations.DnssecStep { .init(contract: contract, dnssec: dnssec) }
}

extension Cloudflare.Path.Radar.As112.Top.Locations.DnssecStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.as112.top.locations.dnssec.get(
            dnssec: self.dnssec,
            CloudflareContracts31.Radar.As112.Top.Locations.Dnssec.Request.GetQuery(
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
