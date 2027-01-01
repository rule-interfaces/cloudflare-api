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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vertical: Vertical.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/vertical"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Normalization? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Format? = nil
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
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.normalization = normalization
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var httpMethod: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod { get }
            var httpVersion: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion { get }
            var industry: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry { get }
            var ipVersion: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion { get }
            var managedRules: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules { get }
            var mitigationProduct: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct { get }
            var vertical: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/radar/attacks/layer7/timeseries_groups/http_method",
            "client/v4/radar/attacks/layer7/timeseries_groups/http_version",
            "client/v4/radar/attacks/layer7/timeseries_groups/industry",
            "client/v4/radar/attacks/layer7/timeseries_groups/ip_version",
            "client/v4/radar/attacks/layer7/timeseries_groups/managed_rules",
            "client/v4/radar/attacks/layer7/timeseries_groups/mitigation_product",
            "client/v4/radar/attacks/layer7/timeseries_groups/vertical"
        )
        "client/v4/radar/attacks/layer7/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AggInterval?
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
        public var asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AsCategory]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Format?

        public init(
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
        ) {
            self.aggInterval = aggInterval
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
            self.normalization = normalization
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/ases/origin"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request {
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
        public var location: [String]?
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.MitigationProduct]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.AsCategory]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.Format?

        public init(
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
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.location = location
            self.continent = continent
            self.ipVersion = ipVersion
            self.httpVersion = httpVersion
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.asCategory = asCategory
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("originAsn")
        public var originAsn: String
        @Named("originAsnName")
        public var originAsnName: String
        public var rank: Int64
        public var value: String

        public init(originAsn: String, originAsnName: String, rank: Int64, value: String) {
            self.originAsn = originAsn
            self.originAsnName = originAsnName
            self.rank = rank
            self.value = value
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            var origin: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases.Origin { get }
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases: HTTP.Interface {}
