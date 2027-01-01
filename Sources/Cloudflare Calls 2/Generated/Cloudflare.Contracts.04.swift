public import Cloudflare_Calls_1
public import Cloudflare_Contracts_34
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public var botClass: Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.BotClass { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.BotClass {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Compromised]? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpSummaryByBotClassReply {
        try await self.contract.radar.leakedCredentialChecks.summary.botClass.get(
            CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.BotClass.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                compromised: compromised,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public struct Compromised: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public var compromised: Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.Compromised { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.Compromised {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.BotClass]? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Reply.Get {
        try await self.contract.radar.leakedCredentialChecks.summary.compromised.get(
            CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Compromised.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                botClass: botClass,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.BotClass]? = nil,
        compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Compromised]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.leakedCredentialChecks.summary.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.LeakedCredentialChecks.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                botClass: botClass,
                compromised: compromised,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks {
    public var timeseriesGroups: Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public struct BotClass: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public var botClass: Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Compromised]? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetHttpTimeseriesGroupByBotClassReply {
        try await self.contract.radar.leakedCredentialChecks.timeseriesGroups.botClass.get(
            CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                compromised: compromised,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public struct Compromised: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public var compromised: Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.BotClass]? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get {
        try await self.contract.radar.leakedCredentialChecks.timeseriesGroups.compromised.get(
            CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                botClass: botClass,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.LeakedCredentialChecks.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.BotClass]? = nil,
        compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Compromised]? = nil,
        checkResult: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.CheckResult]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.leakedCredentialChecks.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                botClass: botClass,
                compromised: compromised,
                checkResult: checkResult,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Netflows: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var netflows: Cloudflare.Path.Radar.Netflows { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public var summary: Cloudflare.Path.Radar.Netflows.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.Summary {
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
        format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery {
        try await self.contract.radar.netflows.summary.get(
            CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Netflows.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Netflows.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Netflows.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Netflows.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.AsCategory]? = nil,
        product: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Product]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.netflows.summary.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                product: product,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public var timeseries: Cloudflare.Path.Radar.Netflows.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.Timeseries {
    public func get(
        aggInterval: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asCategory: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AsCategory]? = nil,
        product: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Product]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        normalization: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesReply {
        try await self.contract.radar.netflows.timeseries.get(
            CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asCategory: asCategory,
                product: product,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public var timeseriesGroups: Cloudflare.Path.Radar.Netflows.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Netflows.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Netflows.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Netflows.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        asCategory: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
        product: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Product]? = nil,
        format: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.netflows.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                asCategory: asCategory,
                product: product,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows {
    public var top: Cloudflare.Path.Radar.Netflows.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows.Top {
    public var ases: Cloudflare.Path.Radar.Netflows.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.Top.Ases {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.AsCategory]? = nil,
        format: CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get {
        try await self.contract.radar.netflows.top.ases.get(
            CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Netflows.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Netflows.Top {
    public var locations: Cloudflare.Path.Radar.Netflows.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Netflows.Top.Locations {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        geoId: [String]? = nil,
        asCategory: [CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.AsCategory]? = nil,
        format: CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply {
        try await self.contract.radar.netflows.top.locations.get(
            CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                geoId: geoId,
                asCategory: asCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Origins: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var origins: Cloudflare.Path.Radar.Origins { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Origins {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        format: CloudflareContracts34.Radar.Origins.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Origins.Reply.GetQuery {
        try await self.contract.radar.origins.get(CloudflareContracts34.Radar.Origins.Request.GetQuery(limit: limit, offset: offset, format: format))
    }
}

extension Cloudflare.Path.Radar.Origins {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Origins {
    public var summary: Cloudflare.Path.Radar.Origins.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Origins.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Origins.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Origins.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Origins.Summary.Item {
    public func get(
        metric: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Metric,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        origin: [CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Origin]? = nil,
        region: [String]? = nil,
        format: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.origins.summary.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery(
                metric: metric,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                origin: origin,
                region: region,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Origins {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Origins {
    public var timeseries: Cloudflare.Path.Radar.Origins.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Origins.Timeseries {
    public func get(
        origin: [CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Origin],
        metric: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Metric,
        aggInterval: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        region: [String]? = nil,
        format: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.origins.timeseries.get(
            CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery(
                origin: origin,
                metric: metric,
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                region: region,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Origins {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Origins {
    public var timeseriesGroups: Cloudflare.Path.Radar.Origins.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Origins.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Origins.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Origins.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Origins.TimeseriesGroups.Item {
    public func get(
        metric: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Metric,
        aggInterval: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        origin: [CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Origin]? = nil,
        region: [String]? = nil,
        normalization: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply {
        try await self.contract.radar.origins.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery(
                metric: metric,
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                origin: origin,
                region: region,
                normalization: normalization,
                format: format
            )
        )
    }
}
