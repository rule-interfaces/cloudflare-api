public import Cloudflare_Namespace
public import Cloudflare_Types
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts31.Radar.Ai.Bots.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAgent: UserAgent.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/bots/summary/user_agent"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request {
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
        public var format: CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var userAgent: CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent { get }
            func get(dimension: String, _ query: CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/ai/bots/summary/user_agent")
        "client/v4/radar/ai/bots/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request {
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
        @Named("crawlPurpose")
        public var crawlPurpose: [String]?
        @Named("userAgent")
        public var userAgent: [String]?
        public var vertical: [String]?
        public var industry: [String]?
        @Named("contentType")
        public var contentType: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ContentType]?
        @Named("responseStatus")
        public var responseStatus: [String]?
        @Named("responseStatusCategory")
        public var responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ResponseStatusCategory]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            crawlPurpose: [String]? = nil,
            userAgent: [String]? = nil,
            vertical: [String]? = nil,
            industry: [String]? = nil,
            contentType: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ContentType]? = nil,
            responseStatus: [String]? = nil,
            responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ResponseStatusCategory]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.crawlPurpose = crawlPurpose
            self.userAgent = userAgent
            self.vertical = vertical
            self.industry = industry
            self.contentType = contentType
            self.responseStatus = responseStatus
            self.responseStatusCategory = responseStatusCategory
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ContentType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ResponseStatusCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery {
    public enum ContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case html = "HTML"
        case images = "IMAGES"
        case json = "JSON"
        case javascript = "JAVASCRIPT"
        case css = "CSS"
        case plainText = "PLAIN_TEXT"
        case fonts = "FONTS"
        case xml = "XML"
        case yaml = "YAML"
        case video = "VIDEO"
        case audio = "AUDIO"
        case markdown = "MARKDOWN"
        case documents = "DOCUMENTS"
        case binary = "BINARY"
        case serialization = "SERIALIZATION"
        case other = "OTHER"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery {
    public enum ResponseStatusCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational = "INFORMATIONAL"
        case success = "SUCCESS"
        case redirection = "REDIRECTION"
        case clientError = "CLIENT_ERROR"
        case serverError = "SERVER_ERROR"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/bots/timeseries"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.AggInterval?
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
        @Named("crawlPurpose")
        public var crawlPurpose: [String]?
        @Named("userAgent")
        public var userAgent: [String]?
        public var industry: [String]?
        public var vertical: [String]?
        @Named("contentType")
        public var contentType: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ContentType]?
        @Named("responseStatus")
        public var responseStatus: [String]?
        @Named("responseStatusCategory")
        public var responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ResponseStatusCategory]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            crawlPurpose: [String]? = nil,
            userAgent: [String]? = nil,
            industry: [String]? = nil,
            vertical: [String]? = nil,
            contentType: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ContentType]? = nil,
            responseStatus: [String]? = nil,
            responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ResponseStatusCategory]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.crawlPurpose = crawlPurpose
            self.userAgent = userAgent
            self.industry = industry
            self.vertical = vertical
            self.contentType = contentType
            self.responseStatus = responseStatus
            self.responseStatusCategory = responseStatusCategory
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ContentType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ResponseStatusCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery {
    public enum ContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case html = "HTML"
        case images = "IMAGES"
        case json = "JSON"
        case javascript = "JAVASCRIPT"
        case css = "CSS"
        case plainText = "PLAIN_TEXT"
        case fonts = "FONTS"
        case xml = "XML"
        case yaml = "YAML"
        case video = "VIDEO"
        case audio = "AUDIO"
        case markdown = "MARKDOWN"
        case documents = "DOCUMENTS"
        case binary = "BINARY"
        case serialization = "SERIALIZATION"
        case other = "OTHER"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery {
    public enum ResponseStatusCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational = "INFORMATIONAL"
        case success = "SUCCESS"
        case redirection = "REDIRECTION"
        case clientError = "CLIENT_ERROR"
        case serverError = "SERVER_ERROR"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAgent: UserAgent.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/bots/timeseries_groups/user_agent"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.AggInterval?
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
        public var format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.Format? = nil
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
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var userAgent: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/ai/bots/timeseries_groups/user_agent")
        "client/v4/radar/ai/bots/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        @Named("crawlPurpose")
        public var crawlPurpose: [String]?
        @Named("userAgent")
        public var userAgent: [String]?
        public var industry: [String]?
        public var vertical: [String]?
        @Named("contentType")
        public var contentType: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ContentType]?
        @Named("responseStatus")
        public var responseStatus: [String]?
        @Named("responseStatusCategory")
        public var responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            crawlPurpose: [String]? = nil,
            userAgent: [String]? = nil,
            industry: [String]? = nil,
            vertical: [String]? = nil,
            contentType: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ContentType]? = nil,
            responseStatus: [String]? = nil,
            responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.crawlPurpose = crawlPurpose
            self.userAgent = userAgent
            self.industry = industry
            self.vertical = vertical
            self.contentType = contentType
            self.responseStatus = responseStatus
            self.responseStatusCategory = responseStatusCategory
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ContentType {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery {
    public enum ContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case html = "HTML"
        case images = "IMAGES"
        case json = "JSON"
        case javascript = "JAVASCRIPT"
        case css = "CSS"
        case plainText = "PLAIN_TEXT"
        case fonts = "FONTS"
        case xml = "XML"
        case yaml = "YAML"
        case video = "VIDEO"
        case audio = "AUDIO"
        case markdown = "MARKDOWN"
        case documents = "DOCUMENTS"
        case binary = "BINARY"
        case serialization = "SERIALIZATION"
        case other = "OTHER"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery {
    public enum ResponseStatusCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational = "INFORMATIONAL"
        case success = "SUCCESS"
        case redirection = "REDIRECTION"
        case clientError = "CLIENT_ERROR"
        case serverError = "SERVER_ERROR"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
        case percentageChange = "PERCENTAGE_CHANGE"
    }
}

extension CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bots: Bots.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts31.Radar.Ai.Bots.Summary { get }
            var timeseries: CloudflareContracts31.Radar.Ai.Bots.Timeseries { get }
            var timeseriesGroups: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Bots: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelValue: ModelValue.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/inference/summary/model"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request {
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
        public var format: CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ai/inference/summary/task"
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request {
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
        public var format: CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Ai.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var modelValue: CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue { get }
            var task: CloudflareContracts31.Radar.Ai.Inference.Summary.Task { get }
            func get(dimension: String, _ query: CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/ai/inference/summary/model", "client/v4/radar/ai/inference/summary/task")
        "client/v4/radar/ai/inference/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Request {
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
        public var format: CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
