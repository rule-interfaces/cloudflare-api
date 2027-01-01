public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.CreateQuery,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/logo/search"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("showHistoric")
        public var showHistoric: String?
        public var download: String?

        public init(showHistoric: String? = nil, download: String? = nil) {
            self.showHistoric = showHistoric
            self.download = download
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var imageData: String
        public var scoreThreshold: Double?
        public var topK: Int64?

        public init(imageData: String, scoreThreshold: Double? = nil, topK: Int64? = nil) {
            self.imageData = imageData
            self.scoreThreshold = scoreThreshold
            self.topK = topK
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply.Create.Matches]

        public init(matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply.Create.Matches]) {
            self.matches = matches
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var similarityScore: Double
        public var accountId: String?
        public var contentType: String?
        public var domain: String?
        public var imageData: String?
        public var queryId: Int64?
        public var r2Path: String?
        public var similarityThreshold: Double?
        public var tag: String?
        public var timestamp: Double?
        public var urlScanId: String?
        public var vectorId: String?

        public init(
            similarityScore: Double,
            accountId: String? = nil,
            contentType: String? = nil,
            domain: String? = nil,
            imageData: String? = nil,
            queryId: Int64? = nil,
            r2Path: String? = nil,
            similarityThreshold: Double? = nil,
            tag: String? = nil,
            timestamp: Double? = nil,
            urlScanId: String? = nil,
            vectorId: String? = nil
        ) {
            self.similarityScore = similarityScore
            self.accountId = accountId
            self.contentType = contentType
            self.domain = domain
            self.imageData = imageData
            self.queryId = queryId
            self.r2Path = r2Path
            self.similarityThreshold = similarityThreshold
            self.tag = tag
            self.timestamp = timestamp
            self.urlScanId = urlScanId
            self.vectorId = vectorId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logo: Logo.Interface, Sendable {
        public protocol Interface {
            var matches: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches { get }
            var queries: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries { get }
            var search: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            func dismiss(accountId: String, queryId: Int64, domainId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.PostDismissMatchReply
            func undismiss(accountId: String, queryId: Int64, domainId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.PostDismissMatchReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/queries"
        \.queryId
        "matches"
        \.domainId
        "dismiss"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostDismissMatchReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostDismissMatchReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches.Undismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/queries"
        \.queryId
        "matches"
        \.domainId
        "undismiss"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostDismissMatchReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostDismissMatchReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            var matches: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries.Matches { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices/lookup"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        @Named("queryId")
        public var queryId: Int64?
        @Named("queryIds")
        public var queryIds: [Int64]?

        public init(domains: [String], queryId: Int64? = nil, queryIds: [Int64]? = nil) {
            self.domains = domains
            self.queryId = queryId
            self.queryIds = queryIds
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var notices: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices]

        public init(notices: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices]) {
            self.notices = notices
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logo": .logo
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logo: "logo"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.Status {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logo
        case domain
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case sent
        case resolved
        case expired
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices {
    @Coded(keys: .snake)
    public struct Notice: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var id: Double
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.Status
        @Named("createdAt")
        public var createdAt: String?
        @Named("matchId")
        public var matchId: Double?
        @Named("matchType")
        public var matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.MatchType?
        @Named("queryId")
        public var queryId: Double?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            domain: String,
            id: Double,
            status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.Status,
            createdAt: String? = nil,
            matchId: Double? = nil,
            matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice.MatchType? = nil,
            queryId: Double? = nil,
            updatedAt: String? = nil
        ) {
            self.domain = domain
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.matchId = matchId
            self.matchType = matchType
            self.queryId = queryId
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create {
    @Coded(keys: .snake)
    public struct Notices: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var notice: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice?
        @Named("queryId")
        public var queryId: Double?

        public init(domain: String, notice: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create.Notices.Notice? = nil, queryId: Double? = nil) {
            self.domain = domain
            self.notice = notice
            self.queryId = queryId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdf: Pdf.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, noticeId: Int64, letterId: Int64) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Pdf: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Pdf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        "letters"
        \.letterId
        "pdf"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Letters: Letters.Interface, Sendable {
        public protocol Interface {
            var pdf: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Pdf { get }
            func get(
                accountId: String,
                noticeId: Int64
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply.GetAccountIdNoticeId
            func create(
                accountId: String,
                noticeId: Int64,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostTakedownLetterCreateReply
            func get(accountId: String, noticeId: Int64, letterId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.PostTakedownLetterCreateReply
            func delete(accountId: String, noticeId: Int64, letterId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        "letters"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        "letters"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.GetAccountIdNoticeIdLetterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        "letters"
        \.letterId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/takedown-notices"
        \.noticeId
        "letters"
        \.letterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeleteDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeleteDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: Cloudflare.Fields2
        @Named("templateId")
        public var templateId: String

        public init(fields: Cloudflare.Fields2, templateId: String) {
            self.fields = fields
            self.templateId = templateId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdNoticeId: Hashable, Sendable, JSON.Coded {
        public var letters: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply.GetAccountIdNoticeId.Letters]

        public init(letters: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply.GetAccountIdNoticeId.Letters]) {
            self.letters = letters
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply.GetAccountIdNoticeId {
    @Coded(keys: .snake)
    public struct Letters: Hashable, Sendable, JSON.Coded {
        public var id: Double
        @Named("letterType")
        public var letterType: String
        @Named("takedownNoticeId")
        public var takedownNoticeId: Double
        @Named("templateId")
        public var templateId: String
        @Named("createdAt")
        public var createdAt: String?

        public init(id: Double, letterType: String, takedownNoticeId: Double, templateId: String, createdAt: String? = nil) {
            self.id = id
            self.letterType = letterType
            self.takedownNoticeId = takedownNoticeId
            self.templateId = templateId
            self.createdAt = createdAt
        }
    }
}
