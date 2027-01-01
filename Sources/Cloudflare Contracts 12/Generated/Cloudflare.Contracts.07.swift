public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "chat/completions"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Request.Create.self)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var aiSearchOptions: Cloudflare.AiSearchOptions2
        public var messages: [Cloudflare.Messages]
        public var model: String?
        public var stream: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(aiSearchOptions: Cloudflare.AiSearchOptions2, messages: [Cloudflare.Messages], model: String? = nil, stream: Bool? = nil, additional: [String: JSON] = [:]) {
            self.aiSearchOptions = aiSearchOptions
            self.messages = messages
            self.model = model
            self.stream = stream
            self.additional = additional
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var choices: [Cloudflare.Choices]
        public var chunks: [Cloudflare.Chunks2]
        public var errors: [Cloudflare.Errors12]?
        public var id: String?
        public var model: String?
        public var object: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            choices: [Cloudflare.Choices],
            chunks: [Cloudflare.Chunks2],
            errors: [Cloudflare.Errors12]? = nil,
            id: String? = nil,
            model: String? = nil,
            object: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.choices = choices
            self.chunks = chunks
            self.errors = errors
            self.id = id
            self.model = model
            self.object = object
            self.additional = additional
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions { get }
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var instances: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances { get }
            var chat: CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List
            func create(accountId: String, _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply
            func get(accountId: String, namespace: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply
            func replace(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchCreateNamespaceReply
            func delete(accountId: String, namespace: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchMoveInstanceReply
            func search(
                accountId: String,
                namespace: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Search
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateNamespaceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateNamespaceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateNamespaceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateNamespaceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchCreateNamespaceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchCreateNamespaceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchMoveInstanceReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchMoveInstanceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "search"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create.PublicEndpointParams?

        public init(name: String, description: String? = nil, publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create.PublicEndpointParams? = nil) {
            self.name = name
            self.description = description
            self.publicEndpointParams = publicEndpointParams
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace.PublicEndpointParams?

        public init(description: String? = nil, publicEndpointParams: CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace.PublicEndpointParams? = nil) {
            self.description = description
            self.publicEndpointParams = publicEndpointParams
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var aiSearchOptions: Cloudflare.AiSearchOptions2
        public var messages: [Cloudflare.Messages]?
        public var query: String?

        public init(aiSearchOptions: Cloudflare.AiSearchOptions2, messages: [Cloudflare.Messages]? = nil, query: String? = nil) {
            self.aiSearchOptions = aiSearchOptions
            self.messages = messages
            self.query = query
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result21]
        public var resultInfo: Cloudflare.ResultInfo5
        public let success: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List.Success

        public init(result: [Cloudflare.Result21], resultInfo: Cloudflare.ResultInfo5) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(result: [Cloudflare.Result21], resultInfo: Cloudflare.ResultInfo5, success: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List.Success) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List.Success {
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEndpointParams: Hashable, Sendable, JSON.Coded {
        public var authorizedHosts: [String]?
        public var chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2?
        public var customDomains: [String]?
        public var defaultDomainEnabled: Bool?
        public var enabled: Bool?
        public var instancesAllowed: [String]?
        public var mcp: Cloudflare.Mcp?
        public var rateLimit: Cloudflare.RateLimit?
        public var searchEndpoint: Cloudflare.ChatCompletionsEndpoint2?

        public init(
            authorizedHosts: [String]? = nil,
            chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil,
            customDomains: [String]? = nil,
            defaultDomainEnabled: Bool? = nil,
            enabled: Bool? = nil,
            instancesAllowed: [String]? = nil,
            mcp: Cloudflare.Mcp? = nil,
            rateLimit: Cloudflare.RateLimit? = nil,
            searchEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil
        ) {
            self.authorizedHosts = authorizedHosts
            self.chatCompletionsEndpoint = chatCompletionsEndpoint
            self.customDomains = customDomains
            self.defaultDomainEnabled = defaultDomainEnabled
            self.enabled = enabled
            self.instancesAllowed = instancesAllowed
            self.mcp = mcp
            self.rateLimit = rateLimit
            self.searchEndpoint = searchEndpoint
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEndpointParams: Hashable, Sendable, JSON.Coded {
        public var authorizedHosts: [String]?
        public var chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2?
        public var customDomains: [String]?
        public var defaultDomainEnabled: Bool?
        public var enabled: Bool?
        public var instancesAllowed: [String]?
        public var mcp: Cloudflare.Mcp?
        public var rateLimit: Cloudflare.RateLimit?
        public var searchEndpoint: Cloudflare.ChatCompletionsEndpoint2?

        public init(
            authorizedHosts: [String]? = nil,
            chatCompletionsEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil,
            customDomains: [String]? = nil,
            defaultDomainEnabled: Bool? = nil,
            enabled: Bool? = nil,
            instancesAllowed: [String]? = nil,
            mcp: Cloudflare.Mcp? = nil,
            rateLimit: Cloudflare.RateLimit? = nil,
            searchEndpoint: Cloudflare.ChatCompletionsEndpoint2? = nil
        ) {
            self.authorizedHosts = authorizedHosts
            self.chatCompletionsEndpoint = chatCompletionsEndpoint
            self.customDomains = customDomains
            self.defaultDomainEnabled = defaultDomainEnabled
            self.enabled = enabled
            self.instancesAllowed = instancesAllowed
            self.mcp = mcp
            self.rateLimit = rateLimit
            self.searchEndpoint = searchEndpoint
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result.QueryKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "multimodal": .multimodal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .multimodal: "multimodal"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result {
    public enum QueryKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case multimodal
        case other(String)
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var chunks: [Cloudflare.Chunks2]
        public var queryKind: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result.QueryKind
        public var errors: [Cloudflare.Errors12]?
        public var searchQuery: String?

        public init(
            chunks: [Cloudflare.Chunks2],
            queryKind: CloudflareContracts12.Accounts.AiSearch.Namespaces.Reply.Search.Result.QueryKind,
            errors: [Cloudflare.Errors12]? = nil,
            searchQuery: String? = nil
        ) {
            self.chunks = chunks
            self.queryKind = queryKind
            self.errors = errors
            self.searchQuery = searchQuery
        }
    }
}
