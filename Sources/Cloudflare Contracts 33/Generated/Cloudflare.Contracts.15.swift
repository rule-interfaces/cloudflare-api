public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts33.Radar.Entities.Asns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AsSet: AsSet.Interface, Sendable {
        public protocol Interface {
            func get(
                asn: Int64,
                _ query: CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/asns"
        \.asn
        "as_set"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery.Format?

        public init(format: CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsSets: Hashable, Sendable, JSON.Coded {
        public var asMembersCount: Int64
        public var asSetMembersCount: Int64
        public var asSetUpstreamsCount: Int64
        public var asnConeSize: Int64
        public var irrSources: [String]
        public var name: String
        public var hierarchicalAsn: Int64?
        public var inferredAsn: Int64?
        public var peeringdbAsn: Int64?

        public init(
            asMembersCount: Int64,
            asSetMembersCount: Int64,
            asSetUpstreamsCount: Int64,
            asnConeSize: Int64,
            irrSources: [String],
            name: String,
            hierarchicalAsn: Int64? = nil,
            inferredAsn: Int64? = nil,
            peeringdbAsn: Int64? = nil
        ) {
            self.asMembersCount = asMembersCount
            self.asSetMembersCount = asSetMembersCount
            self.asSetUpstreamsCount = asSetUpstreamsCount
            self.asnConeSize = asnConeSize
            self.irrSources = irrSources
            self.name = name
            self.hierarchicalAsn = hierarchicalAsn
            self.inferredAsn = inferredAsn
            self.peeringdbAsn = peeringdbAsn
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asSets: [CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Result.AsSets]
        public var paths: [[String]]

        public init(asSets: [CloudflareContracts33.Radar.Entities.Asns.AsSet.Reply.Get.Result.AsSets], paths: [[String]]) {
            self.asSets = asSets
            self.paths = paths
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rel: Rel.Interface, Sendable {
        public protocol Interface {
            func get(asn: Int64, _ query: CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/asns"
        \.asn
        "rel"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asn2: Int64?
        public var format: CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery.Format?

        public init(asn2: Int64? = nil, format: CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery.Format? = nil) {
            self.asn2 = asn2
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rels: Hashable, Sendable, JSON.Coded {
        public var asn1: Int64
        public var asn1Country: String
        public var asn1Name: String
        public var asn2: Int64
        public var asn2Country: String
        public var asn2Name: String
        public var rel: String

        public init(asn1: Int64, asn1Country: String, asn1Name: String, asn2: Int64, asn2Country: String, asn2Name: String, rel: String) {
            self.asn1 = asn1
            self.asn1Country = asn1Country
            self.asn1Name = asn1Name
            self.asn2 = asn2
            self.asn2Country = asn2Country
            self.asn2Name = asn2Name
            self.rel = rel
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta7
        public var rels: [CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Result.Rels]

        public init(meta: Cloudflare.Meta7, rels: [CloudflareContracts33.Radar.Entities.Asns.Rel.Reply.Get.Result.Rels]) {
            self.meta = meta
            self.rels = rels
        }
    }
}

extension CloudflareContracts33.Radar.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asns: Asns.Interface, Sendable {
        public protocol Interface {
            var botnetThreatFeed: CloudflareContracts33.Radar.Entities.Asns.BotnetThreatFeed { get }
            var ip: CloudflareContracts33.Radar.Entities.Asns.Ip { get }
            var asSet: CloudflareContracts33.Radar.Entities.Asns.AsSet { get }
            var rel: CloudflareContracts33.Radar.Entities.Asns.Rel { get }
            func get(_ query: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery
            func get(asn: Int64, _ query: CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery) async throws(Cloudflare.Failure) -> CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns: HTTP.Interface {}

extension CloudflareContracts33.Radar.Entities.Asns.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/entities/asns"
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.GetAsn: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/entities/asns/botnet_threat_feed", "client/v4/radar/entities/asns/ip")
        "client/v4/radar/entities/asns"
        \.asn
        HTTP.Query.form(CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts33.Radar.Entities.Asns {
    public enum Request {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var asn: String?
        public var location: String?
        @Named("orderBy")
        public var orderBy: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.OrderBy?
        public var format: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            asn: String? = nil,
            location: String? = nil,
            orderBy: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.OrderBy? = nil,
            format: CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.asn = asn
            self.location = location
            self.orderBy = orderBy
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAsnQuery: Hashable, Sendable, Form.Coded {
        @Named("includeConfidenceLevel")
        public var includeConfidenceLevel: Bool?
        public var format: CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery.Format?

        public init(includeConfidenceLevel: Bool? = nil, format: CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery.Format? = nil) {
            self.includeConfidenceLevel = includeConfidenceLevel
            self.format = format
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns {
    public enum Reply {}
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAsn: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result
        public var success: Bool

        public init(result: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asn = "ASN"
        case population = "POPULATION"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns.Category {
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

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessIsp
        case hostingCloudContent
        case organization
        case other(String)
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimatedUsers: Hashable, Sendable, JSON.Coded {
        @Named("estimatedUsers")
        public var estimatedUsers: Int64?

        public init(estimatedUsers: Int64? = nil) {
            self.estimatedUsers = estimatedUsers
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String
        @Named("countryName")
        public var countryName: String
        @Named("estimatedUsers")
        public var estimatedUsers: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns.EstimatedUsers
        public var name: String
        public var aka: String?
        public var category: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns.Category?
        @Named("orgName")
        public var orgName: String?
        public var website: String?

        public init(
            asn: Int64,
            country: String,
            countryName: String,
            estimatedUsers: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns.EstimatedUsers,
            name: String,
            aka: String? = nil,
            category: CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns.Category? = nil,
            orgName: String? = nil,
            website: String? = nil
        ) {
            self.asn = asn
            self.country = country
            self.countryName = countryName
            self.estimatedUsers = estimatedUsers
            self.name = name
            self.aka = aka
            self.category = category
            self.orgName = orgName
            self.website = website
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asns: [CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns]

        public init(asns: [CloudflareContracts33.Radar.Entities.Asns.Reply.GetQuery.Result.Asns]) {
            self.asns = asns
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts33.Radar.Entities.Asns.Request.GetAsnQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn.Category {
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

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessIsp
        case hostingCloudContent
        case organization
        case other(String)
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result {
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
        public var category: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn.Category?
        @Named("confidenceLevel")
        public var confidenceLevel: Int64?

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
            category: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn.Category? = nil,
            confidenceLevel: Int64? = nil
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
            self.confidenceLevel = confidenceLevel
        }
    }
}

extension CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var asn: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn

        public init(asn: CloudflareContracts33.Radar.Entities.Asns.Reply.GetAsn.Result.Asn) {
            self.asn = asn
        }
    }
}
