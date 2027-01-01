public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply
            func update(
                accountId: String,
                queryId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply
            func delete(accountId: String, queryId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/queries"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/queries"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostInsertDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostInsertDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/queries"
        \.queryId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostInsertDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostInsertDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/queries"
        \.queryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeleteDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeleteDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(id: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.id = id
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var stringMatches: [Cloudflare.StringMatches2]
        public var tag: String
        public var maxTime: String?
        public var minTime: String?
        public var scan: Bool?
        public var scanMatches: Bool?
        public var searchLookback: Bool?

        public init(stringMatches: [Cloudflare.StringMatches2], tag: String, maxTime: String? = nil, minTime: String? = nil, scan: Bool? = nil, scanMatches: Bool? = nil, searchLookback: Bool? = nil) {
            self.stringMatches = stringMatches
            self.tag = tag
            self.maxTime = maxTime
            self.minTime = minTime
            self.scan = scan
            self.scanMatches = scanMatches
            self.searchLookback = searchLookback
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var stringMatches: [Cloudflare.StringMatches2]
        public var tag: String
        public var maxTime: String?
        public var minTime: String?
        public var scan: Bool?
        public var scanMatches: Bool?
        public var searchLookback: Bool?

        public init(stringMatches: [Cloudflare.StringMatches2], tag: String, maxTime: String? = nil, minTime: String? = nil, scan: Bool? = nil, scanMatches: Bool? = nil, searchLookback: Bool? = nil) {
            self.stringMatches = stringMatches
            self.tag = tag
            self.maxTime = maxTime
            self.minTime = minTime
            self.scan = scan
            self.scanMatches = scanMatches
            self.searchLookback = searchLookback
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors9]
        public var messages: [Cloudflare.Errors9]
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result
        public var success: Bool
        public var resultInfo: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.ResultInfo?

        public init(
            errors: [Cloudflare.Errors9],
            messages: [Cloudflare.Errors9],
            result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result,
            success: Bool,
            resultInfo: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["query_id", "query_tag", "scan", "created", "updated"]) {
                    return .object(try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.Object.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.List.coder).json(value)
                case .object(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var created: String
        public var queryId: Int64
        public var queryTag: String
        public var scan: Bool
        public var updated: String
        public var parameters: Cloudflare.Parameters3?

        public init(created: String, queryId: Int64, queryTag: String, scan: Bool, updated: String, parameters: Cloudflare.Parameters3? = nil) {
            self.created = created
            self.queryId = queryId
            self.queryTag = queryTag
            self.scan = scan
            self.updated = updated
            self.parameters = parameters
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var created: String
        public var queryId: Int64
        public var queryTag: String
        public var scan: Bool
        public var updated: String
        public var parameters: Cloudflare.Parameters3?

        public init(created: String, queryId: Int64, queryTag: String, scan: Bool, updated: String, parameters: Cloudflare.Parameters3? = nil) {
            self.created = created
            self.queryId = queryId
            self.queryTag = queryTag
            self.scan = scan
            self.updated = updated
            self.parameters = parameters
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case list([CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.List])
        indirect case object(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get.Result.Object)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trial: Trial.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/trial"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var brand: String

        public init(brand: String) {
            self.brand = brand
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply.Create.Matches]
        public var totalAnalyzed: Double
        public var totalMatches: Double
        public var truncated: Bool

        public init(matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply.Create.Matches], totalAnalyzed: Double, totalMatches: Double, truncated: Bool) {
            self.matches = matches
            self.totalAnalyzed = totalAnalyzed
            self.totalMatches = totalMatches
            self.truncated = truncated
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var confidence: Double
        public var domain: String
        public var domainId: Int64
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String

        public init(confidence: Double, domain: String, domainId: Int64, firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, reason: String) {
            self.confidence = confidence
            self.domain = domain
            self.domainId = domainId
            self.firstSeen = firstSeen
            self.reason = reason
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domain: Domain.Interface, Sendable {
        public protocol Interface {
            var matches: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches { get }
            var queries: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries { get }
            var trial: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/generate"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: Cloudflare.Fields2
        @Named("templateId")
        public var templateId: String
        @Named("createNotice")
        public var createNotice: Bool?
        public var format: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.Format?
        @Named("noticeParams")
        public var noticeParams: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams?

        public init(
            fields: Cloudflare.Fields2,
            templateId: String,
            createNotice: Bool? = nil,
            format: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.Format? = nil,
            noticeParams: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams? = nil
        ) {
            self.fields = fields
            self.templateId = templateId
            self.createNotice = createNotice
            self.format = format
            self.noticeParams = noticeParams
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var letter: String
        @Named("letterId")
        public var letterId: Int64?
        public var notice: Cloudflare.Notice?

        public init(letter: String, letterId: Int64? = nil, notice: Cloudflare.Notice? = nil) {
            self.letter = letter
            self.letterId = letterId
            self.notice = notice
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "pdf": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .pdf: "pdf"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "sent": .sent
            case "resolved": .resolved
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .sent: "sent"
        case .resolved: "resolved"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case resolved
        case expired
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case pdf
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoticeParams: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("queryId")
        public var queryId: Int64?
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams.Status?

        public init(domain: String, queryId: Int64? = nil, status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams.Status? = nil) {
            self.domain = domain
            self.queryId = queryId
            self.status = status
        }
    }
}
