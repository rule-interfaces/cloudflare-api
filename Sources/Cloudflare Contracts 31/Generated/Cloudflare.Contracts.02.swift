public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelValue: ModelValue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/inference/timeseries_groups/model"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/inference/timeseries_groups/task"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var modelValue: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue { get }
            var task: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/ai/inference/timeseries_groups/model", "client/v4/radar/ai/inference/timeseries_groups/task")
        "client/v4/radar/ai/inference/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        public var normalization: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Format? = nil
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
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inference: Inference.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts31.Radar.Ai.Inference.Summary { get }
            var timeseriesGroups: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/markdown_for_agents/summary"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/markdown_for_agents/timeseries"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MarkdownForAgents: MarkdownForAgents.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary { get }
            var timeseries: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries { get }
        }
    }
}

extension CloudflareContracts31.Radar.Ai.MarkdownForAgents: HTTP.Interface {}

extension CloudflareContracts31.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var bots: CloudflareContracts31.Radar.Ai.Bots { get }
            var inference: CloudflareContracts31.Radar.Ai.Inference { get }
            var markdownForAgents: CloudflareContracts31.Radar.Ai.MarkdownForAgents { get }
        }
    }
}

extension CloudflareContracts31.Radar.Ai: HTTP.Interface {}

extension CloudflareContracts31.Radar.Annotations.Outages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations: HTTP.Interface {}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/annotations/outages/locations"
        HTTP.Query.form(CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var format: CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            format: CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var annotations: [Cloudflare.Annotations3]

        public init(annotations: [Cloudflare.Annotations3]) {
            self.annotations = annotations
        }
    }
}

extension CloudflareContracts31.Radar.Annotations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outages: Outages.Interface, Sendable {
        public protocol Interface {
            var locations: CloudflareContracts31.Radar.Annotations.Outages.Locations { get }
            func get(_ query: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Outages.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages: HTTP.Interface {}

extension CloudflareContracts31.Radar.Annotations.Outages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/annotations/outages"
        HTTP.Query.form(CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Annotations.Outages.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Annotations.Outages.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("dateRange")
        public var dateRange: String?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataSource")
        public var dataSource: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.DataSource?
        @Named("outageType")
        public var outageType: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageType?
        @Named("outageCause")
        public var outageCause: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageCause?
        public var tags: [CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Tags]?
        public var query: String?
        public var asn: Int64?
        public var location: String?
        @Named("geoId")
        public var geoId: String?
        public var origin: String?
        public var tld: String?
        public var ca: String?
        public var log: String?
        public var bot: String?
        public var format: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            dateRange: String? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataSource: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.DataSource? = nil,
            outageType: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageType? = nil,
            outageCause: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageCause? = nil,
            tags: [CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Tags]? = nil,
            query: String? = nil,
            asn: Int64? = nil,
            location: String? = nil,
            geoId: String? = nil,
            origin: String? = nil,
            tld: String? = nil,
            ca: String? = nil,
            log: String? = nil,
            bot: String? = nil,
            format: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.dataSource = dataSource
            self.outageType = outageType
            self.outageCause = outageCause
            self.tags = tags
            self.query = query
            self.asn = asn
            self.location = location
            self.geoId = geoId
            self.origin = origin
            self.tld = tld
            self.ca = ca
            self.log = log
            self.bot = bot
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Annotations.Outages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Annotations.Outages.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Annotations.Outages.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.DataSource {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageCause {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Tags {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery {
    public enum DataSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case aiBots = "AI_BOTS"
        case aiGateway = "AI_GATEWAY"
        case bgp = "BGP"
        case bots = "BOTS"
        case connectionAnomaly = "CONNECTION_ANOMALY"
        case ct = "CT"
        case dns = "DNS"
        case dnsMagnitude = "DNS_MAGNITUDE"
        case dnsAs112 = "DNS_AS112"
        case dos = "DOS"
        case emailRouting = "EMAIL_ROUTING"
        case emailSecurity = "EMAIL_SECURITY"
        case fw = "FW"
        case fwPg = "FW_PG"
        case http = "HTTP"
        case httpControl = "HTTP_CONTROL"
        case httpCrawlerReferer = "HTTP_CRAWLER_REFERER"
        case httpOrigins = "HTTP_ORIGINS"
        case iqi = "IQI"
        case leakedCredentials = "LEAKED_CREDENTIALS"
        case net = "NET"
        case robotsTxt = "ROBOTS_TXT"
        case speed = "SPEED"
        case workersAi = "WORKERS_AI"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery {
    public enum OutageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nationwide = "NATIONWIDE"
        case regional = "REGIONAL"
        case network = "NETWORK"
        case platform = "PLATFORM"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery {
    public enum OutageCause: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blocking = "BLOCKING"
        case cableCut = "CABLE_CUT"
        case cyberattack = "CYBERATTACK"
        case dns = "DNS"
        case fire = "FIRE"
        case governmentDirected = "GOVERNMENT_DIRECTED"
        case maintenance = "MAINTENANCE"
        case mechanical = "MECHANICAL"
        case militaryAction = "MILITARY_ACTION"
        case misconfiguration = "MISCONFIGURATION"
        case naturalDisaster = "NATURAL_DISASTER"
        case networkProblem = "NETWORK_PROBLEM"
        case powerOutage = "POWER_OUTAGE"
        case software = "SOFTWARE"
        case technicalProblem = "TECHNICAL_PROBLEM"
        case unknown = "UNKNOWN"
        case weather = "WEATHER"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery {
    public enum Tags: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adm1 = "ADM1"
        case adm2 = "ADM2"
        case apiTraffic = "API_TRAFFIC"
        case arc = "ARC"
        case `as` = "AS"
        case asn = "ASN"
        case attacks = "ATTACKS"
        case author = "AUTHOR"
        case bandwidth = "BANDWIDTH"
        case bitrate = "BITRATE"
        case bot = "BOT"
        case botCategory = "BOT_CATEGORY"
        case botClass = "BOT_CLASS"
        case botKind = "BOT_KIND"
        case botOperator = "BOT_OPERATOR"
        case browser = "BROWSER"
        case browserFamily = "BROWSER_FAMILY"
        case bytes = "BYTES"
        case ca = "CA"
        case cacheHit = "CACHE_HIT"
        case caOwner = "CA_OWNER"
        case checkResult = "CHECK_RESULT"
        case clientType = "CLIENT_TYPE"
        case compromised = "COMPROMISED"
        case contentType = "CONTENT_TYPE"
        case crawlPurpose = "CRAWL_PURPOSE"
        case crawlReferRatio = "CRAWL_REFER_RATIO"
        case deviceType = "DEVICE_TYPE"
        case dkim = "DKIM"
        case dmarc = "DMARC"
        case dns = "DNS"
        case dnssec = "DNSSEC"
        case dnssecAware = "DNSSEC_AWARE"
        case dnssecE2e = "DNSSEC_E2E"
        case domainCategory = "DOMAIN_CATEGORY"
        case duration = "DURATION"
        case edns = "EDNS"
        case encrypted = "ENCRYPTED"
        case entryType = "ENTRY_TYPE"
        case expirationStatus = "EXPIRATION_STATUS"
        case hasIps = "HAS_IPS"
        case hasMatchingAnswer = "HAS_MATCHING_ANSWER"
        case hasWildcards = "HAS_WILDCARDS"
        case httpMethod = "HTTP_METHOD"
        case httpProtocol = "HTTP_PROTOCOL"
        case httpVersion = "HTTP_VERSION"
        case industry = "INDUSTRY"
        case ipVersion = "IP_VERSION"
        case jitter = "JITTER"
        case keyAgreement = "KEY_AGREEMENT"
        case latency = "LATENCY"
        case location = "LOCATION"
        case locationLatency = "LOCATION_LATENCY"
        case log = "LOG"
        case logApi = "LOG_API"
        case logOperator = "LOG_OPERATOR"
        case malicious = "MALICIOUS"
        case managedRules = "MANAGED_RULES"
        case mitigationProduct = "MITIGATION_PRODUCT"
        case model = "MODEL"
        case nameserverLatency = "NAMESERVER_LATENCY"
        case origin = "ORIGIN"
        case originAs = "ORIGIN_AS"
        case originLocation = "ORIGIN_LOCATION"
        case originTargetLocationPair = "ORIGIN_TARGET_LOCATION_PAIR"
        case os = "OS"
        case percentile = "PERCENTILE"
        case postQuantum = "POST_QUANTUM"
        case prefix = "PREFIX"
        case product = "PRODUCT"
        case `protocol` = "PROTOCOL"
        case provider = "PROVIDER"
        case publicKeyAlgorithm = "PUBLIC_KEY_ALGORITHM"
        case queryType = "QUERY_TYPE"
        case referer = "REFERER"
        case region = "REGION"
        case responseCode = "RESPONSE_CODE"
        case responseStatus = "RESPONSE_STATUS"
        case responseStatusCategory = "RESPONSE_STATUS_CATEGORY"
        case responseTtl = "RESPONSE_TTL"
        case signatureAlgorithm = "SIGNATURE_ALGORITHM"
        case spam = "SPAM"
        case spf = "SPF"
        case spoof = "SPOOF"
        case successRate = "SUCCESS_RATE"
        case targetLocation = "TARGET_LOCATION"
        case task = "TASK"
        case threatCategory = "THREAT_CATEGORY"
        case tld = "TLD"
        case tldDnsMagnitude = "TLD_DNS_MAGNITUDE"
        case tlsVersion = "TLS_VERSION"
        case updateType = "UPDATE_TYPE"
        case userAgent = "USER_AGENT"
        case validationLevel = "VALIDATION_LEVEL"
        case vector = "VECTOR"
        case vertical = "VERTICAL"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Annotations.Outages.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var annotations: [Cloudflare.Annotations2]

        public init(annotations: [Cloudflare.Annotations2]) {
            self.annotations = annotations
        }
    }
}
