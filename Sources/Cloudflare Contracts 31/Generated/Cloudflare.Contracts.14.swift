public import Cloudflare_Namespace
public import Cloudflare_Types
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
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Industry: Industry.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/industry"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Normalization? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/ip_version"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval?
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
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.httpVersion = httpVersion
            self.httpMethod = httpMethod
            self.mitigationProduct = mitigationProduct
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagedRules: ManagedRules.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/managed_rules"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.MitigationProduct]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.MitigationProduct]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Normalization? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Format? = nil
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MitigationProduct: MitigationProduct.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/timeseries_groups/mitigation_product"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.AggInterval?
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
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpMethod]?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Normalization?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpMethod]? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Normalization? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Format? = nil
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
            self.normalization = normalization
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
