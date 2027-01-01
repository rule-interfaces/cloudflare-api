public import Cloudflare_Contracts_32
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Stats: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var stats: Cloudflare.Path.Radar.Bgp.Routes.Stats { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Stats {
    public func get(
        asn: Int64? = nil,
        location: String? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get {
        try await self.contract.radar.bgp.routes.stats.get(CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery(asn: asn, location: location, format: format))
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Upstreams: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var upstreams: Cloudflare.Path.Radar.Bgp.Routes.Upstreams { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Upstreams {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Upstreams {
    public func callAsFunction(_ asn: Int64) -> Cloudflare.Path.Radar.Bgp.Routes.Upstreams.Item { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Upstreams.Item {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Upstreams.Item {
    public var timeseries: Cloudflare.Path.Radar.Bgp.Routes.Upstreams.Item.Timeseries { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Upstreams.Item.Timeseries {
    public func get(
        ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.IpVersion? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get {
        try await self.contract.radar.bgp.routes.upstreams.timeseries.get(
            asn: self.asn,
            CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery(ipVersion: ipVersion, dateStart: dateStart, dateEnd: dateEnd, limit: limit, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Rpki: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var rpki: Cloudflare.Path.Radar.Bgp.Rpki { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki {
    public struct Aspa: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki {
    public var aspa: Cloudflare.Path.Radar.Bgp.Rpki.Aspa { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public struct Changes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public var changes: Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Changes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Changes {
    public func get(
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        asn: Int64? = nil,
        includeAsnInfo: Bool? = nil,
        format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Reply.Get {
        try await self.contract.radar.bgp.rpki.aspa.changes.get(
            CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Changes.Request.GetQuery(dateStart: dateStart, dateEnd: dateEnd, asn: asn, includeAsnInfo: includeAsnInfo, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public struct Snapshot: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public var snapshot: Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Snapshot { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Snapshot {
    public func get(
        customerAsn: Int64? = nil,
        providerAsn: Int64? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeAsnInfo: Bool? = nil,
        format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Reply.Get {
        try await self.contract.radar.bgp.rpki.aspa.snapshot.get(
            CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Snapshot.Request.GetQuery(customerAsn: customerAsn, providerAsn: providerAsn, date: date, includeAsnInfo: includeAsnInfo, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa {
    public var timeseries: Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Aspa.Timeseries {
    public func get(
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: [String]? = nil,
        rir: [CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Rir]? = nil,
        location: [String]? = nil,
        format: CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply {
        try await self.contract.radar.bgp.rpki.aspa.timeseries.get(
            CloudflareContracts32.Radar.Bgp.Rpki.Aspa.Timeseries.Request.GetQuery(dateStart: dateStart, dateEnd: dateEnd, name: name, rir: rir, location: location, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki {
    public struct Roas: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki {
    public var roas: Cloudflare.Path.Radar.Bgp.Rpki.Roas { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Roas {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Roas {
    public var timeseries: Cloudflare.Path.Radar.Bgp.Rpki.Roas.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Rpki.Roas.Timeseries {
    public func get(
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metric: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Metric? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        name: [String]? = nil,
        format: CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply {
        try await self.contract.radar.bgp.rpki.roas.timeseries.get(
            CloudflareContracts32.Radar.Bgp.Rpki.Roas.Timeseries.Request.GetQuery(dateStart: dateStart, dateEnd: dateEnd, metric: metric, asn: asn, location: location, name: name, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var timeseries: Cloudflare.Path.Radar.Bgp.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Timeseries {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        prefix: [String]? = nil,
        updateType: [CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.UpdateType]? = nil,
        asn: [String]? = nil,
        format: CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Timeseries.Reply.Get {
        try await self.contract.radar.bgp.timeseries.get(
            CloudflareContracts32.Radar.Bgp.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                prefix: prefix,
                updateType: updateType,
                asn: asn,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var top: Cloudflare.Path.Radar.Bgp.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Top {
    public var ases: Cloudflare.Path.Radar.Bgp.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Top.Ases {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        prefix: [String]? = nil,
        updateType: [CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.UpdateType]? = nil,
        format: CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Ases.Reply.Get {
        try await self.contract.radar.bgp.top.ases.get(
            CloudflareContracts32.Radar.Bgp.Top.Ases.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                prefix: prefix,
                updateType: updateType,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Top.Ases {
    public struct Prefixes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Top.Ases {
    public var prefixes: Cloudflare.Path.Radar.Bgp.Top.Ases.Prefixes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Top.Ases.Prefixes {
    public func get(
        country: String? = nil,
        limit: Int64? = nil,
        format: CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Reply.Get {
        try await self.contract.radar.bgp.top.ases.prefixes.get(CloudflareContracts32.Radar.Bgp.Top.Ases.Prefixes.Request.GetQuery(country: country, limit: limit, format: format))
    }
}

extension Cloudflare.Path.Radar.Bgp.Top {
    public struct Prefixes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Top {
    public var prefixes: Cloudflare.Path.Radar.Bgp.Top.Prefixes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Top.Prefixes {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        updateType: [CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.UpdateType]? = nil,
        format: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get {
        try await self.contract.radar.bgp.top.prefixes.get(
            CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                updateType: updateType,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Bots: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var bots: Cloudflare.Path.Radar.Bots { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        botCategory: CloudflareContracts32.Radar.Bots.Request.GetQuery.BotCategory? = nil,
        botOperator: String? = nil,
        kind: CloudflareContracts32.Radar.Bots.Request.GetQuery.Kind? = nil,
        botVerificationStatus: String? = nil,
        format: CloudflareContracts32.Radar.Bots.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Reply.GetQuery {
        try await self.contract.radar.bots.get(
            CloudflareContracts32.Radar.Bots.Request.GetQuery(
                limit: limit,
                offset: offset,
                botCategory: botCategory,
                botOperator: botOperator,
                kind: kind,
                botVerificationStatus: botVerificationStatus,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bots {
    public struct Crawlers: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots {
    public var crawlers: Cloudflare.Path.Radar.Bots.Crawlers { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.Crawlers {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots.Crawlers {
    public var summary: Cloudflare.Path.Radar.Bots.Crawlers.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Bots.Crawlers.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        botOperator: [String]? = nil,
        vertical: [String]? = nil,
        industry: [String]? = nil,
        clientType: [CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ClientType]? = nil,
        responseStatus: [String]? = nil,
        responseStatusCategory: [CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ResponseStatusCategory]? = nil,
        format: CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get {
        try await self.contract.radar.bots.crawlers.summary.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                botOperator: botOperator,
                vertical: vertical,
                industry: industry,
                clientType: clientType,
                responseStatus: responseStatus,
                responseStatusCategory: responseStatusCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bots.Crawlers {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots.Crawlers {
    public var timeseriesGroups: Cloudflare.Path.Radar.Bots.Crawlers.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Bots.Crawlers.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Bots.Crawlers.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        botOperator: [String]? = nil,
        vertical: [String]? = nil,
        industry: [String]? = nil,
        clientType: [CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ClientType]? = nil,
        responseStatus: [String]? = nil,
        responseStatusCategory: [CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory]? = nil,
        format: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get {
        try await self.contract.radar.bots.crawlers.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                botOperator: botOperator,
                vertical: vertical,
                industry: industry,
                clientType: clientType,
                responseStatus: responseStatus,
                responseStatusCategory: responseStatusCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bots {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots {
    public var summary: Cloudflare.Path.Radar.Bots.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Bots.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Bots.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Bots.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        bot: [String]? = nil,
        botOperator: [String]? = nil,
        botCategory: [CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotCategory]? = nil,
        botKind: [CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotKind]? = nil,
        botVerificationStatus: [String]? = nil,
        format: CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.bots.summary.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                bot: bot,
                botOperator: botOperator,
                botCategory: botCategory,
                botKind: botKind,
                botVerificationStatus: botVerificationStatus,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bots {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots {
    public var timeseries: Cloudflare.Path.Radar.Bots.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.Timeseries {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        bot: [String]? = nil,
        botOperator: [String]? = nil,
        botCategory: [CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotCategory]? = nil,
        botKind: [CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotKind]? = nil,
        botVerificationStatus: [String]? = nil,
        format: CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.bots.timeseries.get(
            CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                bot: bot,
                botOperator: botOperator,
                botCategory: botCategory,
                botKind: botKind,
                botVerificationStatus: botVerificationStatus,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bots {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bots {
    public var timeseriesGroups: Cloudflare.Path.Radar.Bots.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bots.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Bots.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Bots.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Bots.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        bot: [String]? = nil,
        botOperator: [String]? = nil,
        botCategory: [CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotCategory]? = nil,
        botKind: [CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotKind]? = nil,
        botVerificationStatus: [String]? = nil,
        format: CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.bots.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                bot: bot,
                botOperator: botOperator,
                botCategory: botCategory,
                botKind: botKind,
                botVerificationStatus: botVerificationStatus,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Ct: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var ct: Cloudflare.Path.Radar.Ct { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct {
    public struct Authorities: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ct {
    public var authorities: Cloudflare.Path.Radar.Ct.Authorities { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct.Authorities {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery {
        try await self.contract.radar.ct.authorities.get(CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery(limit: limit, offset: offset, format: format))
    }
}

extension Cloudflare.Path.Radar.Ct {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ct {
    public var logs: Cloudflare.Path.Radar.Ct.Logs { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ct.Logs {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        format: CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery {
        try await self.contract.radar.ct.logs.get(CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery(limit: limit, offset: offset, format: format))
    }
}
