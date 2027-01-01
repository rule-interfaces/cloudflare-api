public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts34.Radar.Netflows.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/top/ases"
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.AsCategory]?
        public var format: CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.Format?

        public init(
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
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("clientASN")
        public var clientAsn: Double
        @Named("clientASName")
        public var clientAsName: String
        public var value: String

        public init(clientAsn: Double, clientAsName: String, value: String) {
            self.clientAsn = clientAsn
            self.clientAsName = clientAsName
            self.value = value
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts34.Radar.Netflows.Top.Ases.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TopLocationsReply
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/top/locations"
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112TopLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112TopLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.AsCategory]?
        public var format: CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.Format?

        public init(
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
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Netflows.Top.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Netflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts34.Radar.Netflows.Top.Ases { get }
            var locations: CloudflareContracts34.Radar.Netflows.Top.Locations { get }
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Top: HTTP.Interface {}

extension CloudflareContracts34.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Netflows: Netflows.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts34.Radar.Netflows.Summary { get }
            var timeseries: CloudflareContracts34.Radar.Netflows.Timeseries { get }
            var timeseriesGroups: CloudflareContracts34.Radar.Netflows.TimeseriesGroups { get }
            var top: CloudflareContracts34.Radar.Netflows.Top { get }
        }
    }
}

extension CloudflareContracts34.Radar.Netflows: HTTP.Interface {}

extension CloudflareContracts34.Radar.Origins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(dimension: String, _ query: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Summary: HTTP.Interface {}

extension CloudflareContracts34.Radar.Origins.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/origins/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Origins.Summary {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Origins.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Metric
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var origin: [CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Origin]?
        public var region: [String]?
        public var format: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Format?

        public init(
            metric: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Metric,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            origin: [CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Origin]? = nil,
            region: [String]? = nil,
            format: CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Format? = nil
        ) {
            self.metric = metric
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.origin = origin
            self.region = region
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Origin {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amazon = "AMAZON"
        case google = "GOOGLE"
        case microsoft = "MICROSOFT"
        case oracle = "ORACLE"
    }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectionFailures = "CONNECTION_FAILURES"
        case requests = "REQUESTS"
        case responseHeaderReceiveDuration = "RESPONSE_HEADER_RECEIVE_DURATION"
        case tcpHandshakeDuration = "TCP_HANDSHAKE_DURATION"
        case tcpRtt = "TCP_RTT"
        case tlsHandshakeDuration = "TLS_HANDSHAKE_DURATION"
    }
}

extension CloudflareContracts34.Radar.Origins.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Origins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries: HTTP.Interface {}

extension CloudflareContracts34.Radar.Origins.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/origins/timeseries"
        HTTP.Query.form(CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var origin: [CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Origin]
        public var metric: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Metric
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var region: [String]?
        public var format: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Format?

        public init(
            origin: [CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Origin],
            metric: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Metric,
            aggInterval: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            region: [String]? = nil,
            format: CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.origin = origin
            self.metric = metric
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.region = region
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Origin {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amazon = "AMAZON"
        case google = "GOOGLE"
        case microsoft = "MICROSOFT"
        case oracle = "ORACLE"
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectionFailures = "CONNECTION_FAILURES"
        case requests = "REQUESTS"
        case responseHeaderReceiveDuration = "RESPONSE_HEADER_RECEIVE_DURATION"
        case tcpHandshakeDuration = "TCP_HANDSHAKE_DURATION"
        case tcpRtt = "TCP_RTT"
        case tlsHandshakeDuration = "TLS_HANDSHAKE_DURATION"
    }
}

extension CloudflareContracts34.Radar.Origins.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Origins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetOriginsTimeseriesGroupReply
        }
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/origins/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetOriginsTimeseriesGroupReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetOriginsTimeseriesGroupReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Metric
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var origin: [CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Origin]?
        public var region: [String]?
        public var normalization: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Format?

        public init(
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
        ) {
            self.metric = metric
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.origin = origin
            self.region = region
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Origin {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery {
    public enum Origin: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amazon = "AMAZON"
        case google = "GOOGLE"
        case microsoft = "MICROSOFT"
        case oracle = "ORACLE"
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectionFailures = "CONNECTION_FAILURES"
        case requests = "REQUESTS"
        case responseHeaderReceiveDuration = "RESPONSE_HEADER_RECEIVE_DURATION"
        case tcpHandshakeDuration = "TCP_HANDSHAKE_DURATION"
        case tcpRtt = "TCP_RTT"
        case tlsHandshakeDuration = "TLS_HANDSHAKE_DURATION"
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts34.Radar.Origins.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origins: Origins.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts34.Radar.Origins.Summary { get }
            var timeseries: CloudflareContracts34.Radar.Origins.Timeseries { get }
            var timeseriesGroups: CloudflareContracts34.Radar.Origins.TimeseriesGroups { get }
            func get(_ query: CloudflareContracts34.Radar.Origins.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Origins.Reply.GetQuery
            func get(slug: String, _ query: CloudflareContracts34.Radar.Origins.Request.GetSlugQuery) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Origins.Reply.GetSlug
        }
    }
}

extension CloudflareContracts34.Radar.Origins: HTTP.Interface {}

extension CloudflareContracts34.Radar.Origins.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/origins"
        HTTP.Query.form(CloudflareContracts34.Radar.Origins.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Origins.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Origins.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Origins.GetSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/origins/timeseries")
        "client/v4/radar/origins"
        \.slug
        HTTP.Query.form(CloudflareContracts34.Radar.Origins.Request.GetSlugQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Origins.Reply.GetSlug.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Origins.Reply.GetSlug.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Origins {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Origins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var format: CloudflareContracts34.Radar.Origins.Request.GetQuery.Format?

        public init(limit: Int64? = nil, offset: Int64? = nil, format: CloudflareContracts34.Radar.Origins.Request.GetQuery.Format? = nil) {
            self.limit = limit
            self.offset = offset
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSlugQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts34.Radar.Origins.Request.GetSlugQuery.Format?

        public init(format: CloudflareContracts34.Radar.Origins.Request.GetSlugQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Origins {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Origins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Origins.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Origins.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSlug: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Origins.Reply.GetSlug.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Origins.Reply.GetSlug.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Origins.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var origins: [Cloudflare.Origins]

        public init(origins: [Cloudflare.Origins]) {
            self.origins = origins
        }
    }
}

extension CloudflareContracts34.Radar.Origins.Request.GetSlugQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Origins.Request.GetSlugQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Origins.Reply.GetSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var origin: Cloudflare.Origins

        public init(origin: Cloudflare.Origins) {
            self.origin = origin
        }
    }
}
