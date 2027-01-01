public import Cloudflare_Contracts_33
public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct ThreatCategory: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var threatCategory: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.ThreatCategory { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.ThreatCategory {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.TlsVersion]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Reply.Get {
        try await self.contract.radar.email.security.timeseriesGroups.threatCategory.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.ThreatCategory.Request.GetQuery(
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
    public struct TlsVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public var tlsVersion: Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.TlsVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.TlsVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Spf]? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Reply.Get {
        try await self.contract.radar.email.security.timeseriesGroups.tlsVersion.get(
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.TlsVersion.Request.GetQuery(
                aggInterval: aggInterval,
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

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Email.Security.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.TlsVersion]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.email.security.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts33.Radar.Email.Security.TimeseriesGroups.Request.GetQuery(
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
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security {
    public var top: Cloudflare.Path.Radar.Email.Security.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Top {
    public struct Tlds: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top {
    public var tlds: Cloudflare.Path.Radar.Email.Security.Top.Tlds { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TlsVersion]? = nil,
        tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TldCategory? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply {
        try await self.contract.radar.email.security.top.tlds.get(
            CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                tldCategory: tldCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct Malicious: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public var malicious: Cloudflare.Path.Radar.Email.Security.Top.Tlds.Malicious { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct Spam: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public var spam: Cloudflare.Path.Radar.Email.Security.Top.Tlds.Spam { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct Spoof: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public var spoof: Cloudflare.Path.Radar.Email.Security.Top.Tlds.Spoof { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct MaliciousStep: Sendable {
        package let contract: CloudflareContracts.API
        package let malicious: String
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public func malicious(_ malicious: String) -> Cloudflare.Path.Radar.Email.Security.Top.Tlds.MaliciousStep { .init(contract: contract, malicious: malicious) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds.MaliciousStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TlsVersion]? = nil,
        tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.TldCategory? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply {
        try await self.contract.radar.email.security.top.tlds.malicious.get(
            malicious: self.malicious,
            CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                tldCategory: tldCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct SpamStep: Sendable {
        package let contract: CloudflareContracts.API
        package let spam: String
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public func spam(_ spam: String) -> Cloudflare.Path.Radar.Email.Security.Top.Tlds.SpamStep { .init(contract: contract, spam: spam) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds.SpamStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TlsVersion]? = nil,
        tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.TldCategory? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply {
        try await self.contract.radar.email.security.top.tlds.spam.get(
            spam: self.spam,
            CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                tldCategory: tldCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public struct SpoofStep: Sendable {
        package let contract: CloudflareContracts.API
        package let spoof: String
    }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds {
    public func spoof(_ spoof: String) -> Cloudflare.Path.Radar.Email.Security.Top.Tlds.SpoofStep { .init(contract: contract, spoof: spoof) }
}

extension Cloudflare.Path.Radar.Email.Security.Top.Tlds.SpoofStep {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Arc]? = nil,
        dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dkim]? = nil,
        dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Dmarc]? = nil,
        spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Spf]? = nil,
        tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TlsVersion]? = nil,
        tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.TldCategory? = nil,
        format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply {
        try await self.contract.radar.email.security.top.tlds.spoof.get(
            spoof: self.spoof,
            CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                arc: arc,
                dkim: dkim,
                dmarc: dmarc,
                spf: spf,
                tlsVersion: tlsVersion,
                tldCategory: tldCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Entities: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var entities: Cloudflare.Path.Radar.Entities { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities {
    public struct Asns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Entities {
    public var asns: Cloudflare.Path.Radar.Entities.Asns { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities.Asns {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        asn: String? = nil,
        location: String? = nil,
        orderBy: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.OrderBy? = nil,
        format: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery {
        try await self.contract.radar.entities.asns.get(
            CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery(limit: limit, offset: offset, asn: asn, location: location, orderBy: orderBy, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Entities.Asns {
    public struct BotnetThreatFeed: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Entities.Asns {
    public var botnetThreatFeed: Cloudflare.Path.Radar.Entities.Asns.BotnetThreatFeed { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities.Asns.BotnetThreatFeed {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        metric: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Metric? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        compareDateRange: String? = nil,
        location: String? = nil,
        asn: [String]? = nil,
        sortOrder: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.SortOrder? = nil,
        format: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get {
        try await self.contract.radar.entities.asns.botnetThreatFeed.get(
            CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery(
                limit: limit,
                offset: offset,
                metric: metric,
                date: date,
                compareDateRange: compareDateRange,
                location: location,
                asn: asn,
                sortOrder: sortOrder,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Entities.Asns {
    public struct Ip: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Entities.Asns {
    public var ip: Cloudflare.Path.Radar.Entities.Asns.Ip { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities.Asns.Ip {
    public func get(
        ip: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Ip,
        format: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get {
        try await self.contract.radar.entities.asns.ip.get(CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery(ip: ip, format: format))
    }
}

extension Cloudflare.Path.Radar.Entities {
    public struct Ip: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Entities {
    public var ip: Cloudflare.Path.Radar.Entities.Ip { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities.Ip {
    public func get(
        ip: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Ip,
        format: CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Ip.Reply.Get {
        try await self.contract.radar.entities.ip.get(CloudflareContracts33.Radar.Entities.Ip.Request.GetQuery(ip: ip, format: format))
    }
}

extension Cloudflare.Path.Radar.Entities {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Entities {
    public var locations: Cloudflare.Path.Radar.Entities.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Entities.Locations {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        location: String? = nil,
        region: String? = nil,
        subregion: String? = nil,
        continent: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Continent? = nil,
        format: CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Locations.Reply.GetQuery {
        try await self.contract.radar.entities.locations.get(
            CloudflareContracts33.Radar.Entities.Locations.Request.GetQuery(
                limit: limit,
                offset: offset,
                location: location,
                region: region,
                subregion: subregion,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Entities {
    public struct Asn: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Entities {
    public func asn(_ asn: Int64) -> Cloudflare.Path.Radar.Entities.Asn { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Entities.Asn {
    public func get(
        includeConfidenceLevel: Bool? = nil,
        format: CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn {
        try await self.contract.radar.entities.asns.get(asn: self.asn, CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery(includeConfidenceLevel: includeConfidenceLevel, format: format))
    }
}

extension Cloudflare.Path.Radar.Entities.Asn {
    public struct AsSet: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Entities.Asn {
    public var asSet: Cloudflare.Path.Radar.Entities.Asn.AsSet { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Entities.Asn.AsSet {
    public func get(
        format: CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get {
        try await self.contract.radar.entities.asns.asSet.get(asn: self.asn, CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery(format: format))
    }
}

extension Cloudflare.Path.Radar.Entities.Asn {
    public struct Rel: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Entities.Asn {
    public var rel: Cloudflare.Path.Radar.Entities.Asn.Rel { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Entities.Asn.Rel {
    public func get(
        asn2: Int64? = nil,
        format: CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get {
        try await self.contract.radar.entities.asns.rel.get(asn: self.asn, CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery(asn2: asn2, format: format))
    }
}

extension Cloudflare.Path.Radar.Entities {
    public struct Location: Sendable {
        package let contract: CloudflareContracts.API
        package let location: String
    }
}

extension Cloudflare.Path.Radar.Entities {
    public func location(_ location: String) -> Cloudflare.Path.Radar.Entities.Location { .init(contract: contract, location: location) }
}

extension Cloudflare.Path.Radar.Entities.Location {
    public func get(
        format: CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Locations.Reply.GetLocation {
        try await self.contract.radar.entities.locations.get(location: self.location, CloudflareContracts33.Radar.Entities.Locations.Request.GetLocationQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Geolocations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var geolocations: Cloudflare.Path.Radar.Geolocations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Geolocations {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        geoId: String? = nil,
        location: String? = nil,
        format: CloudflareContracts33.Radar.Geolocations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Geolocations.Reply.GetQuery {
        try await self.contract.radar.geolocations.get(CloudflareContracts33.Radar.Geolocations.Request.GetQuery(limit: limit, offset: offset, geoId: geoId, location: location, format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Http: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var http: Cloudflare.Path.Radar.Http { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http {
    public var summary: Cloudflare.Path.Radar.Http.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Http.Summary {
    public var botClass: Cloudflare.Path.Radar.Http.Summary.BotClass { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Http.Summary.BotClass {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        deviceType: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.DeviceType]? = nil,
        httpProtocol: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.HttpProtocol]? = nil,
        httpVersion: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.HttpVersion]? = nil,
        ipVersion: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.IpVersion]? = nil,
        os: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.Os]? = nil,
        tlsVersion: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.TlsVersion]? = nil,
        browserFamily: [CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.BrowserFamily]? = nil,
        format: CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpSummaryByBotClassReply {
        try await self.contract.radar.http.summary.botClass.get(
            CloudflareContracts34.Radar.Http.Summary.BotClass.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                deviceType: deviceType,
                httpProtocol: httpProtocol,
                httpVersion: httpVersion,
                ipVersion: ipVersion,
                os: os,
                tlsVersion: tlsVersion,
                browserFamily: browserFamily,
                format: format
            )
        )
    }
}
