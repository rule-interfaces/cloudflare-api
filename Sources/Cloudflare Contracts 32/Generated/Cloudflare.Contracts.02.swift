public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ases: Ases.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/ases"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var location: String?
        public var limit: Int64?
        @Named("sortBy")
        public var sortBy: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortOrder?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.Format?

        public init(
            location: String? = nil,
            limit: Int64? = nil,
            sortBy: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortBy? = nil,
            sortOrder: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortOrder? = nil,
            format: CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.Format? = nil
        ) {
            self.location = location
            self.limit = limit
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cone
        case pfxs
        case ipv4
        case ipv6
        case rpkiValid = "rpki_valid"
        case rpkiInvalid = "rpki_invalid"
        case rpkiUnknown = "rpki_unknown"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        @Named("coneSize")
        public var coneSize: Int64
        public var country: String
        @Named("ipv4Count")
        public var ipv4Count: Int64
        @Named("ipv6Count")
        public var ipv6Count: String
        public var name: String
        @Named("pfxsCount")
        public var pfxsCount: Int64
        @Named("rpkiInvalid")
        public var rpkiInvalid: Int64
        @Named("rpkiUnknown")
        public var rpkiUnknown: Int64
        @Named("rpkiValid")
        public var rpkiValid: Int64

        public init(asn: Int64, coneSize: Int64, country: String, ipv4Count: Int64, ipv6Count: String, name: String, pfxsCount: Int64, rpkiInvalid: Int64, rpkiUnknown: Int64, rpkiValid: Int64) {
            self.asn = asn
            self.coneSize = coneSize
            self.country = country
            self.ipv4Count = ipv4Count
            self.ipv6Count = ipv6Count
            self.name = name
            self.pfxsCount = pfxsCount
            self.rpkiInvalid = rpkiInvalid
            self.rpkiUnknown = rpkiUnknown
            self.rpkiValid = rpkiValid
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("dataTime")
        public var dataTime: String
        @Named("queryTime")
        public var queryTime: String
        @Named("totalPeers")
        public var totalPeers: Int64

        public init(dataTime: String, queryTime: String, totalPeers: Int64) {
            self.dataTime = dataTime
            self.queryTime = queryTime
            self.totalPeers = totalPeers
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asns: [CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result.Asns]
        public var meta: CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result.Meta

        public init(asns: [CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result.Asns], meta: CloudflareContracts32.Radar.Bgp.Routes.Ases.Reply.Get.Result.Meta) {
            self.asns = asns
            self.meta = meta
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moas: Moas.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/moas"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var origin: Int64?
        public var prefix: String?
        public var invalidOnly: Bool?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery.Format?

        public init(origin: Int64? = nil, prefix: String? = nil, invalidOnly: Bool? = nil, format: CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery.Format? = nil) {
            self.origin = origin
            self.prefix = prefix
            self.invalidOnly = invalidOnly
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result.Moas {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origins: Hashable, Sendable, JSON.Coded {
        public var origin: Int64
        public var peerCount: Int64
        public var rpkiValidation: String

        public init(origin: Int64, peerCount: Int64, rpkiValidation: String) {
            self.origin = origin
            self.peerCount = peerCount
            self.rpkiValidation = rpkiValidation
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Moas: Hashable, Sendable, JSON.Coded {
        public var origins: [CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result.Moas.Origins]
        public var prefix: String

        public init(origins: [CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result.Moas.Origins], prefix: String) {
            self.origins = origins
            self.prefix = prefix
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta7
        public var moas: [CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result.Moas]

        public init(meta: Cloudflare.Meta7, moas: [CloudflareContracts32.Radar.Bgp.Routes.Moas.Reply.Get.Result.Moas]) {
            self.meta = meta
            self.moas = moas
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Paths: Paths.Interface, Sendable {
        public protocol Interface {
            func get(asn: Int64, _ query: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/paths"
        \.asn
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ipVersion")
        public var ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.IpVersion?
        public var collector: String?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.Format?

        public init(
            ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.IpVersion? = nil,
            collector: String? = nil,
            format: CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.Format? = nil
        ) {
            self.ipVersion = ipVersion
            self.collector = collector
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct AsnInfo: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String?
        public var name: String?

        public init(asn: Int64, country: String? = nil, name: String? = nil) {
            self.asn = asn
            self.country = country
            self.name = name
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var collectors: [String]
        @Named("pathsCount")
        public var pathsCount: Int64
        @Named("peersCount")
        public var peersCount: Int64
        public var segment: [Int64]

        public init(collectors: [String], pathsCount: Int64, peersCount: Int64, segment: [Int64]) {
            self.collectors = collectors
            self.pathsCount = pathsCount
            self.peersCount = peersCount
            self.segment = segment
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var collectors: [String]
        public var meta: Cloudflare.Meta8
        public var paths: [CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result.Paths]
        @Named("asnInfo")
        public var asnInfo: [String: CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result.AsnInfo]?

        public init(
            collectors: [String],
            meta: Cloudflare.Meta8,
            paths: [CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result.Paths],
            asnInfo: [String: CloudflareContracts32.Radar.Bgp.Routes.Paths.Reply.Get.Result.AsnInfo]? = nil
        ) {
            self.collectors = collectors
            self.meta = meta
            self.paths = paths
            self.asnInfo = asnInfo
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pfx2as: Pfx2as.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/pfx2as"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var origin: Int64?
        @Named("rpkiStatus")
        public var rpkiStatus: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.RpkiStatus?
        @Named("longestPrefixMatch")
        public var longestPrefixMatch: Bool?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.Format?

        public init(
            prefix: String? = nil,
            origin: Int64? = nil,
            rpkiStatus: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.RpkiStatus? = nil,
            longestPrefixMatch: Bool? = nil,
            format: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.Format? = nil
        ) {
            self.prefix = prefix
            self.origin = origin
            self.rpkiStatus = rpkiStatus
            self.longestPrefixMatch = longestPrefixMatch
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.RpkiStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery {
    public enum RpkiStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case valid = "VALID"
        case invalid = "INVALID"
        case unknown = "UNKNOWN"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefixOrigins: Hashable, Sendable, JSON.Coded {
        public var origin: Int64
        public var peerCount: Int64
        public var prefix: String
        public var rpkiValidation: String

        public init(origin: Int64, peerCount: Int64, prefix: String, rpkiValidation: String) {
            self.origin = origin
            self.peerCount = peerCount
            self.prefix = prefix
            self.rpkiValidation = rpkiValidation
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta7
        public var prefixOrigins: [CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Result.PrefixOrigins]

        public init(meta: Cloudflare.Meta7, prefixOrigins: [CloudflareContracts32.Radar.Bgp.Routes.Pfx2as.Reply.Get.Result.PrefixOrigins]) {
            self.meta = meta
            self.prefixOrigins = prefixOrigins
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/realtime"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery.Format?

        public init(prefix: String? = nil, format: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery.Format? = nil) {
            self.prefix = prefix
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsnInfo: Hashable, Sendable, JSON.Coded {
        public var asName: String
        public var asn: Int64
        public var countryCode: String
        public var orgId: String
        public var orgName: String

        public init(asName: String, asn: Int64, countryCode: String, orgId: String, orgName: String) {
            self.asName = asName
            self.asn = asn
            self.countryCode = countryCode
            self.orgId = orgId
            self.orgName = orgName
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collectors: Hashable, Sendable, JSON.Coded {
        public var collector: String
        public var latestRealtimeTs: String
        public var latestRibTs: String
        public var latestUpdatesTs: String
        public var peersCount: Int64
        public var peersV4Count: Int64
        public var peersV6Count: Int64

        public init(collector: String, latestRealtimeTs: String, latestRibTs: String, latestUpdatesTs: String, peersCount: Int64, peersV4Count: Int64, peersV6Count: Int64) {
            self.collector = collector
            self.latestRealtimeTs = latestRealtimeTs
            self.latestRibTs = latestRibTs
            self.latestUpdatesTs = latestUpdatesTs
            self.peersCount = peersCount
            self.peersV4Count = peersV4Count
            self.peersV6Count = peersV6Count
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefixOrigins: Hashable, Sendable, JSON.Coded {
        public var origin: Int64
        public var prefix: String
        public var rpkiValidation: String
        public var totalPeers: Int64
        public var totalVisible: Int64
        public var visibility: Double

        public init(origin: Int64, prefix: String, rpkiValidation: String, totalPeers: Int64, totalVisible: Int64, visibility: Double) {
            self.origin = origin
            self.prefix = prefix
            self.rpkiValidation = rpkiValidation
            self.totalPeers = totalPeers
            self.totalVisible = totalVisible
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var asnInfo: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.AsnInfo]
        public var collectors: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.Collectors]
        public var dataTime: String
        public var prefixOrigins: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.PrefixOrigins]
        public var queryTime: String

        public init(
            asnInfo: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.AsnInfo],
            collectors: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.Collectors],
            dataTime: String,
            prefixOrigins: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta.PrefixOrigins],
            queryTime: String
        ) {
            self.asnInfo = asnInfo
            self.collectors = collectors
            self.dataTime = dataTime
            self.prefixOrigins = prefixOrigins
            self.queryTime = queryTime
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var asPath: [Int64]
        public var collector: String
        public var communities: [String]
        public var prefix: String
        public var timestamp: String

        public init(asPath: [Int64], collector: String, communities: [String], prefix: String, timestamp: String) {
            self.asPath = asPath
            self.collector = collector
            self.communities = communities
            self.prefix = prefix
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta
        public var routes: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Routes]

        public init(meta: CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Meta, routes: [CloudflareContracts32.Radar.Bgp.Routes.Realtime.Reply.Get.Result.Routes]) {
            self.meta = meta
            self.routes = routes
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/stats"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asn: Int64?
        public var location: String?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery.Format?

        public init(asn: Int64? = nil, location: String? = nil, format: CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery.Format? = nil) {
            self.asn = asn
            self.location = location
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var distinctOrigins: Int64
        public var distinctOriginsIpv4: Int64
        public var distinctOriginsIpv6: Int64
        public var distinctPrefixes: Int64
        public var distinctPrefixesIpv4: Int64
        public var distinctPrefixesIpv6: Int64
        public var routesInvalid: Int64
        public var routesInvalidIpv4: Int64
        public var routesInvalidIpv6: Int64
        public var routesTotal: Int64
        public var routesTotalIpv4: Int64
        public var routesTotalIpv6: Int64
        public var routesUnknown: Int64
        public var routesUnknownIpv4: Int64
        public var routesUnknownIpv6: Int64
        public var routesValid: Int64
        public var routesValidIpv4: Int64
        public var routesValidIpv6: Int64

        public init(
            distinctOrigins: Int64,
            distinctOriginsIpv4: Int64,
            distinctOriginsIpv6: Int64,
            distinctPrefixes: Int64,
            distinctPrefixesIpv4: Int64,
            distinctPrefixesIpv6: Int64,
            routesInvalid: Int64,
            routesInvalidIpv4: Int64,
            routesInvalidIpv6: Int64,
            routesTotal: Int64,
            routesTotalIpv4: Int64,
            routesTotalIpv6: Int64,
            routesUnknown: Int64,
            routesUnknownIpv4: Int64,
            routesUnknownIpv6: Int64,
            routesValid: Int64,
            routesValidIpv4: Int64,
            routesValidIpv6: Int64
        ) {
            self.distinctOrigins = distinctOrigins
            self.distinctOriginsIpv4 = distinctOriginsIpv4
            self.distinctOriginsIpv6 = distinctOriginsIpv6
            self.distinctPrefixes = distinctPrefixes
            self.distinctPrefixesIpv4 = distinctPrefixesIpv4
            self.distinctPrefixesIpv6 = distinctPrefixesIpv6
            self.routesInvalid = routesInvalid
            self.routesInvalidIpv4 = routesInvalidIpv4
            self.routesInvalidIpv6 = routesInvalidIpv6
            self.routesTotal = routesTotal
            self.routesTotalIpv4 = routesTotalIpv4
            self.routesTotalIpv6 = routesTotalIpv6
            self.routesUnknown = routesUnknown
            self.routesUnknownIpv4 = routesUnknownIpv4
            self.routesUnknownIpv6 = routesUnknownIpv6
            self.routesValid = routesValid
            self.routesValidIpv4 = routesValidIpv4
            self.routesValidIpv6 = routesValidIpv6
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta7
        public var stats: CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Result.Stats

        public init(meta: Cloudflare.Meta7, stats: CloudflareContracts32.Radar.Bgp.Routes.Stats.Reply.Get.Result.Stats) {
            self.meta = meta
            self.stats = stats
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                asn: Int64,
                _ query: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bgp/routes/upstreams"
        \.asn
        "timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ipVersion")
        public var ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.IpVersion?
        @Named("dateStart")
        public var dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateEnd")
        public var dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var format: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.Format?

        public init(
            ipVersion: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.IpVersion? = nil,
            dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            format: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.ipVersion = ipVersion
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limit = limit
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.IpVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery {
    public enum IpVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ipv4 = "IPv4"
        case ipv6 = "IPv6"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bgp.Routes.Upstreams.Timeseries.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta8
        @Named("serie_0")
        public var serie0: Cloudflare.Serie0

        public init(meta: Cloudflare.Meta8, serie0: Cloudflare.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
