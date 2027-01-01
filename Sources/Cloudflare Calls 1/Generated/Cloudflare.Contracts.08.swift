public import Cloudflare_Contracts_31
public import Cloudflare_Contracts_32
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                asCategory: asCategory,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public var top: Cloudflare.Path.Radar.Attacks.Layer7.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public var ases: Cloudflare.Path.Radar.Attacks.Layer7.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Ases {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Ases {
    public var origin: Cloudflare.Path.Radar.Attacks.Layer7.Top.Ases.Origin { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Ases.Origin {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.MitigationProduct]? = nil,
        asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.AsCategory]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get {
        try await self.contract.radar.attacks.layer7.top.ases.origin.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                asCategory: asCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public struct Attacks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public var attacks: Cloudflare.Path.Radar.Attacks.Layer7.Top.Attacks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Attacks {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.MitigationProduct]? = nil,
        limitDirection: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.LimitDirection? = nil,
        limitPerLocation: Int64? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get {
        try await self.contract.radar.attacks.layer7.top.attacks.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                mitigationProduct: mitigationProduct,
                limitDirection: limitDirection,
                limitPerLocation: limitPerLocation,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer7.Top.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Industry {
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
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.attacks.layer7.top.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public var locations: Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations {
    public var origin: Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations.Origin { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations.Origin {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.MitigationProduct]? = nil,
        asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.AsCategory]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply {
        try await self.contract.radar.attacks.layer7.top.locations.origin.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                asCategory: asCategory,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations {
    public struct Target: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations {
    public var target: Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations.Target { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Locations.Target {
    public func get(
        limit: Int64? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        continent: [String]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply {
        try await self.contract.radar.attacks.layer7.top.locations.target.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                continent: continent,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer7.Top.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Top.Vertical {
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
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
        try await self.contract.radar.attacks.layer7.top.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery(
                limit: limit,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Bgp: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var bgp: Cloudflare.Path.Radar.Bgp { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Hijacks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var hijacks: Cloudflare.Path.Radar.Bgp.Hijacks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Hijacks {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Hijacks {
    public var events: Cloudflare.Path.Radar.Bgp.Hijacks.Events { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Hijacks.Events {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        eventId: Int64? = nil,
        hijackerAsn: Int64? = nil,
        victimAsn: Int64? = nil,
        involvedAsn: Int64? = nil,
        involvedCountry: String? = nil,
        prefix: String? = nil,
        minConfidence: Int64? = nil,
        maxConfidence: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortBy: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortBy? = nil,
        sortOrder: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.SortOrder? = nil,
        format: CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Hijacks.Events.Reply.Get {
        try await self.contract.radar.bgp.hijacks.events.get(
            CloudflareContracts32.Radar.Bgp.Hijacks.Events.Request.GetQuery(
                page: page,
                perPage: perPage,
                eventId: eventId,
                hijackerAsn: hijackerAsn,
                victimAsn: victimAsn,
                involvedAsn: involvedAsn,
                involvedCountry: involvedCountry,
                prefix: prefix,
                minConfidence: minConfidence,
                maxConfidence: maxConfidence,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                sortBy: sortBy,
                sortOrder: sortOrder,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Ips: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var ips: Cloudflare.Path.Radar.Bgp.Ips { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Ips {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Ips {
    public var timeseries: Cloudflare.Path.Radar.Bgp.Ips.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Ips.Timeseries {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        ipVersion: [CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.IpVersion]? = nil,
        includeDelay: Bool? = nil,
        format: CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Reply.Get {
        try await self.contract.radar.bgp.ips.timeseries.get(
            CloudflareContracts32.Radar.Bgp.Ips.Timeseries.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                ipVersion: ipVersion,
                includeDelay: includeDelay,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Ips {
    public struct Top: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Ips {
    public var top: Cloudflare.Path.Radar.Bgp.Ips.Top { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Ips.Top {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Ips.Top {
    public var ases: Cloudflare.Path.Radar.Bgp.Ips.Top.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Ips.Top.Ases {
    public func get(
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        metric: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Metric? = nil,
        country: String? = nil,
        format: CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Reply.Get {
        try await self.contract.radar.bgp.ips.top.ases.get(CloudflareContracts32.Radar.Bgp.Ips.Top.Ases.Request.GetQuery(date: date, limit: limit, metric: metric, country: country, format: format))
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Leaks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var leaks: Cloudflare.Path.Radar.Bgp.Leaks { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Leaks {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Leaks {
    public var events: Cloudflare.Path.Radar.Bgp.Leaks.Events { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Leaks.Events {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        eventId: Int64? = nil,
        leakAsn: Int64? = nil,
        involvedAsn: Int64? = nil,
        involvedCountry: String? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortBy: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortBy? = nil,
        sortOrder: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.SortOrder? = nil,
        format: CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Leaks.Events.Reply.Get {
        try await self.contract.radar.bgp.leaks.events.get(
            CloudflareContracts32.Radar.Bgp.Leaks.Events.Request.GetQuery(
                page: page,
                perPage: perPage,
                eventId: eventId,
                leakAsn: leakAsn,
                involvedAsn: involvedAsn,
                involvedCountry: involvedCountry,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                sortBy: sortBy,
                sortOrder: sortOrder,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp {
    public var routes: Cloudflare.Path.Radar.Bgp.Routes { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Ases: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var ases: Cloudflare.Path.Radar.Bgp.Routes.Ases { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Ases {
    public func get(
        location: String? = nil,
        limit: Int64? = nil,
        sortBy: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortBy? = nil,
        sortOrder: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortOrder? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get {
        try await self.contract.radar.bgp.routes.ases.get(
            CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery(location: location, limit: limit, sortBy: sortBy, sortOrder: sortOrder, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Moas: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var moas: Cloudflare.Path.Radar.Bgp.Routes.Moas { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Moas {
    public func get(
        origin: Int64? = nil,
        prefix: String? = nil,
        invalidOnly: Bool? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get {
        try await self.contract.radar.bgp.routes.moas.get(CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery(origin: origin, prefix: prefix, invalidOnly: invalidOnly, format: format))
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Paths: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var paths: Cloudflare.Path.Radar.Bgp.Routes.Paths { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Paths {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let asn: Int64
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Paths {
    public func callAsFunction(_ asn: Int64) -> Cloudflare.Path.Radar.Bgp.Routes.Paths.Item { .init(contract: contract, asn: asn) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Paths.Item {
    public func get(
        ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.IpVersion? = nil,
        collector: String? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get {
        try await self.contract.radar.bgp.routes.paths.get(asn: self.asn, CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery(ipVersion: ipVersion, collector: collector, format: format))
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Pfx2as: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var pfx2as: Cloudflare.Path.Radar.Bgp.Routes.Pfx2as { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Pfx2as {
    public func get(
        prefix: String? = nil,
        origin: Int64? = nil,
        rpkiStatus: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.RpkiStatus? = nil,
        longestPrefixMatch: Bool? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get {
        try await self.contract.radar.bgp.routes.pfx2as.get(
            CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery(prefix: prefix, origin: origin, rpkiStatus: rpkiStatus, longestPrefixMatch: longestPrefixMatch, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public struct Realtime: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Bgp.Routes {
    public var realtime: Cloudflare.Path.Radar.Bgp.Routes.Realtime { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Bgp.Routes.Realtime {
    public func get(
        prefix: String? = nil,
        format: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get {
        try await self.contract.radar.bgp.routes.realtime.get(CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery(prefix: prefix, format: format))
    }
}
