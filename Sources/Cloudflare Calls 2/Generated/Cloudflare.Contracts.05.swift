public import Cloudflare_Calls_1
public import Cloudflare_Contracts_34
public import Cloudflare_Contracts_35
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Origins {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let slug: String
    }
}

extension Cloudflare.Path.Radar.Origins {
    public func callAsFunction(_ slug: String) -> Cloudflare.Path.Radar.Origins.Item { .init(contract: contract, slug: slug) }
}

extension Cloudflare.Path.Radar.Origins.Item {
    public func get(format: CloudflareContracts34.Radar.Origins.Request.GetSlugQuery.Format? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Origins.Reply.GetSlug {
        try await self.contract.radar.origins.get(slug: self.slug, CloudflareContracts34.Radar.Origins.Request.GetSlugQuery(format: format))
    }
}

extension Cloudflare.Path.Radar {
    public struct PostQuantum: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var postQuantum: Cloudflare.Path.Radar.PostQuantum { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.PostQuantum {
    public var origin: Cloudflare.Path.Radar.PostQuantum.Origin { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin {
    public var summary: Cloudflare.Path.Radar.PostQuantum.Origin.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.PostQuantum.Origin.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.postQuantum.origin.summary.get(
            dimension: self.dimension,
            CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery(name: name, dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin {
    public var timeseriesGroups: Cloudflare.Path.Radar.PostQuantum.Origin.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.PostQuantum.Origin.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.PostQuantum.Origin.TimeseriesGroups.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.postQuantum.origin.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery(name: name, dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.PostQuantum {
    public struct Tls: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.PostQuantum {
    public var tls: Cloudflare.Path.Radar.PostQuantum.Tls { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum.Tls {
    public struct Support: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.PostQuantum.Tls {
    public var support: Cloudflare.Path.Radar.PostQuantum.Tls.Support { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.PostQuantum.Tls.Support {
    public func get(host: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get {
        try await self.contract.radar.postQuantum.tls.support.get(CloudflareContracts35.Radar.PostQuantum.Tls.Support.Request.GetQuery(host: host))
    }
}

extension Cloudflare.Path.Radar {
    public struct Quality: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var quality: Cloudflare.Path.Radar.Quality { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality {
    public struct Iqi: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality {
    public var iqi: Cloudflare.Path.Radar.Quality.Iqi { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Iqi {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Iqi {
    public var summary: Cloudflare.Path.Radar.Quality.Iqi.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Iqi.Summary {
    public func get(
        metric: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Metric,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get {
        try await self.contract.radar.quality.iqi.summary.get(
            CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery(
                metric: metric,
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

extension Cloudflare.Path.Radar.Quality.Iqi {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Iqi {
    public var timeseriesGroups: Cloudflare.Path.Radar.Quality.Iqi.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Iqi.TimeseriesGroups {
    public func get(
        metric: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Metric,
        aggInterval: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        interpolation: Bool? = nil,
        format: CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply {
        try await self.contract.radar.quality.iqi.timeseriesGroups.get(
            CloudflareContracts35.Radar.Quality.Iqi.TimeseriesGroups.Request.GetQuery(
                metric: metric,
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                interpolation: interpolation,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Quality {
    public struct Speed: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality {
    public var speed: Cloudflare.Path.Radar.Quality.Speed { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public struct Histogram: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public var histogram: Cloudflare.Path.Radar.Quality.Speed.Histogram { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed.Histogram {
    public func get(
        name: [String]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        bucketSize: Int64? = nil,
        metricGroup: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.MetricGroup? = nil,
        format: CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Histogram.Reply.Get {
        try await self.contract.radar.quality.speed.histogram.get(
            CloudflareContracts35.Radar.Quality.Speed.Histogram.Request.GetQuery(
                name: name,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                bucketSize: bucketSize,
                metricGroup: metricGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public var summary: Cloudflare.Path.Radar.Quality.Speed.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed.Summary {
    public func get(
        name: [String]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        format: CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Summary.Reply.Get {
        try await self.contract.radar.quality.speed.summary.get(
            CloudflareContracts35.Radar.Quality.Speed.Summary.Request.GetQuery(name: name, dateEnd: dateEnd, asn: asn, location: location, continent: continent, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Speed {
    public var top: Cloudflare.Path.Radar.Quality.Speed.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top {
    public var ases: Cloudflare.Path.Radar.Quality.Speed.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top.Ases {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.OrderBy? = nil,
        reverse: Bool? = nil,
        format: CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Reply.Get {
        try await self.contract.radar.quality.speed.top.ases.get(
            CloudflareContracts35.Radar.Quality.Speed.Top.Ases.Request.GetQuery(
                limit: limit,
                name: name,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                orderBy: orderBy,
                reverse: reverse,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top {
    public var locations: Cloudflare.Path.Radar.Quality.Speed.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Quality.Speed.Top.Locations {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        orderBy: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.OrderBy? = nil,
        reverse: Bool? = nil,
        format: CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Reply.Get {
        try await self.contract.radar.quality.speed.top.locations.get(
            CloudflareContracts35.Radar.Quality.Speed.Top.Locations.Request.GetQuery(
                limit: limit,
                name: name,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                orderBy: orderBy,
                reverse: reverse,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Ranking: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var ranking: Cloudflare.Path.Radar.Ranking { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public var domain: Cloudflare.Path.Radar.Ranking.Domain { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking {
    public struct InternetServices: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public var internetServices: Cloudflare.Path.Radar.Ranking.InternetServices { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public var categories: Cloudflare.Path.Radar.Ranking.InternetServices.Categories { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices.Categories {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        format: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get {
        try await self.contract.radar.ranking.internetServices.categories.get(
            CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery(limit: limit, name: name, date: date, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public var timeseriesGroups: Cloudflare.Path.Radar.Ranking.InternetServices.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices.TimeseriesGroups {
    public func get(
        serviceCategory: [String]? = nil,
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetRankingInternetServicesTimeseriesReply {
        try await self.contract.radar.ranking.internetServices.timeseriesGroups.get(
            CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery(
                serviceCategory: serviceCategory,
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices {
    public var top: Cloudflare.Path.Radar.Ranking.InternetServices.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.InternetServices.Top {
    public func get(
        serviceCategory: [String]? = nil,
        limit: Int64? = nil,
        name: [String]? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        format: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get {
        try await self.contract.radar.ranking.internetServices.top.get(
            CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery(serviceCategory: serviceCategory, limit: limit, name: name, date: date, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public var timeseriesGroups: Cloudflare.Path.Radar.Ranking.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.TimeseriesGroups {
    public func get(
        limit: Int64? = nil,
        rankingType: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.RankingType? = nil,
        name: [String]? = nil,
        location: [String]? = nil,
        domains: [String]? = nil,
        domainCategory: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetRankingInternetServicesTimeseriesReply {
        try await self.contract.radar.ranking.timeseriesGroups.get(
            CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery(
                limit: limit,
                rankingType: rankingType,
                name: name,
                location: location,
                domains: domains,
                domainCategory: domainCategory,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public var top: Cloudflare.Path.Radar.Ranking.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ranking.Top {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        location: [String]? = nil,
        domainCategory: [String]? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        rankingType: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.RankingType? = nil,
        format: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.Top.Reply.Get {
        try await self.contract.radar.ranking.top.get(
            CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery(limit: limit, name: name, location: location, domainCategory: domainCategory, date: date, rankingType: rankingType, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public struct DomainStep: Sendable {
        package let contract: CloudflareContracts.API
        package let domain: String
    }
}

extension Cloudflare.Path.Radar.Ranking {
    public func domain(_ domain: String) -> Cloudflare.Path.Radar.Ranking.DomainStep { .init(contract: contract, domain: domain) }
}

extension Cloudflare.Path.Radar.Ranking.DomainStep {
    public func get(
        limit: Int64? = nil,
        rankingType: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.RankingType? = nil,
        name: [String]? = nil,
        includeTopLocations: Bool? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        format: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.Domain.Reply.Get {
        try await self.contract.radar.ranking.domain.get(
            domain: self.domain,
            CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery(limit: limit, rankingType: rankingType, name: name, includeTopLocations: includeTopLocations, date: date, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct RobotsTxt: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var robotsTxt: Cloudflare.Path.Radar.RobotsTxt { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.RobotsTxt {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.RobotsTxt {
    public var top: Cloudflare.Path.Radar.RobotsTxt.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top {
    public struct DomainCategories: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top {
    public var domainCategories: Cloudflare.Path.Radar.RobotsTxt.Top.DomainCategories { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top.DomainCategories {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        format: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get {
        try await self.contract.radar.robotsTxt.top.domainCategories.get(
            CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery(limit: limit, name: name, date: date, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top {
    public struct UserAgents: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top {
    public var userAgents: Cloudflare.Path.Radar.RobotsTxt.Top.UserAgents { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top.UserAgents {
    public struct Directive: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top.UserAgents {
    public var directive: Cloudflare.Path.Radar.RobotsTxt.Top.UserAgents.Directive { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.RobotsTxt.Top.UserAgents.Directive {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
        domainCategory: [String]? = nil,
        directive: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Directive? = nil,
        format: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get {
        try await self.contract.radar.robotsTxt.top.userAgents.directive.get(
            CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery(limit: limit, name: name, date: date, domainCategory: domainCategory, directive: directive, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var search: Cloudflare.Path.Radar.Search { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Search {
    public struct Global: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Search {
    public var global: Cloudflare.Path.Radar.Search.Global { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Search.Global {
    public func get(
        query: String,
        limit: Int64? = nil,
        limitPerGroup: Int64? = nil,
        include: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Include]? = nil,
        exclude: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Exclude]? = nil,
        format: CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Search.Global.Reply.Get {
        try await self.contract.radar.search.global.get(
            CloudflareContracts35.Radar.Search.Global.Request.GetQuery(query: query, limit: limit, limitPerGroup: limitPerGroup, include: include, exclude: exclude, format: format)
        )
    }
}
