public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directive: Directive.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive: HTTP.Interface {}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/robots_txt/top/user_agents/directive"
        HTTP.Query.form(CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive {
    public enum Request {}
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("userAgentCategory")
        @Absent(CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.UserAgentCategory.ai)
        public let userAgentCategory: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.UserAgentCategory
        public var limit: Int64?
        public var name: [String]?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        @Named("domainCategory")
        public var domainCategory: [String]?
        public var directive: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Directive?
        public var format: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            domainCategory: [String]? = nil,
            directive: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Directive? = nil,
            format: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.date = date
            self.domainCategory = domainCategory
            self.directive = directive
            self.format = format
            self.userAgentCategory = .ai
        }

        private init(
            userAgentCategory: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.UserAgentCategory,
            limit: Int64?,
            name: [String]?,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?,
            domainCategory: [String]?,
            directive: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Directive?,
            format: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Format?
        ) {
            self.userAgentCategory = userAgentCategory
            self.limit = limit
            self.name = name
            self.date = date
            self.domainCategory = domainCategory
            self.directive = directive
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.UserAgentCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Directive {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery {
    public enum UserAgentCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ai = "AI"
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery {
    public enum Directive: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allow = "ALLOW"
        case disallow = "DISALLOW"
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: Int64
        public var fully: Int64?
        public var partially: Int64?

        public init(name: String, value: Int64, fully: Int64? = nil, partially: Int64? = nil) {
            self.name = name
            self.value = value
            self.fully = fully
            self.partially = partially
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAgents: UserAgents.Interface, Sendable {
        public protocol Interface {
            var directive: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents.Directive { get }
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents: HTTP.Interface {}

extension CloudflareContracts35.Radar.RobotsTxt {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var domainCategories: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories { get }
            var userAgents: CloudflareContracts35.Radar.RobotsTxt.Top.UserAgents { get }
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top: HTTP.Interface {}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RobotsTxt: RobotsTxt.Interface, Sendable {
        public protocol Interface {
            var top: CloudflareContracts35.Radar.RobotsTxt.Top { get }
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt: HTTP.Interface {}

extension CloudflareContracts35.Radar.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Global: Global.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Search.Global.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Search.Global.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global: HTTP.Interface {}

extension CloudflareContracts35.Radar.Search.Global.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/search/global"
        HTTP.Query.form(CloudflareContracts35.Radar.Search.Global.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Search.Global.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Search.Global.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Search.Global {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Search.Global.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var limit: Int64?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var include: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Include]?
        public var exclude: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Exclude]?
        public var format: CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Format?

        public init(
            query: String,
            limit: Int64? = nil,
            limitPerGroup: Int64? = nil,
            include: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Include]? = nil,
            exclude: [CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Exclude]? = nil,
            format: CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Format? = nil
        ) {
            self.query = query
            self.limit = limit
            self.limitPerGroup = limitPerGroup
            self.include = include
            self.exclude = exclude
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Search.Global.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Exclude {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adm1s = "ADM1S"
        case asns = "ASNS"
        case bots = "BOTS"
        case botOperators = "BOT_OPERATORS"
        case certificateAuthorities = "CERTIFICATE_AUTHORITIES"
        case certificateLogs = "CERTIFICATE_LOGS"
        case cves = "CVES"
        case origins = "ORIGINS"
        case originRegions = "ORIGIN_REGIONS"
        case industries = "INDUSTRIES"
        case locations = "LOCATIONS"
        case notebooks = "NOTEBOOKS"
        case tlds = "TLDS"
        case verticals = "VERTICALS"
        case zeroWireBriefings = "ZERO_WIRE_BRIEFINGS"
    }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery {
    public enum Exclude: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adm1s = "ADM1S"
        case asns = "ASNS"
        case bots = "BOTS"
        case botOperators = "BOT_OPERATORS"
        case certificateAuthorities = "CERTIFICATE_AUTHORITIES"
        case certificateLogs = "CERTIFICATE_LOGS"
        case cves = "CVES"
        case origins = "ORIGINS"
        case originRegions = "ORIGIN_REGIONS"
        case industries = "INDUSTRIES"
        case locations = "LOCATIONS"
        case notebooks = "NOTEBOOKS"
        case tlds = "TLDS"
        case verticals = "VERTICALS"
        case zeroWireBriefings = "ZERO_WIRE_BRIEFINGS"
    }
}

extension CloudflareContracts35.Radar.Search.Global.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka.Category {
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

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessIsp
        case hostingCloudContent
        case organization
        case other(String)
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId {
    @Coded(keys: .snake)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var code: String?

        public init(name: String, type: String, code: String? = nil) {
            self.name = name
            self.type = type
            self.code = code
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["geoId", "name"]) {
                    return .geoId(try CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["asn"]) { return .aka(try CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aka(let value): try CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka.coder.json(value)
                case .geoId(let value): try CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity {
    @Coded(keys: .snake)
    public struct Aka: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var aka: String?
        public var category: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka.Category?
        public var country: String?
        public var name: String?

        public init(
            asn: Int64,
            aka: String? = nil,
            category: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka.Category? = nil,
            country: String? = nil,
            name: String? = nil
        ) {
            self.asn = asn
            self.aka = aka
            self.category = category
            self.country = country
            self.name = name
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity {
    @Coded(keys: .snake)
    public struct GeoId: Hashable, Sendable, JSON.Coded {
        @Named("geoId")
        public var geoId: String
        public var name: String
        public var parent: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId.Parent?

        public init(geoId: String, name: String, parent: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId.Parent? = nil) {
            self.geoId = geoId
            self.name = name
            self.parent = parent
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search {
    public enum Entity: Hashable, Sendable, JSON.Coded {
        indirect case aka(CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.Aka)
        indirect case geoId(CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity.GeoId)
        case other(JSON)
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var name: String
        public var type: String
        public var entity: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity?

        public init(code: String, name: String, type: String, entity: CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search.Entity? = nil) {
            self.code = code
            self.name = name
            self.type = type
            self.entity = entity
        }
    }
}

extension CloudflareContracts35.Radar.Search.Global.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var search: [CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search]

        public init(search: [CloudflareContracts35.Radar.Search.Global.Reply.Get.Result.Search]) {
            self.search = search
        }
    }
}
