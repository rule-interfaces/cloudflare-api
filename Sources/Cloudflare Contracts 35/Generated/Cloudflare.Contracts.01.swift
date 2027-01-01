public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts35.Radar.PostQuantum.Origin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary: HTTP.Interface {}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/post_quantum/origin/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary {
    public enum Request {}
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/post_quantum/origin/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.PostQuantum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts35.Radar.PostQuantum.Origin.Summary { get }
            var timeseriesGroups: CloudflareContracts35.Radar.PostQuantum.Origin.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Origin: HTTP.Interface {}

extension CloudflareContracts35.Radar.PostQuantum.Tls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Support: Support.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.PostQuantum.Tls.Support.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support: HTTP.Interface {}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/post_quantum/tls/support"
        HTTP.Query.form(CloudflareContracts35.Radar.PostQuantum.Tls.Support.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support {
    public enum Request {}
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var host: String

        public init(host: String) {
            self.host = host
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bugs: Hashable, Sendable, JSON.Coded {
        @Named("hrrFailure")
        public var hrrFailure: Bool
        @Named("splitClientHello")
        public var splitClientHello: Bool
        @Named("unknownKeyshare")
        public var unknownKeyshare: Bool

        public init(hrrFailure: Bool, splitClientHello: Bool, unknownKeyshare: Bool) {
            self.hrrFailure = hrrFailure
            self.splitClientHello = splitClientHello
            self.unknownKeyshare = unknownKeyshare
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var bugs: CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Result.Bugs
        public var host: String
        public var kex: Double
        @Named("kexName")
        public var kexName: String
        public var pq: Bool

        public init(bugs: CloudflareContracts35.Radar.PostQuantum.Tls.Support.Reply.Get.Result.Bugs, host: String, kex: Double, kexName: String, pq: Bool) {
            self.bugs = bugs
            self.host = host
            self.kex = kex
            self.kexName = kexName
            self.pq = pq
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tls: Tls.Interface, Sendable {
        public protocol Interface {
            var support: CloudflareContracts35.Radar.PostQuantum.Tls.Support { get }
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum.Tls: HTTP.Interface {}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PostQuantum: PostQuantum.Interface, Sendable {
        public protocol Interface {
            var origin: CloudflareContracts35.Radar.PostQuantum.Origin { get }
            var tls: CloudflareContracts35.Radar.PostQuantum.Tls { get }
        }
    }
}

extension CloudflareContracts35.Radar.PostQuantum: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Iqi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary: HTTP.Interface {}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/quality/iqi/summary"
        HTTP.Query.form(CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Metric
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
        public var format: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Format?

        public init(
            metric: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Metric,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Format? = nil
        ) {
            self.metric = metric
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bandwidth = "BANDWIDTH"
        case dns = "DNS"
        case latency = "LATENCY"
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        public var p25: String
        public var p50: String
        public var p75: String

        public init(p25: String, p50: String, p75: String) {
            self.p25 = p25
            self.p50 = p50
            self.p75 = p75
        }
    }
}

extension CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts35.Radar.Quality.Iqi.Summary.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}
