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

extension CloudflareContracts31.Radar.Attacks.Layer7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var httpMethod: CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpMethod { get }
            var httpVersion: CloudflareContracts31.Radar.Attacks.Layer7.Summary.HttpVersion { get }
            var industry: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Industry { get }
            var ipVersion: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion { get }
            var managedRules: CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules { get }
            var mitigationProduct: CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct { get }
            var vertical: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical { get }
            func get(dimension: String, _ query: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/attacks/layer7/summary/http_method",
            "client/v4/radar/attacks/layer7/summary/http_version",
            "client/v4/radar/attacks/layer7/summary/industry",
            "client/v4/radar/attacks/layer7/summary/ip_version",
            "client/v4/radar/attacks/layer7/summary/managed_rules",
            "client/v4/radar/attacks/layer7/summary/mitigation_product",
            "client/v4/radar/attacks/layer7/summary/vertical"
        )
        "client/v4/radar/attacks/layer7/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112SummaryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112SummaryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request {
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
        @Named("asCategory")
        public var asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.MitigationProduct]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.AsCategory]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.MitigationProduct]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.asCategory = asCategory
            self.ipVersion = ipVersion
            self.httpVersion = httpVersion
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum HttpMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case delete = "DELETE"
        case put = "PUT"
        case head = "HEAD"
        case purge = "PURGE"
        case options = "OPTIONS"
        case propfind = "PROPFIND"
        case mkcol = "MKCOL"
        case patch = "PATCH"
        case acl = "ACL"
        case bcopy = "BCOPY"
        case bdelete = "BDELETE"
        case bmove = "BMOVE"
        case bpropfind = "BPROPFIND"
        case bproppatch = "BPROPPATCH"
        case checkin = "CHECKIN"
        case checkout = "CHECKOUT"
        case connect = "CONNECT"
        case copy = "COPY"
        case label = "LABEL"
        case lock = "LOCK"
        case merge = "MERGE"
        case mkactivity = "MKACTIVITY"
        case mkworkspace = "MKWORKSPACE"
        case move = "MOVE"
        case notify = "NOTIFY"
        case orderpatch = "ORDERPATCH"
        case poll = "POLL"
        case proppatch = "PROPPATCH"
        case report = "REPORT"
        case search = "SEARCH"
        case subscribe = "SUBSCRIBE"
        case trace = "TRACE"
        case uncheckout = "UNCHECKOUT"
        case unlock = "UNLOCK"
        case unsubscribe = "UNSUBSCRIBE"
        case update = "UPDATE"
        case versioncontrol = "VERSIONCONTROL"
        case baselinecontrol = "BASELINECONTROL"
        case xmsenumatts = "XMSENUMATTS"
        case rpcOutData = "RPC_OUT_DATA"
        case rpcInData = "RPC_IN_DATA"
        case json = "JSON"
        case cook = "COOK"
        case track = "TRACK"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum MitigationProduct: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ddos = "DDOS"
        case waf = "WAF"
        case botManagement = "BOT_MANAGEMENT"
        case accessRules = "ACCESS_RULES"
        case ipReputation = "IP_REPUTATION"
        case apiShield = "API_SHIELD"
        case dataLossPrevention = "DATA_LOSS_PREVENTION"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer7TimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer7TimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AggInterval?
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
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Normalization?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.MitigationProduct]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Normalization? = nil,
            asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AsCategory]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.MitigationProduct]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.normalization = normalization
            self.asCategory = asCategory
            self.ipVersion = ipVersion
            self.httpVersion = httpVersion
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentageChange = "PERCENTAGE_CHANGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum HttpMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case delete = "DELETE"
        case put = "PUT"
        case head = "HEAD"
        case purge = "PURGE"
        case options = "OPTIONS"
        case propfind = "PROPFIND"
        case mkcol = "MKCOL"
        case patch = "PATCH"
        case acl = "ACL"
        case bcopy = "BCOPY"
        case bdelete = "BDELETE"
        case bmove = "BMOVE"
        case bpropfind = "BPROPFIND"
        case bproppatch = "BPROPPATCH"
        case checkin = "CHECKIN"
        case checkout = "CHECKOUT"
        case connect = "CONNECT"
        case copy = "COPY"
        case label = "LABEL"
        case lock = "LOCK"
        case merge = "MERGE"
        case mkactivity = "MKACTIVITY"
        case mkworkspace = "MKWORKSPACE"
        case move = "MOVE"
        case notify = "NOTIFY"
        case orderpatch = "ORDERPATCH"
        case poll = "POLL"
        case proppatch = "PROPPATCH"
        case report = "REPORT"
        case search = "SEARCH"
        case subscribe = "SUBSCRIBE"
        case trace = "TRACE"
        case uncheckout = "UNCHECKOUT"
        case unlock = "UNLOCK"
        case unsubscribe = "UNSUBSCRIBE"
        case update = "UPDATE"
        case versioncontrol = "VERSIONCONTROL"
        case baselinecontrol = "BASELINECONTROL"
        case xmsenumatts = "XMSENUMATTS"
        case rpcOutData = "RPC_OUT_DATA"
        case rpcInData = "RPC_IN_DATA"
        case json = "JSON"
        case cook = "COOK"
        case track = "TRACK"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum MitigationProduct: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ddos = "DDOS"
        case waf = "WAF"
        case botManagement = "BOT_MANAGEMENT"
        case accessRules = "ACCESS_RULES"
        case ipReputation = "IP_REPUTATION"
        case apiShield = "API_SHIELD"
        case dataLossPrevention = "DATA_LOSS_PREVENTION"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpMethod: HttpMethod.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/http_method"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.AggInterval?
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.HttpVersion]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.HttpVersion]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Normalization? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.httpVersion = httpVersion
            self.mitigationProduct = mitigationProduct
            self.normalization = normalization
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum MitigationProduct: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ddos = "DDOS"
        case waf = "WAF"
        case botManagement = "BOT_MANAGEMENT"
        case accessRules = "ACCESS_RULES"
        case ipReputation = "IP_REPUTATION"
        case apiShield = "API_SHIELD"
        case dataLossPrevention = "DATA_LOSS_PREVENTION"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpVersion: HttpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/http_version"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval?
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum HttpMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case delete = "DELETE"
        case put = "PUT"
        case head = "HEAD"
        case purge = "PURGE"
        case options = "OPTIONS"
        case propfind = "PROPFIND"
        case mkcol = "MKCOL"
        case patch = "PATCH"
        case acl = "ACL"
        case bcopy = "BCOPY"
        case bdelete = "BDELETE"
        case bmove = "BMOVE"
        case bpropfind = "BPROPFIND"
        case bproppatch = "BPROPPATCH"
        case checkin = "CHECKIN"
        case checkout = "CHECKOUT"
        case connect = "CONNECT"
        case copy = "COPY"
        case label = "LABEL"
        case lock = "LOCK"
        case merge = "MERGE"
        case mkactivity = "MKACTIVITY"
        case mkworkspace = "MKWORKSPACE"
        case move = "MOVE"
        case notify = "NOTIFY"
        case orderpatch = "ORDERPATCH"
        case poll = "POLL"
        case proppatch = "PROPPATCH"
        case report = "REPORT"
        case search = "SEARCH"
        case subscribe = "SUBSCRIBE"
        case trace = "TRACE"
        case uncheckout = "UNCHECKOUT"
        case unlock = "UNLOCK"
        case unsubscribe = "UNSUBSCRIBE"
        case update = "UPDATE"
        case versioncontrol = "VERSIONCONTROL"
        case baselinecontrol = "BASELINECONTROL"
        case xmsenumatts = "XMSENUMATTS"
        case rpcOutData = "RPC_OUT_DATA"
        case rpcInData = "RPC_IN_DATA"
        case json = "JSON"
        case cook = "COOK"
        case track = "TRACK"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum MitigationProduct: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ddos = "DDOS"
        case waf = "WAF"
        case botManagement = "BOT_MANAGEMENT"
        case accessRules = "ACCESS_RULES"
        case ipReputation = "IP_REPUTATION"
        case apiShield = "API_SHIELD"
        case dataLossPrevention = "DATA_LOSS_PREVENTION"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
