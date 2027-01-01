public import Cloudflare_Contracts_32
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct DnssecE2e: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var dnssecE2e: Cloudflare.Path.Radar.Dns.Summary.DnssecE2e { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.DnssecE2e {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply {
        try await self.contract.radar.dns.summary.dnssecE2e.get(
            CloudflareContracts32.Radar.Dns.Summary.DnssecE2e.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var ipVersion: Cloudflare.Path.Radar.Dns.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.IpVersion.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.IpVersion.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
        try await self.contract.radar.dns.summary.ipVersion.get(
            CloudflareContracts32.Radar.Dns.Summary.IpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct MatchingAnswer: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var matchingAnswer: Cloudflare.Path.Radar.Dns.Summary.MatchingAnswer { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.MatchingAnswer {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply {
        try await self.contract.radar.dns.summary.matchingAnswer.get(
            CloudflareContracts32.Radar.Dns.Summary.MatchingAnswer.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var `protocol`: Cloudflare.Path.Radar.Dns.Summary.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply {
        try await self.contract.radar.dns.summary.protocolValue.get(
            CloudflareContracts32.Radar.Dns.Summary.ProtocolValue.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct QueryType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var queryType: Cloudflare.Path.Radar.Dns.Summary.QueryType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.QueryType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.QueryType.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.QueryType.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.QueryType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.dns.summary.queryType.get(
            CloudflareContracts32.Radar.Dns.Summary.QueryType.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct ResponseCode: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var responseCode: Cloudflare.Path.Radar.Dns.Summary.ResponseCode { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.ResponseCode {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Request.GetQuery.ProtocolValue]? = nil,
        nodata: [Bool]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.dns.summary.responseCode.get(
            CloudflareContracts32.Radar.Dns.Summary.ResponseCode.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                nodata: nodata,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct ResponseTtl: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public var responseTtl: Cloudflare.Path.Radar.Dns.Summary.ResponseTtl { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Summary.ResponseTtl {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Reply.Get {
        try await self.contract.radar.dns.summary.responseTtl.get(
            CloudflareContracts32.Radar.Dns.Summary.ResponseTtl.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Dns.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Dns.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Dns.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        cacheHit: [Bool]? = nil,
        nodata: [Bool]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.ProtocolValue]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.ResponseCode]? = nil,
        responseTtl: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.ResponseTtl]? = nil,
        dnssec: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.Dnssec]? = nil,
        dnssecAware: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.DnssecAware]? = nil,
        dnssecE2e: [Bool]? = nil,
        asCategory: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.IpVersion]? = nil,
        limitPerGroup: Int64? = nil,
        matchingAnswer: [Bool]? = nil,
        tld: [String]? = nil,
        format: CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.dns.summary.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Dns.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                cacheHit: cacheHit,
                nodata: nodata,
                protocol: `protocol`,
                queryType: queryType,
                responseCode: responseCode,
                responseTtl: responseTtl,
                dnssec: dnssec,
                dnssecAware: dnssecAware,
                dnssecE2e: dnssecE2e,
                asCategory: asCategory,
                ipVersion: ipVersion,
                limitPerGroup: limitPerGroup,
                matchingAnswer: matchingAnswer,
                tld: tld,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns {
    public var timeseries: Cloudflare.Path.Radar.Dns.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Timeseries {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        cacheHit: [Bool]? = nil,
        nodata: [Bool]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.ProtocolValue]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.ResponseCode]? = nil,
        responseTtl: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.ResponseTtl]? = nil,
        dnssec: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.Dnssec]? = nil,
        dnssecAware: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.DnssecAware]? = nil,
        dnssecE2e: [Bool]? = nil,
        asCategory: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.IpVersion]? = nil,
        matchingAnswer: [Bool]? = nil,
        tld: [String]? = nil,
        format: CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.dns.timeseries.get(
            CloudflareContracts32.Radar.Dns.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                cacheHit: cacheHit,
                nodata: nodata,
                protocol: `protocol`,
                queryType: queryType,
                responseCode: responseCode,
                responseTtl: responseTtl,
                dnssec: dnssec,
                dnssecAware: dnssecAware,
                dnssecE2e: dnssecE2e,
                asCategory: asCategory,
                ipVersion: ipVersion,
                matchingAnswer: matchingAnswer,
                tld: tld,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns {
    public var timeseriesGroups: Cloudflare.Path.Radar.Dns.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct CacheHit: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var cacheHit: Cloudflare.Path.Radar.Dns.TimeseriesGroups.CacheHit { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.CacheHit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply {
        try await self.contract.radar.dns.timeseriesGroups.cacheHit.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.CacheHit.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var dnssec: Cloudflare.Path.Radar.Dns.TimeseriesGroups.Dnssec { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.Dnssec {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Reply.Get {
        try await self.contract.radar.dns.timeseriesGroups.dnssec.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.Dnssec.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct DnssecAware: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var dnssecAware: Cloudflare.Path.Radar.Dns.TimeseriesGroups.DnssecAware { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.DnssecAware {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply {
        try await self.contract.radar.dns.timeseriesGroups.dnssecAware.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecAware.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct DnssecE2e: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var dnssecE2e: Cloudflare.Path.Radar.Dns.TimeseriesGroups.DnssecE2e { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.DnssecE2e {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply {
        try await self.contract.radar.dns.timeseriesGroups.dnssecE2e.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.DnssecE2e.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.Dns.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.dns.timeseriesGroups.ipVersion.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                tld: tld,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}
