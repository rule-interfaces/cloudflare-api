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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attacks: Attacks.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/attacks"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request {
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
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.MitigationProduct]?
        @Named("limitDirection")
        public var limitDirection: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.LimitDirection?
        @Named("limitPerLocation")
        public var limitPerLocation: Int64?
        public var normalization: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Normalization?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.MitigationProduct]? = nil,
            limitDirection: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.LimitDirection? = nil,
            limitPerLocation: Int64? = nil,
            normalization: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.mitigationProduct = mitigationProduct
            self.limitDirection = limitDirection
            self.limitPerLocation = limitPerLocation
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks {
    public enum Reply {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.LimitDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery {
    public enum LimitDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case origin = "ORIGIN"
        case target = "TARGET"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case minMax = "MIN_MAX"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("originCountryAlpha2")
        public var originCountryAlpha2: String
        @Named("originCountryName")
        public var originCountryName: String
        @Named("targetCountryAlpha2")
        public var targetCountryAlpha2: String
        @Named("targetCountryName")
        public var targetCountryName: String
        public var value: String

        public init(originCountryAlpha2: String, originCountryName: String, targetCountryAlpha2: String, targetCountryName: String, value: String) {
            self.originCountryAlpha2 = originCountryAlpha2
            self.originCountryName = originCountryName
            self.targetCountryAlpha2 = targetCountryAlpha2
            self.targetCountryName = targetCountryName
            self.value = value
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Industry: Industry.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/industry"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request {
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.MitigationProduct]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.MitigationProduct]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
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
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/locations/origin"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request {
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
        public var continent: [String]?
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.MitigationProduct]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.AsCategory]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.MitigationProduct]? = nil,
            asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.AsCategory]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Target: Target.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/locations/target"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request {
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
        public var continent: [String]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.MitigationProduct]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            continent: [String]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.MitigationProduct]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.continent = continent
            self.mitigationProduct = mitigationProduct
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var origin: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Origin { get }
            var target: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations.Target { get }
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vertical: Vertical.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TopIndustriesReply
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/attacks/layer7/top/vertical"
        HTTP.Query.form(CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical {
    public enum Request {}
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request {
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
        @Named("ipVersion")
        public var ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.IpVersion]?
        @Named("httpVersion")
        public var httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpVersion]?
        @Named("httpMethod")
        public var httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpMethod]?
        @Named("mitigationProduct")
        public var mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.MitigationProduct]?
        public var format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.IpVersion]? = nil,
            httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpVersion]? = nil,
            httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpMethod]? = nil,
            mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.MitigationProduct]? = nil,
            format: CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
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
            self.format = format
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.HttpMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.MitigationProduct {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery {
    public enum HttpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case httpv1 = "HTTPv1"
        case httpv2 = "HTTPv2"
        case httpv3 = "HTTPv3"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery {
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

extension CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var ases: CloudflareContracts31.Radar.Attacks.Layer7.Top.Ases { get }
            var attacks: CloudflareContracts31.Radar.Attacks.Layer7.Top.Attacks { get }
            var industry: CloudflareContracts31.Radar.Attacks.Layer7.Top.Industry { get }
            var locations: CloudflareContracts31.Radar.Attacks.Layer7.Top.Locations { get }
            var vertical: CloudflareContracts31.Radar.Attacks.Layer7.Top.Vertical { get }
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7.Top: HTTP.Interface {}

extension CloudflareContracts31.Radar.Attacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Layer7: Layer7.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts31.Radar.Attacks.Layer7.Summary { get }
            var timeseries: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries { get }
            var timeseriesGroups: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups { get }
            var top: CloudflareContracts31.Radar.Attacks.Layer7.Top { get }
        }
    }
}

extension CloudflareContracts31.Radar.Attacks.Layer7: HTTP.Interface {}

extension CloudflareContracts31.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attacks: Attacks.Interface, Sendable {
        public protocol Interface {
            var layer3: CloudflareContracts31.Radar.Attacks.Layer3 { get }
            var layer7: CloudflareContracts31.Radar.Attacks.Layer7 { get }
        }
    }
}

extension CloudflareContracts31.Radar.Attacks: HTTP.Interface {}
