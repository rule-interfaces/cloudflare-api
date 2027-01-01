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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpVersion: IpVersion.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/summary/ip_version"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request {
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
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.MitigationProduct]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.MitigationProduct]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.Format? = nil
        ) {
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
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("IPv4")
        public var ipv4: String
        @Named("IPv6")
        public var ipv6: String

        public init(ipv4: String, ipv6: String) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts31.Radar.Attacks.Layer7.Summary.IpVersion.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagedRules: ManagedRules.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/summary/managed_rules"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request {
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.MitigationProduct]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.MitigationProduct]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.Format? = nil
        ) {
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
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MitigationProduct: MitigationProduct.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/summary/mitigation_product"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request {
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpMethod]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpMethod]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.Format? = nil
        ) {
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
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vertical: Vertical.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/summary/vertical"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request {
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.MitigationProduct]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.MitigationProduct]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.Format? = nil
        ) {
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
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
