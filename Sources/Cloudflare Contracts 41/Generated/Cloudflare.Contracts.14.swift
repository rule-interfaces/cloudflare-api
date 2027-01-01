public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseAggregate
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/analytics/aggregate/current"
        HTTP.Query.form(CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumAnalyticsQueryResponseAggregate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("appID")
        public var appId: String?
        public var coloName: String?

        public init(appId: String? = nil, coloName: String? = nil) {
            self.appId = appId
            self.coloName = coloName
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            var current: CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate.Current { get }
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bytime: Bytime.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseSingle
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/analytics/events/bytime"
        HTTP.Query.form(CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumAnalyticsQueryResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumAnalyticsQueryResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var timeDelta: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.TimeDelta
        public var dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Dimensions]?
        public var sort: [String]?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Metrics]?
        public var filters: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            timeDelta: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.TimeDelta,
            dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Dimensions]? = nil,
            sort: [String]? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Metrics]? = nil,
            filters: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.timeDelta = timeDelta
            self.dimensions = dimensions
            self.sort = sort
            self.until = until
            self.metrics = metrics
            self.filters = filters
            self.since = since
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Dimensions {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.Metrics {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery {
    public enum Dimensions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case event
        case appId = "appID"
        case coloName
        case ipVersion
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery {
    public enum Metrics: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case count
        case bytesIngress
        case bytesEgress
        case durationAvg
        case durationMedian
        case duration90th
        case duration99th
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime.Request.GetQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case year
        case quarter
        case month
        case week
        case day
        case hour
        case dekaminute
        case minute
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsQueryResponseSingle
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/analytics/events/summary"
        HTTP.Query.form(CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumAnalyticsQueryResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumAnalyticsQueryResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Dimensions]?
        public var sort: [String]?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Metrics]?
        public var filters: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            dimensions: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Dimensions]? = nil,
            sort: [String]? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metrics: [CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Metrics]? = nil,
            filters: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.dimensions = dimensions
            self.sort = sort
            self.until = until
            self.metrics = metrics
            self.filters = filters
            self.since = since
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Dimensions {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery.Metrics {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery {
    public enum Dimensions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case event
        case appId = "appID"
        case coloName
        case ipVersion
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary.Request.GetQuery {
    public enum Metrics: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case count
        case bytesIngress
        case bytesEgress
        case durationAvg
        case durationMedian
        case duration90th
        case duration99th
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var bytime: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Bytime { get }
            var summary: CloudflareContracts41.Zones.Spectrum.Analytics.Events.Summary { get }
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics.Events: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts41.Zones.Spectrum.Analytics.Aggregate { get }
            var events: CloudflareContracts41.Zones.Spectrum.Analytics.Events { get }
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Analytics: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigCollection
            func create(zoneId: String, _ request: Cloudflare.SpectrumConfigUpdateAppConfig) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle
            func get(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle
            func replace(zoneId: String, appId: String, _ request: Cloudflare.SpectrumConfigUpdateAppConfig) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigAppConfigSingle
            func delete(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumConfigApiResponseSingleId
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps: HTTP.Interface {}

extension CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/apps"
        HTTP.Query.form(CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigAppConfigCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigAppConfigCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "spectrum/apps"
        HTTP.Body.json(Cloudflare.SpectrumConfigUpdateAppConfig.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigAppConfigSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigAppConfigSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.GetZoneIdAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "spectrum/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigAppConfigSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigAppConfigSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "spectrum/apps"
        \.appId
        HTTP.Body.json(Cloudflare.SpectrumConfigUpdateAppConfig.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigAppConfigSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigAppConfigSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "spectrum/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SpectrumConfigApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SpectrumConfigApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Direction?
        public var order: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Order?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Direction? = nil,
            order: CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Order? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.order = order
        }
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts41.Zones.Spectrum.Apps.Request.GetZoneIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `protocol`
        case appId = "app_id"
        case createdOn = "created_on"
        case modifiedOn = "modified_on"
        case dns
    }
}
