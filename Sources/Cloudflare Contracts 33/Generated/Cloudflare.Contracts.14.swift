public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4291
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension CloudflareContracts33.Radar.Email.Security.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tlds: Tlds.Interface, Sendable {
        public protocol Interface {
            var malicious: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Malicious { get }
            var spam: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spam { get }
            var spoof: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Spoof { get }
            func get(_ query: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/email/security/top/tlds"
        HTTP.Query.form(CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request {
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
        public var arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Arc]?
        public var dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dkim]?
        public var dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dmarc]?
        public var spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Spf]?
        @Named("tlsVersion")
        public var tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TlsVersion]?
        @Named("tldCategory")
        public var tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TldCategory?
        public var format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            arc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Arc]? = nil,
            dkim: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dkim]? = nil,
            dmarc: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dmarc]? = nil,
            spf: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Spf]? = nil,
            tlsVersion: [CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TlsVersion]? = nil,
            tldCategory: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TldCategory? = nil,
            format: CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.arc = arc
            self.dkim = dkim
            self.dmarc = dmarc
            self.spf = spf
            self.tlsVersion = tlsVersion
            self.tldCategory = tldCategory
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Arc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dkim {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Dmarc {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Spf {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TlsVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.TldCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum Arc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum Dkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum Dmarc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum Spf: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass = "PASS"
        case none = "NONE"
        case fail = "FAIL"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum TlsVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tlsv10 = "TLSv1_0"
        case tlsv11 = "TLSv1_1"
        case tlsv12 = "TLSv1_2"
        case tlsv13 = "TLSv1_3"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum TldCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic = "CLASSIC"
        case country = "COUNTRY"
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top.Tlds.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Email.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var tlds: CloudflareContracts33.Radar.Email.Security.Top.Tlds { get }
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security.Top: HTTP.Interface {}

extension CloudflareContracts33.Radar.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts33.Radar.Email.Security.Summary { get }
            var timeseriesGroups: CloudflareContracts33.Radar.Email.Security.TimeseriesGroups { get }
            var top: CloudflareContracts33.Radar.Email.Security.Top { get }
        }
    }
}

extension CloudflareContracts33.Radar.Email.Security: HTTP.Interface {}

extension CloudflareContracts33.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var routing: CloudflareContracts33.Radar.Email.Routing { get }
            var security: CloudflareContracts33.Radar.Email.Security { get }
        }
    }
}

extension CloudflareContracts33.Radar.Email: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotnetThreatFeed: BotnetThreatFeed.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/asns/botnet_threat_feed"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var metric: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Metric?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("compareDateRange")
        public var compareDateRange: String?
        public var location: String?
        public var asn: [String]?
        @Named("sortOrder")
        public var sortOrder: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.SortOrder?
        public var format: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            metric: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Metric? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            compareDateRange: String? = nil,
            location: String? = nil,
            asn: [String]? = nil,
            sortOrder: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.SortOrder? = nil,
            format: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.metric = metric
            self.date = date
            self.compareDateRange = compareDateRange
            self.location = location
            self.asn = asn
            self.sortOrder = sortOrder
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offenseCount = "OFFENSE_COUNT"
        case numberOfOffendingIps = "NUMBER_OF_OFFENDING_IPS"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ases: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String
        public var name: String
        public var rank: Int64
        @Named("rankChange")
        public var rankChange: Int64?

        public init(asn: Int64, country: String, name: String, rank: Int64, rankChange: Int64? = nil) {
            self.asn = asn
            self.country = country
            self.name = name
            self.rank = rank
            self.rankChange = rankChange
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var total: Int64
        @Named("compareDate")
        public var compareDate: String?

        public init(date: String, total: Int64, compareDate: String? = nil) {
            self.date = date
            self.total = total
            self.compareDate = compareDate
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ases: [CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result.Ases]
        public var meta: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result.Meta

        public init(ases: [CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result.Ases], meta: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed.Reply.Get.Result.Meta) {
            self.ases = ases
            self.meta = meta
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ip: Ip.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/asns/ip"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ip: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Ip
        public var format: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Format?

        public init(ip: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Ip, format: CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Format? = nil) {
            self.ip = ip
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Ip {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields, node) { return .ipv4(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields, node) { return .ipv6(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields.serialize(value, into: &node)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery {
    public indirect enum Ip: Hashable, Sendable, Form.Coded {
        case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(String)
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_ISP": .accessIsp
            case "HOSTING_CLOUD_CONTENT": .hostingCloudContent
            case "ORGANIZATION": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessIsp: "ACCESS_ISP"
        case .hostingCloudContent: "HOSTING_CLOUD_CONTENT"
        case .organization: "ORGANIZATION"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessIsp
        case hostingCloudContent
        case organization
        case other(String)
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asn: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String
        @Named("countryName")
        public var countryName: String
        @Named("estimatedUsers")
        public var estimatedUsers: Cloudflare.EstimatedUsers
        public var name: String
        @Named("orgName")
        public var orgName: String
        public var related: [Cloudflare.Related]
        public var source: String
        public var website: String
        public var aka: String?
        public var category: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn.Category?

        public init(
            asn: Int64,
            country: String,
            countryName: String,
            estimatedUsers: Cloudflare.EstimatedUsers,
            name: String,
            orgName: String,
            related: [Cloudflare.Related],
            source: String,
            website: String,
            aka: String? = nil,
            category: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn.Category? = nil
        ) {
            self.asn = asn
            self.country = country
            self.countryName = countryName
            self.estimatedUsers = estimatedUsers
            self.name = name
            self.orgName = orgName
            self.related = related
            self.source = source
            self.website = website
            self.aka = aka
            self.category = category
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asn: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn

        public init(asn: CloudflareContracts33.Radar.Entities.Asns.Ip.Reply.Get.Result.Asn) {
            self.asn = asn
        }
    }
}
