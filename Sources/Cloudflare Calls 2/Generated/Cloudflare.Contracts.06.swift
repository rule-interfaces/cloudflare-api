public import Cloudflare_Calls_1
public import Cloudflare_Contracts_31
public import Cloudflare_Contracts_32
public import Cloudflare_Contracts_33
public import Cloudflare_Contracts_35
public import Cloudflare_Contracts_43
import Cloudflare_Contracts_44
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar {
    public struct TcpResetsTimeouts: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var tcpResetsTimeouts: Cloudflare.Path.Radar.TcpResetsTimeouts { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts {
    public var summary: Cloudflare.Path.Radar.TcpResetsTimeouts.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts.Summary {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get {
        try await self.contract.radar.tcpResetsTimeouts.summary.get(
            CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts {
    public var timeseriesGroups: Cloudflare.Path.Radar.TcpResetsTimeouts.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.TcpResetsTimeouts.TimeseriesGroups {
    public func get(
        aggInterval: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get {
        try await self.contract.radar.tcpResetsTimeouts.timeseriesGroups.get(
            CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Tlds: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var tlds: Cloudflare.Path.Radar.Tlds { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Tlds {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        tldManager: String? = nil,
        tldType: CloudflareContracts35.Radar.Tlds.Request.GetQuery.TldType? = nil,
        tld: String? = nil,
        format: CloudflareContracts35.Radar.Tlds.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Tlds.Reply.GetQuery {
        try await self.contract.radar.tlds.get(CloudflareContracts35.Radar.Tlds.Request.GetQuery(limit: limit, offset: offset, tldManager: tldManager, tldType: tldType, tld: tld, format: format))
    }
}

extension Cloudflare.Path.Radar.Tlds {
    public struct Performance: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Tlds {
    public var performance: Cloudflare.Path.Radar.Tlds.Performance { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Tlds.Performance {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Tlds.Performance {
    public var summary: Cloudflare.Path.Radar.Tlds.Performance.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Tlds.Performance.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Tlds.Performance.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Tlds.Performance.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Tlds.Performance.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        nameserver: String? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.tlds.performance.summary.get(
            dimension: self.dimension,
            CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                tld: tld,
                nameserver: nameserver,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Tlds.Performance {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Tlds.Performance {
    public var timeseriesGroups: Cloudflare.Path.Radar.Tlds.Performance.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Tlds.Performance.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Tlds.Performance.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Tlds.Performance.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Tlds.Performance.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        tld: [String]? = nil,
        nameserver: String? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply {
        try await self.contract.radar.tlds.performance.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                tld: tld,
                nameserver: nameserver,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct TrafficAnomalies: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var trafficAnomalies: Cloudflare.Path.Radar.TrafficAnomalies { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.TrafficAnomalies {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Status? = nil,
        type: [CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.TypeValue]? = nil,
        dataSource: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.DataSource? = nil,
        asn: Int64? = nil,
        location: String? = nil,
        origin: String? = nil,
        format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetQuery {
        try await self.contract.radar.trafficAnomalies.get(
            CloudflareContracts35.Radar.TrafficAnomalies.Request.GetQuery(
                limit: limit,
                offset: offset,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                status: status,
                type: type,
                dataSource: dataSource,
                asn: asn,
                location: location,
                origin: origin,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.TrafficAnomalies {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.TrafficAnomalies {
    public var locations: Cloudflare.Path.Radar.TrafficAnomalies.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.TrafficAnomalies.Locations {
    public func get(
        limit: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Status? = nil,
        format: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get {
        try await self.contract.radar.trafficAnomalies.locations.get(
            CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery(limit: limit, dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, status: status, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct VerifiedBots: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var verifiedBots: Cloudflare.Path.Radar.VerifiedBots { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.VerifiedBots {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.VerifiedBots {
    public var top: Cloudflare.Path.Radar.VerifiedBots.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top {
    public struct Bots: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top {
    public var bots: Cloudflare.Path.Radar.VerifiedBots.Top.Bots { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top.Bots {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Reply.Get {
        try await self.contract.radar.verifiedBots.top.bots.get(
            CloudflareContracts35.Radar.VerifiedBots.Top.Bots.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top {
    public var categories: Cloudflare.Path.Radar.VerifiedBots.Top.Categories { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.VerifiedBots.Top.Categories {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get {
        try await self.contract.radar.verifiedBots.top.categories.get(
            CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct ZeroWire: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var zeroWire: Cloudflare.Path.Radar.ZeroWire { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.ZeroWire {
    public struct Briefings: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.ZeroWire {
    public var briefings: Cloudflare.Path.Radar.ZeroWire.Briefings { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.ZeroWire.Briefings {
    public func get(
        query: String? = nil,
        tag: [String]? = nil,
        cve: String? = nil,
        mainAction: [CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery.MainAction]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery {
        try await self.contract.radar.zeroWire.briefings.get(
            CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery(query: query, tag: tag, cve: cve, mainAction: mainAction, limit: limit, offset: offset)
        )
    }
}

extension Cloudflare.Path.Radar.ZeroWire.Briefings {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let slug: String
    }
}

extension Cloudflare.Path.Radar.ZeroWire.Briefings {
    public func callAsFunction(_ slug: String) -> Cloudflare.Path.Radar.ZeroWire.Briefings.Item { .init(contract: contract, slug: slug) }
}

extension Cloudflare.Path.Radar.ZeroWire.Briefings.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug { try await self.contract.radar.zeroWire.briefings.get(slug: self.slug) }
}

extension Cloudflare.Path.Radar {
    public struct Annotation: Sendable {
        package let contract: CloudflareContracts.API
        package let id: String
    }
}

extension Cloudflare.Path.Radar {
    public func annotation(_ id: String) -> Cloudflare.Path.Radar.Annotation { .init(contract: contract, id: id) }
}

extension Cloudflare.Path.Radar.Annotation {
    public func get(format: CloudflareContracts31.Radar.Annotations.Request.GetIdQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Reply.GetId {
        try await self.contract.radar.annotations.get(id: self.id, CloudflareContracts31.Radar.Annotations.Request.GetIdQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Bot: Sendable {
        package let contract: CloudflareContracts.API
        package let botSlug: String
    }
}

extension Cloudflare.Path.Radar {
    public func bot(_ botSlug: String) -> Cloudflare.Path.Radar.Bot { .init(contract: contract, botSlug: botSlug) }
}

extension Cloudflare.Path.Radar.Bot {
    public func get(format: CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Reply.GetBotSlug {
        try await self.contract.radar.bots.get(botSlug: self.botSlug, CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Cve: Sendable {
        package let contract: CloudflareContracts.API
        package let cveId: String
    }
}

extension Cloudflare.Path.Radar {
    public func cve(_ cveId: String) -> Cloudflare.Path.Radar.Cve { .init(contract: contract, cveId: cveId) }
}

extension Cloudflare.Path.Radar.Cve {
    public func get(format: CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Reply.GetCveId {
        try await self.contract.radar.cves.get(cveId: self.cveId, CloudflareContracts32.Radar.Cves.Request.GetCveIdQuery(format: format))
    }
}

extension Cloudflare.Path.Radar.Cve {
    public struct Epss: Sendable {
        package let contract: CloudflareContracts.API
        package let cveId: String
    }
}

extension Cloudflare.Path.Radar.Cve {
    public var epss: Cloudflare.Path.Radar.Cve.Epss { .init(contract: contract, cveId: cveId) }
}

extension Cloudflare.Path.Radar.Cve.Epss {
    public func get(
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        format: CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Epss.Reply.Get {
        try await self.contract.radar.cves.epss.get(
            cveId: self.cveId,
            CloudflareContracts32.Radar.Cves.Epss.Request.GetQuery(dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Alias: Sendable {
        package let contract: CloudflareContracts.API
        package let alias: String
    }
}

extension Cloudflare.Path.Radar {
    public func alias(_ alias: String) -> Cloudflare.Path.Radar.Alias { .init(contract: contract, alias: alias) }
}

extension Cloudflare.Path.Radar.Alias {
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.radar.datasets.get(alias: self.alias) }
}

extension Cloudflare.Path.Radar {
    public struct Geo: Sendable {
        package let contract: CloudflareContracts.API
        package let geoId: String
    }
}

extension Cloudflare.Path.Radar {
    public func geo(_ geoId: String) -> Cloudflare.Path.Radar.Geo { .init(contract: contract, geoId: geoId) }
}

extension Cloudflare.Path.Radar.Geo {
    public func get(format: CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Geolocations.Reply.GetGeoId {
        try await self.contract.radar.geolocations.get(geoId: self.geoId, CloudflareContracts33.Radar.Geolocations.Request.GetGeoIdQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct Tld: Sendable {
        package let contract: CloudflareContracts.API
        package let tld: String
    }
}

extension Cloudflare.Path.Radar {
    public func tld(_ tld: String) -> Cloudflare.Path.Radar.Tld { .init(contract: contract, tld: tld) }
}

extension Cloudflare.Path.Radar.Tld {
    public func get(format: CloudflareContracts35.Radar.Tlds.Request.GetTldQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Tlds.Reply.GetTld {
        try await self.contract.radar.tlds.get(tld: self.tld, CloudflareContracts35.Radar.Tlds.Request.GetTldQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct TrafficAnomaly: Sendable {
        package let contract: CloudflareContracts.API
        package let uuid: String
    }
}

extension Cloudflare.Path.Radar {
    public func trafficAnomaly(_ uuid: String) -> Cloudflare.Path.Radar.TrafficAnomaly { .init(contract: contract, uuid: uuid) }
}

extension Cloudflare.Path.Radar.TrafficAnomaly {
    public func get(
        format: CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Reply.GetUuid {
        try await self.contract.radar.trafficAnomalies.get(uuid: self.uuid, CloudflareContracts35.Radar.TrafficAnomalies.Request.GetUuidQuery(format: format))
    }
}

extension Cloudflare.Path {
    public struct Ready: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var ready: Cloudflare.Path.Ready { .init(contract: contract) }
}

extension Cloudflare.Path.Ready {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.ready.get() }
}

extension Cloudflare.Path {
    public struct SignedUrl: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var signedUrl: Cloudflare.Path.SignedUrl { .init(contract: contract) }
}

extension Cloudflare.Path.SignedUrl {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.signedUrl.get() }
}

extension Cloudflare.Path {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var subscriptions: Cloudflare.Path.Subscriptions { .init(contract: contract) }
}

extension Cloudflare.Path.Subscriptions {
    public func list(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionListResponse {
        try await self.contract.subscriptions.list(CloudflareContracts43.Subscriptions.Request.ListQuery(name: name))
    }

    public func create(name: String, startAt: CloudflareContracts43.Subscriptions.Request.CreateRequest.StartAt) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionIdResponse {
        try await self.contract.subscriptions.create(CloudflareContracts43.Subscriptions.Request.CreateRequest(name: name, startAt: startAt))
    }
}

extension Cloudflare.Path {
    public struct Tenants: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var tenants: Cloudflare.Path.Tenants { .init(contract: contract) }
}

extension Cloudflare.Path {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var user: Cloudflare.Path.User { .init(contract: contract) }
}

extension Cloudflare.Path.User {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleUserResponse { try await self.contract.user.get() }

    public func update(
        country: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        telephone: String? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleUserResponse {
        try await self.contract.user.update(CloudflareContracts44.User.Request.Update(country: country, firstName: firstName, lastName: lastName, telephone: telephone, zipcode: zipcode))
    }
}

extension Cloudflare.Path.User {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var analytics: Cloudflare.Path.User.Analytics { .init(contract: contract) }
}

extension Cloudflare.Path.User.Analytics {
    public struct Dashboard: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Analytics {
    public var dashboard: Cloudflare.Path.User.Analytics.Dashboard { .init(contract: contract) }
}

extension Cloudflare.Path.User.Analytics.Dashboard {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        since: Cloudflare.ZoneAnalyticsApiSinceForm? = nil,
        until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil,
        continuous: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiUserDashboardResponse {
        try await self.contract.user.analytics.dashboard.list(CloudflareContracts44.User.Analytics.Dashboard.Request.ListQuery(since: since, until: until, continuous: continuous))
    }
}

extension Cloudflare.Path.User {
    public struct Argo: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var argo: Cloudflare.Path.User.Argo { .init(contract: contract) }
}
