public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts12.Accounts.Ai.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts12.Accounts.Ai.Models.Search.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models/search"
        HTTP.Query.form(CloudflareContracts12.Accounts.Ai.Models.Search.Request.GetQuery.self)
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var task: String?
        public var author: String?
        public var source: Double?
        public var hideExperimental: Bool?
        public var search: String?
        public var includeDeprecated: Bool?
        public var format: String?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            task: String? = nil,
            author: String? = nil,
            source: Double? = nil,
            hideExperimental: Bool? = nil,
            search: String? = nil,
            includeDeprecated: Bool? = nil,
            format: String? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.task = task
            self.author = author
            self.source = source
            self.hideExperimental = hideExperimental
            self.search = search
            self.includeDeprecated = includeDeprecated
            self.format = format
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case errors(CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Errors)
        indirect case data(CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Data)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["success", "result", "errors", "messages"]) {
                    return .errors(try CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Errors.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["data"]) { return .data(try CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Data.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .errors(let value): try CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Errors.coder.json(value)
                case .data(let value): try CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get.Data.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [JSON]
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [JSON], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Search.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]

        public init(data: [JSON]) {
            self.data = data
        }
    }
}

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var cf: CloudflareContracts12.Accounts.Ai.Models.Cf { get }
            var schema: CloudflareContracts12.Accounts.Ai.Models.Schema { get }
            var search: CloudflareContracts12.Accounts.Ai.Models.Search { get }
            func list(accountId: String, _ query: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Reply.List
            func get(accountId: String, author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Reply.Get
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models"
        HTTP.Query.form(CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models"
        \.author
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var author: String?
        public var modality: String?
        public var task: String?
        public var providerId: String?
        public var tags: String?
        public var orderBy: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderBy?
        public var orderByDirection: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderByDirection?
        public var page: Int64?
        public var perPage: Int64?
        public var examples: Bool?

        public init(
            search: String? = nil,
            author: String? = nil,
            modality: String? = nil,
            task: String? = nil,
            providerId: String? = nil,
            tags: String? = nil,
            orderBy: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderBy? = nil,
            orderByDirection: CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderByDirection? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            examples: Bool? = nil
        ) {
            self.search = search
            self.author = author
            self.modality = modality
            self.task = task
            self.providerId = providerId
            self.tags = tags
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.page = page
            self.perPage = perPage
            self.examples = examples
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts12.Accounts.Ai.Models.Reply.List.Success
        public var result: [Cloudflare.AiModelCatalogModel]
        public var resultInfo: Cloudflare.AiModelCatalogResultInfo

        public init(errors: [JSON], messages: [JSON], result: [Cloudflare.AiModelCatalogModel], resultInfo: Cloudflare.AiModelCatalogResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts12.Accounts.Ai.Models.Reply.List.Success,
            result: [Cloudflare.AiModelCatalogModel],
            resultInfo: Cloudflare.AiModelCatalogResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts12.Accounts.Ai.Models.Reply.Get.Success
        public var result: Cloudflare.AiModelCatalogCatalogModelDetail

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [JSON], success: CloudflareContracts12.Accounts.Ai.Models.Reply.Get.Success, result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Request.ListQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply.List.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
