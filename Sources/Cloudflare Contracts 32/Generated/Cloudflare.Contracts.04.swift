public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_7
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

extension CloudflareContracts32.Radar.Bgp.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prefixes: Prefixes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/top/prefixes"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request {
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
        @Named("updateType")
        public var updateType: [CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.UpdateType]?
        public var format: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            updateType: [CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.UpdateType]? = nil,
            format: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.updateType = updateType
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.UpdateType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery {
    public enum UpdateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case announcement = "ANNOUNCEMENT"
        case withdrawal = "WITHDRAWAL"
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        public var value: String

        public init(prefix: String, value: String) {
            self.prefix = prefix
            self.value = value
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta10
        @Named("top_0")
        public var top0: [CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta10, top0: [CloudflareContracts32.Radar.Bgp.Top.Prefixes.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts32.Radar.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts32.Radar.Bgp.Top.Ases { get }
            var prefixes: CloudflareContracts32.Radar.Bgp.Top.Prefixes { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Top: HTTP.Interface {}

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bgp: Bgp.Interface, Sendable {
        public protocol Interface {
            var hijacks: CloudflareContracts32.Radar.Bgp.Hijacks { get }
            var ips: CloudflareContracts32.Radar.Bgp.Ips { get }
            var leaks: CloudflareContracts32.Radar.Bgp.Leaks { get }
            var routes: CloudflareContracts32.Radar.Bgp.Routes { get }
            var rpki: CloudflareContracts32.Radar.Bgp.Rpki { get }
            var timeseries: CloudflareContracts32.Radar.Bgp.Timeseries { get }
            var top: CloudflareContracts32.Radar.Bgp.Top { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bgp: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots/crawlers/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        @Named("botOperator")
        public var botOperator: [String]?
        public var vertical: [String]?
        public var industry: [String]?
        @Named("clientType")
        public var clientType: [CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ClientType]?
        @Named("responseStatus")
        public var responseStatus: [String]?
        @Named("responseStatusCategory")
        public var responseStatusCategory: [CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ResponseStatusCategory]?
        public var format: CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.Format?

        public init(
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
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.botOperator = botOperator
            self.vertical = vertical
            self.industry = industry
            self.clientType = clientType
            self.responseStatus = responseStatus
            self.responseStatusCategory = responseStatusCategory
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ClientType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.ResponseStatusCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery {
    public enum ClientType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case human = "HUMAN"
        case nonAiBot = "NON_AI_BOT"
        case aiBot = "AI_BOT"
        case mixedPurpose = "MIXED_PURPOSE"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery {
    public enum ResponseStatusCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational = "INFORMATIONAL"
        case success = "SUCCESS"
        case redirection = "REDIRECTION"
        case clientError = "CLIENT_ERROR"
        case serverError = "SERVER_ERROR"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: [String: String]

        public init(meta: Cloudflare.Meta4, summary0: [String: String]) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots/crawlers/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Normalization?
        @Named("botOperator")
        public var botOperator: [String]?
        public var vertical: [String]?
        public var industry: [String]?
        @Named("clientType")
        public var clientType: [CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ClientType]?
        @Named("responseStatus")
        public var responseStatus: [String]?
        @Named("responseStatusCategory")
        public var responseStatusCategory: [CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory]?
        public var format: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Format?

        public init(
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
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.botOperator = botOperator
            self.vertical = vertical
            self.industry = industry
            self.clientType = clientType
            self.responseStatus = responseStatus
            self.responseStatusCategory = responseStatusCategory
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ClientType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
        case percentageChange = "PERCENTAGE_CHANGE"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery {
    public enum ClientType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case human = "HUMAN"
        case nonAiBot = "NON_AI_BOT"
        case aiBot = "AI_BOT"
        case mixedPurpose = "MIXED_PURPOSE"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery {
    public enum ResponseStatusCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational = "INFORMATIONAL"
        case success = "SUCCESS"
        case redirection = "REDIRECTION"
        case clientError = "CLIENT_ERROR"
        case serverError = "SERVER_ERROR"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        @Rest
        public var additional: [String: [String]]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], additional: [String: [String]] = [:]) {
            self.timestamps = timestamps
            self.additional = additional
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts32.Radar.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawlers: Crawlers.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts32.Radar.Bots.Crawlers.Summary { get }
            var timeseriesGroups: CloudflareContracts32.Radar.Bots.Crawlers.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Crawlers: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(dimension: String, _ query: CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Summary: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.Summary {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.Summary.Request {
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
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var bot: [String]?
        @Named("botOperator")
        public var botOperator: [String]?
        @Named("botCategory")
        public var botCategory: [CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotCategory]?
        @Named("botKind")
        public var botKind: [CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotKind]?
        @Named("botVerificationStatus")
        public var botVerificationStatus: [String]?
        public var format: CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.Format?

        public init(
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
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.limitPerGroup = limitPerGroup
            self.bot = bot
            self.botOperator = botOperator
            self.botCategory = botCategory
            self.botKind = botKind
            self.botVerificationStatus = botVerificationStatus
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.BotKind {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery {
    public enum BotCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case academicResearch = "ACADEMIC_RESEARCH"
        case advertisingAndMarketing = "ADVERTISING_AND_MARKETING"
        case aiAssistant = "AI_ASSISTANT"
        case aiCrawler = "AI_CRAWLER"
        case commerce = "COMMERCE"
        case feedFetcher = "FEED_FETCHER"
        case monitoringAndAnalytics = "MONITORING_AND_ANALYTICS"
        case other = "OTHER"
        case pagePreview = "PAGE_PREVIEW"
        case searchEngineCrawler = "SEARCH_ENGINE_CRAWLER"
        case searchEngineOptimization = "SEARCH_ENGINE_OPTIMIZATION"
        case security = "SECURITY"
        case accessibility = "ACCESSIBILITY"
        case aggregator = "AGGREGATOR"
        case aiSearch = "AI_SEARCH"
        case archiver = "ARCHIVER"
        case socialMediaMarketing = "SOCIAL_MEDIA_MARKETING"
        case webhooks = "WEBHOOKS"
    }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery {
    public enum BotKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent = "AGENT"
        case bot = "BOT"
    }
}

extension CloudflareContracts32.Radar.Bots.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.AggInterval?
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
        public var bot: [String]?
        @Named("botOperator")
        public var botOperator: [String]?
        @Named("botCategory")
        public var botCategory: [CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotCategory]?
        @Named("botKind")
        public var botKind: [CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotKind]?
        @Named("botVerificationStatus")
        public var botVerificationStatus: [String]?
        public var format: CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.Format?

        public init(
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
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.bot = bot
            self.botOperator = botOperator
            self.botCategory = botCategory
            self.botKind = botKind
            self.botVerificationStatus = botVerificationStatus
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.BotKind {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery {
    public enum BotCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case academicResearch = "ACADEMIC_RESEARCH"
        case advertisingAndMarketing = "ADVERTISING_AND_MARKETING"
        case aiAssistant = "AI_ASSISTANT"
        case aiCrawler = "AI_CRAWLER"
        case commerce = "COMMERCE"
        case feedFetcher = "FEED_FETCHER"
        case monitoringAndAnalytics = "MONITORING_AND_ANALYTICS"
        case other = "OTHER"
        case pagePreview = "PAGE_PREVIEW"
        case searchEngineCrawler = "SEARCH_ENGINE_CRAWLER"
        case searchEngineOptimization = "SEARCH_ENGINE_OPTIMIZATION"
        case security = "SECURITY"
        case accessibility = "ACCESSIBILITY"
        case aggregator = "AGGREGATOR"
        case aiSearch = "AI_SEARCH"
        case archiver = "ARCHIVER"
        case socialMediaMarketing = "SOCIAL_MEDIA_MARKETING"
        case webhooks = "WEBHOOKS"
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery {
    public enum BotKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent = "AGENT"
        case bot = "BOT"
    }
}

extension CloudflareContracts32.Radar.Bots.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var bot: [String]?
        @Named("botOperator")
        public var botOperator: [String]?
        @Named("botCategory")
        public var botCategory: [CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotCategory]?
        @Named("botKind")
        public var botKind: [CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotKind]?
        @Named("botVerificationStatus")
        public var botVerificationStatus: [String]?
        public var format: CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.Format?

        public init(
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
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.limitPerGroup = limitPerGroup
            self.bot = bot
            self.botOperator = botOperator
            self.botCategory = botCategory
            self.botKind = botKind
            self.botVerificationStatus = botVerificationStatus
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.BotKind {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery {
    public enum BotCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case academicResearch = "ACADEMIC_RESEARCH"
        case advertisingAndMarketing = "ADVERTISING_AND_MARKETING"
        case aiAssistant = "AI_ASSISTANT"
        case aiCrawler = "AI_CRAWLER"
        case commerce = "COMMERCE"
        case feedFetcher = "FEED_FETCHER"
        case monitoringAndAnalytics = "MONITORING_AND_ANALYTICS"
        case other = "OTHER"
        case pagePreview = "PAGE_PREVIEW"
        case searchEngineCrawler = "SEARCH_ENGINE_CRAWLER"
        case searchEngineOptimization = "SEARCH_ENGINE_OPTIMIZATION"
        case security = "SECURITY"
        case accessibility = "ACCESSIBILITY"
        case aggregator = "AGGREGATOR"
        case aiSearch = "AI_SEARCH"
        case archiver = "ARCHIVER"
        case socialMediaMarketing = "SOCIAL_MEDIA_MARKETING"
        case webhooks = "WEBHOOKS"
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery {
    public enum BotKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent = "AGENT"
        case bot = "BOT"
    }
}

extension CloudflareContracts32.Radar.Bots.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
