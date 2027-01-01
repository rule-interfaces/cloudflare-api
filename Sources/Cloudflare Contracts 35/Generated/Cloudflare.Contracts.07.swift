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

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var global: CloudflareContracts35.Radar.Search.Global { get }
        }
    }
}

extension CloudflareContracts35.Radar.Search: HTTP.Interface {}

extension CloudflareContracts35.Radar.TcpResetsTimeouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary: HTTP.Interface {}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tcp_resets_timeouts/summary"
        HTTP.Query.form(CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary {
    public enum Request {}
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var format: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery.Format? = nil
        ) {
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

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        public var laterInFlow: String
        public var noMatch: String
        public var postAck: String
        public var postPsh: String
        public var postSyn: String

        public init(laterInFlow: String, noMatch: String, postAck: String, postPsh: String, postSyn: String) {
            self.laterInFlow = laterInFlow
            self.noMatch = noMatch
            self.postAck = postAck
            self.postPsh = postPsh
            self.postSyn = postSyn
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tcp_resets_timeouts/timeseries_groups"
        HTTP.Query.form(CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        public var format: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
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

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var laterInFlow: [String]
        public var noMatch: [String]
        public var postAck: [String]
        public var postPsh: [String]
        public var postSyn: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(laterInFlow: [String], noMatch: [String], postAck: [String], postPsh: [String], postSyn: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.laterInFlow = laterInFlow
            self.noMatch = noMatch
            self.postAck = postAck
            self.postPsh = postPsh
            self.postSyn = postSyn
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TcpResetsTimeouts: TcpResetsTimeouts.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts35.Radar.TcpResetsTimeouts.Summary { get }
            var timeseriesGroups: CloudflareContracts35.Radar.TcpResetsTimeouts.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts35.Radar.TcpResetsTimeouts: HTTP.Interface {}

extension CloudflareContracts35.Radar.Tlds.Performance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.Summary: HTTP.Interface {}

extension CloudflareContracts35.Radar.Tlds.Performance.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/tlds/performance/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Tlds.Performance.Summary {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Tlds.Performance.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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
        public var format: CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery.Format?

        public init(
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
        ) {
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

extension CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Tlds.Performance.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
