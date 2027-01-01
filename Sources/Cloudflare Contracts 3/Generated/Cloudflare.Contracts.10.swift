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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Examples: Examples.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Reply.Get
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates/examples"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var templates: [Cloudflare.PostLetterTemplateCreateReply]

        public init(templates: [Cloudflare.PostLetterTemplateCreateReply]) {
            self.templates = templates
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var examples: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply
            func get(accountId: String, templateId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply
            func replace(
                accountId: String,
                templateId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply
            func delete(accountId: String, templateId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.GetAccountIdTemplateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/v2/brand-protection/letter/templates/examples")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates"
        \.templateId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates"
        \.templateId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Replace.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/letter/templates"
        \.templateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeleteDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeleteDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var category: String
        public var name: String
        public var description: String?

        public init(body: String, category: String, name: String, description: String? = nil) {
            self.body = body
            self.category = category
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var category: String?
        public var description: String?
        public var name: String?

        public init(body: String? = nil, category: String? = nil, description: String? = nil, name: String? = nil) {
            self.body = body
            self.category = category
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountId: Hashable, Sendable, JSON.Coded {
        public var templates: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates]

        public init(templates: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates]) {
            self.templates = templates
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId {
    @Coded(keys: .snake)
    public struct Templates: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var id: String
        public var name: String
        public var source: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates.Source
        @Named("createdAt")
        public var createdAt: String?
        public var description: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            category: String,
            id: String,
            name: String,
            source: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId.Templates.Source,
            createdAt: String? = nil,
            description: String? = nil,
            updatedAt: String? = nil
        ) {
            self.category = category
            self.id = id
            self.name = name
            self.source = source
            self.createdAt = createdAt
            self.description = description
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Letter: Letter.Interface, Sendable {
        public protocol Interface {
            var generate: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate { get }
            var templates: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply.List
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/logo/matches"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var queryId: String
        public var offset: String?
        public var limit: String?
        public var download: String?
        @Named("orderBy")
        public var orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.OrderBy?
        public var order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.Order?

        public init(
            queryId: String,
            offset: String? = nil,
            limit: String? = nil,
            download: String? = nil,
            orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.OrderBy? = nil,
            order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.Order? = nil
        ) {
            self.queryId = queryId
            self.offset = offset
            self.limit = limit
            self.download = download
            self.orderBy = orderBy
            self.order = order
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply.List.Matches]
        public var total: Int64

        public init(matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply.List.Matches], total: Int64) {
            self.matches = matches
            self.total = total
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case matchedAt
        case domain
        case similarityScore
        case registrar
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var queryId: Int64
        public var similarityScore: Double
        public var contentType: String?
        public var domain: String?
        public var imageData: String?
        public var matchedAt: String?
        public var registrar: String?
        public var urlScanId: String?

        public init(
            id: Int64,
            queryId: Int64,
            similarityScore: Double,
            contentType: String? = nil,
            domain: String? = nil,
            imageData: String? = nil,
            matchedAt: String? = nil,
            registrar: String? = nil,
            urlScanId: String? = nil
        ) {
            self.id = id
            self.queryId = queryId
            self.similarityScore = similarityScore
            self.contentType = contentType
            self.domain = domain
            self.imageData = imageData
            self.matchedAt = matchedAt
            self.registrar = registrar
            self.urlScanId = urlScanId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Reply.List]
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply
            func delete(accountId: String, queryId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/logo/queries"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.ListQuery.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/logo/queries"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostInsertDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostInsertDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/logo/queries"
        \.queryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteDeleteDomainQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteDeleteDomainQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var download: String?

        public init(id: String? = nil, download: String? = nil) {
            self.id = id
            self.download = download
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var imageData: String
        public var similarityThreshold: Double
        public var tag: String
        public var searchLookback: Bool?

        public init(imageData: String, similarityThreshold: Double, tag: String, searchLookback: Bool? = nil) {
            self.imageData = imageData
            self.similarityThreshold = similarityThreshold
            self.tag = tag
            self.searchLookback = searchLookback
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var r2Path: String
        public var similarityThreshold: Double
        public var tag: String
        public var contentType: String?
        public var imageData: String?
        public var uploadedAt: String?

        public init(id: Int64, r2Path: String, similarityThreshold: Double, tag: String, contentType: String? = nil, imageData: String? = nil, uploadedAt: String? = nil) {
            self.id = id
            self.r2Path = r2Path
            self.similarityThreshold = similarityThreshold
            self.tag = tag
            self.contentType = contentType
            self.imageData = imageData
            self.uploadedAt = uploadedAt
        }
    }
}
