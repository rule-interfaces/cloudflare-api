public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_5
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
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts35.Radar.Tlds.Performance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tlds/performance/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetOriginsTimeseriesGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetOriginsTimeseriesGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var location: [String]?
        public var continent: [String]?
        public var tld: [String]?
        public var nameserver: String?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.Format?

        public init(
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
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.tld = tld
            self.nameserver = nameserver
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Performance: Performance.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts35.Radar.Tlds.Performance.Summary { get }
            var timeseriesGroups: CloudflareContracts35.Radar.Tlds.Performance.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance: HTTP.Interface {}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tlds: Tlds.Interface, Sendable {
        public protocol Interface {
            var performance: CloudflareContracts35.Radar.Tlds.Performance { get }
            func get(_ query: CloudflareContracts35.Radar.Tlds.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Tlds.Reply.GetQuery
            func get(tld: String, _ query: CloudflareContracts35.Radar.Tlds.Request.GetTldQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Tlds.Reply.GetTld
        }
    }
}

extension CloudflareContracts35.Radar.Tlds: HTTP.Interface {}

extension CloudflareContracts35.Radar.Tlds.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tlds"
        HTTP.Query.form(CloudflareContracts35.Radar.Tlds.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Tlds.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Tlds.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Tlds.GetTld: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tlds"
        \.tld
        HTTP.Query.form(CloudflareContracts35.Radar.Tlds.Request.GetTldQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Tlds.Reply.GetTld.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Tlds.Reply.GetTld.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Tlds {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Tlds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("tldManager")
        public var tldManager: String?
        @Named("tldType")
        public var tldType: CloudflareContracts35.Radar.Tlds.Request.GetQuery.TldType?
        public var tld: String?
        public var format: CloudflareContracts35.Radar.Tlds.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            tldManager: String? = nil,
            tldType: CloudflareContracts35.Radar.Tlds.Request.GetQuery.TldType? = nil,
            tld: String? = nil,
            format: CloudflareContracts35.Radar.Tlds.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.tldManager = tldManager
            self.tldType = tldType
            self.tld = tld
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTldQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts35.Radar.Tlds.Request.GetTldQuery.Format?

        public init(format: CloudflareContracts35.Radar.Tlds.Request.GetTldQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Tlds {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Tlds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Tlds.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Tlds.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTld: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Tlds.Reply.GetTld.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Tlds.Reply.GetTld.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetQuery.TldType {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetQuery {
    public enum TldType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case generic = "GENERIC"
        case countryCode = "COUNTRY_CODE"
        case specialUse = "SPECIAL_USE"
        case genericRestricted = "GENERIC_RESTRICTED"
        case infrastructure = "INFRASTRUCTURE"
        case sponsored = "SPONSORED"
    }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Tlds.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var tlds: [Cloudflare.Tlds]

        public init(tlds: [Cloudflare.Tlds]) {
            self.tlds = tlds
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetTldQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Request.GetTldQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Tlds.Reply.GetTld {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var tld: Cloudflare.Tlds

        public init(tld: Cloudflare.Tlds) {
            self.tld = tld
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations: HTTP.Interface {}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/traffic_anomalies/locations"
        HTTP.Query.form(CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations {
    public enum Request {}
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Status?
        public var format: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Status? = nil,
            format: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.status = status
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case verified = "VERIFIED"
        case unverified = "UNVERIFIED"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.TrafficAnomalies.Locations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("trafficAnomalies")
        public var trafficAnomalies: [Cloudflare.Annotations3]

        public init(trafficAnomalies: [Cloudflare.Annotations3]) {
            self.trafficAnomalies = trafficAnomalies
        }
    }
}
