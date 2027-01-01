public import Cloudflare_Contracts_33
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Malicious: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var malicious: Cloudflare.Path.Radar.Email.Security.Summary.Malicious { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Malicious {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Reply.Get {
        try await self.contract.radar.email.security.summary.malicious.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Malicious.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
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
    public struct Spam: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var spam: Cloudflare.Path.Radar.Email.Security.Summary.Spam { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Spam {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.Spam.Reply.Get {
        try await self.contract.radar.email.security.summary.spam.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Spam.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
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
    public struct Spf: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var spf: Cloudflare.Path.Radar.Email.Security.Summary.Spf { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Spf {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Dmarc]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
        try await self.contract.radar.email.security.summary.spf.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Spf.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Spoof: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var spoof: Cloudflare.Path.Radar.Email.Security.Summary.Spoof { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Spoof {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Reply.Get {
        try await self.contract.radar.email.security.summary.spoof.get(
            CloudflareContracts33.Radar.Email.Security.Summary.Spoof.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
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
    public struct ThreatCategory: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var threatCategory: Cloudflare.Path.Radar.Email.Security.Summary.ThreatCategory { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.ThreatCategory {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Reply.Get {
        try await self.contract.radar.email.security.summary.threatCategory.get(
            CloudflareContracts33.Radar.Email.Security.Summary.ThreatCategory.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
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
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public var tlsVersion: Cloudflare.Path.Radar.Email.Security.Summary.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.TlsVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery.Spf]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Reply.Get {
        try await self.contract.radar.email.security.summary.tlsVersion.get(
            CloudflareContracts33.Radar.Email.Security.Summary.TlsVersion.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Email.Security.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Email.Security.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Email.Security.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.TlsVersion]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.email.security.summary.get(
            dimension: self.dimension,
            CloudflareContracts33.Radar.Email.Security.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security {
    public var timeseriesGroups: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Arc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var arc: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Arc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Arc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.security.timeseriesGroups.arc.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Arc.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Dkim: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var dkim: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Dkim { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Dkim {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.Arc]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.security.timeseriesGroups.dkim.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dkim.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Dmarc: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var dmarc: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Dmarc { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Dmarc {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.Dkim]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.security.timeseriesGroups.dmarc.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Dmarc.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Malicious: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var malicious: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Malicious { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Malicious {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Reply.Get {
        try await self.contract.radar.email.security.timeseriesGroups.malicious.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Malicious.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Spam: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var spam: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spam { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spam {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Reply.Get {
        try await self.contract.radar.email.security.timeseriesGroups.spam.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spam.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Spf: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var spf: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spf { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spf {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Dmarc]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
        try await self.contract.radar.email.security.timeseriesGroups.spf.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spf.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Spoof: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var spoof: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spoof { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Spoof {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Reply.Get {
        try await self.contract.radar.email.security.timeseriesGroups.spoof.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Spoof.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                format: format
            )
        )
    }
}
