public import Cloudflare_Contracts_32
public import Cloudflare_Contracts_33
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct MatchingAnswer: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var matchingAnswer: Cloudflare.Path.Radar.Dns.TimeseriesGroups.MatchingAnswer { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.MatchingAnswer {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply {
        try await self.contract.radar.dns.timeseriesGroups.matchingAnswer.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.MatchingAnswer.Request.GetQuery(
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
    public struct ProtocolStep: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var `protocol`: Cloudflare.Path.Radar.Dns.TimeseriesGroups.ProtocolStep { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.ProtocolStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply {
        try await self.contract.radar.dns.timeseriesGroups.protocolValue.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.ProtocolValue.Request.GetQuery(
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
                responseCode: responseCode,
                nodata: nodata,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct QueryType: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var queryType: Cloudflare.Path.Radar.Dns.TimeseriesGroups.QueryType { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.QueryType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.dns.timeseriesGroups.queryType.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.QueryType.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct ResponseCode: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var responseCode: Cloudflare.Path.Radar.Dns.TimeseriesGroups.ResponseCode { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.ResponseCode {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.ProtocolValue]? = nil,
        nodata: [Bool]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.dns.timeseriesGroups.responseCode.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseCode.Request.GetQuery(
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
                nodata: nodata,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public struct ResponseTtl: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public var responseTtl: Cloudflare.Path.Radar.Dns.TimeseriesGroups.ResponseTtl { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.ResponseTtl {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.ResponseCode]? = nil,
        nodata: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Reply.Get {
        try await self.contract.radar.dns.timeseriesGroups.responseTtl.get(
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.ResponseTtl.Request.GetQuery(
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
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Dns.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Dns.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        cacheHit: [Bool]? = nil,
        nodata: [Bool]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ProtocolValue]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseCode]? = nil,
        responseTtl: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.ResponseTtl]? = nil,
        dnssec: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Dnssec]? = nil,
        dnssecAware: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.DnssecAware]? = nil,
        dnssecE2e: [Bool]? = nil,
        asCategory: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
        limitPerGroup: Int64? = nil,
        matchingAnswer: [Bool]? = nil,
        tld: [String]? = nil,
        normalization: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.dns.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Dns.TimeseriesGroups.Request.GetQuery(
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
                limitPerGroup: limitPerGroup,
                matchingAnswer: matchingAnswer,
                tld: tld,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns {
    public var top: Cloudflare.Path.Radar.Dns.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Top {
    public var ases: Cloudflare.Path.Radar.Dns.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Top.Ases {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        domain: [String]? = nil,
        cacheHit: [Bool]? = nil,
        nodata: [Bool]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ProtocolValue]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseCode]? = nil,
        responseTtl: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.ResponseTtl]? = nil,
        dnssec: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Dnssec]? = nil,
        dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.DnssecAware]? = nil,
        dnssecE2e: [Bool]? = nil,
        asCategory: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.IpVersion]? = nil,
        matchingAnswer: [Bool]? = nil,
        format: CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsTopAsesReply {
        try await self.contract.radar.dns.top.ases.get(
            CloudflareContracts32.Radar.Dns.Top.Ases.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                domain: domain,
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
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Dns.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Dns.Top {
    public var locations: Cloudflare.Path.Radar.Dns.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Dns.Top.Locations {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        domain: [String]? = nil,
        cacheHit: [Bool]? = nil,
        nodata: [Bool]? = nil,
        protocol: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ProtocolValue]? = nil,
        queryType: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.QueryType]? = nil,
        responseCode: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseCode]? = nil,
        responseTtl: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.ResponseTtl]? = nil,
        dnssec: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Dnssec]? = nil,
        dnssecAware: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.DnssecAware]? = nil,
        dnssecE2e: [Bool]? = nil,
        asCategory: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.IpVersion]? = nil,
        matchingAnswer: [Bool]? = nil,
        tld: [String]? = nil,
        format: CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.dns.top.locations.get(
            CloudflareContracts32.Radar.Dns.Top.Locations.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                domain: domain,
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

extension Cloudflare.Path.Radar {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var email: Cloudflare.Path.Radar.Email { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email {
    public struct Routing: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email {
    public var routing: Cloudflare.Path.Radar.Email.Routing { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing {
    public var summary: Cloudflare.Path.Radar.Email.Routing.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Arc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var arc: Cloudflare.Path.Radar.Email.Routing.Summary.Arc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Arc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.routing.summary.arc.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.Arc.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                ipVersion: ipVersion,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Dkim: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var dkim: Cloudflare.Path.Radar.Email.Routing.Summary.Dkim { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Dkim {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Arc]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.routing.summary.dkim.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.Dkim.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dmarc: dmarc,
                spf: spf,
                ipVersion: ipVersion,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Dmarc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var dmarc: Cloudflare.Path.Radar.Email.Routing.Summary.Dmarc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Dmarc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Dkim]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.routing.summary.dmarc.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.Dmarc.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                spf: spf,
                ipVersion: ipVersion,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Encrypted: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var encrypted: Cloudflare.Path.Radar.Email.Routing.Summary.Encrypted { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Encrypted {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.IpVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Reply.Get {
        try await self.contract.radar.email.routing.summary.encrypted.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.Encrypted.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                ipVersion: ipVersion,
                format: format
            )
        )
    }
}
