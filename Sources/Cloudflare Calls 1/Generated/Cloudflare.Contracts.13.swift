public import Cloudflare_Contracts_33
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var ipVersion: Cloudflare.Path.Radar.Email.Routing.Summary.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Spf]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
        try await self.contract.radar.email.routing.summary.ipVersion.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.IpVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Spf: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public var spf: Cloudflare.Path.Radar.Email.Routing.Summary.Spf { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Spf {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.Dmarc]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.routing.summary.spf.get(
            CloudflareContracts33.Radar.Email.Routing.Summary.Spf.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                ipVersion: ipVersion,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Email.Routing.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Email.Routing.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Encrypted]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.email.routing.summary.get(
            dimension: self.dimension,
            CloudflareContracts33.Radar.Email.Routing.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                ipVersion: ipVersion,
                encrypted: encrypted,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing {
    public var timeseriesGroups: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Arc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var arc: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Arc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Arc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.routing.timeseriesGroups.arc.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Arc.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Dkim: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var dkim: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Dkim { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Dkim {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Arc]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.routing.timeseriesGroups.dkim.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dkim.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Dmarc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var dmarc: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Dmarc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Dmarc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Dkim]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.routing.timeseriesGroups.dmarc.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Dmarc.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Encrypted: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var encrypted: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Encrypted { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Encrypted {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.IpVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Reply.Get {
        try await self.contract.radar.email.routing.timeseriesGroups.encrypted.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Encrypted.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Spf]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.email.routing.timeseriesGroups.ipVersion.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Spf: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public var spf: Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Spf { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Spf {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Encrypted]? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.routing.timeseriesGroups.spf.get(
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Spf.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                ipVersion: ipVersion,
                encrypted: encrypted,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Email.Routing.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Spf]? = nil,
        ipVersion: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
        encrypted: [CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Encrypted]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.email.routing.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts33.Radar.Email.Routing.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                ipVersion: ipVersion,
                encrypted: encrypted,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email {
    public struct Security: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email {
    public var security: Cloudflare.Path.Radar.Email.Security { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security {
    public var summary: Cloudflare.Path.Radar.Email.Security.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Arc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var arc: Cloudflare.Path.Radar.Email.Security.Summary.Arc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Arc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.security.summary.arc.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Arc.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Dkim: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var dkim: Cloudflare.Path.Radar.Email.Security.Summary.Dkim { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Dkim {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery.Arc]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.security.summary.dkim.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Dkim.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Dmarc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var dmarc: Cloudflare.Path.Radar.Email.Security.Summary.Dmarc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Dmarc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery.Dkim]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.security.summary.dmarc.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Dmarc.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}
