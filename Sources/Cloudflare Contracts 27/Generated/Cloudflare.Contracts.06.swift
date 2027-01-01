public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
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

extension CloudflareContracts27.Accounts.SecretsStore.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                storeId: String,
                _ query: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretsResponseCollection
            func create(accountId: String, storeId: String, _ request: [Cloudflare.SecretsStoreCreateSecretObject]) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretsResponseCollection
            func delete(
                accountId: String,
                storeId: String,
                _ request: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.DeleteAccountIdStoreIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse
            func get(accountId: String, storeId: String, secretId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse
            func update(
                accountId: String,
                storeId: String,
                secretId: String,
                _ request: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse
            func delete(accountId: String, storeId: String, secretId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse
            func duplicate(
                accountId: String,
                storeId: String,
                secretId: String,
                _ request: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreSecretsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreSecretsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        HTTP.Body.json([Cloudflare.SecretsStoreCreateSecretObject].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreSecretsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreSecretsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.DeleteAccountIdStoreIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        \.secretId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        \.secretId
        HTTP.Body.json(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdSecretId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        \.secretId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "secrets_store/stores"
        \.storeId
        "secrets"
        \.secretId
        "duplicate"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecretsStoreSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecretsStoreSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Order?
        public var scopes: Cloudflare.Joined<CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Scopes>?

        public init(
            direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Order? = nil,
            scopes: Cloudflare.Joined<CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Scopes>? = nil
        ) {
            self.direction = direction
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.scopes = scopes
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdStoreIdRequest: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update.Scopes]?
        public var value: String?

        public init(comment: String? = nil, scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update.Scopes]? = nil, value: String? = nil) {
            self.comment = comment
            self.scopes = scopes
            self.value = value
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var comment: String?
        public var scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate.Scopes]?

        public init(name: String, comment: String? = nil, scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate.Scopes]? = nil) {
            self.name = name
            self.comment = comment
            self.scopes = scopes
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Scopes {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case comment
        case created
        case modified
        case status
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery {
    public enum Scopes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case workers
        case aiGateway = "ai_gateway"
        case dex
        case access
        case containers
        case websearch
        case agents
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "ai_gateway": .aiGateway
            case "dex": .dex
            case "access": .access
            case "containers": .containers
            case "websearch": .websearch
            case "agents": .agents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .aiGateway: "ai_gateway"
        case .dex: "dex"
        case .access: "access"
        case .containers: "containers"
        case .websearch: "websearch"
        case .agents: "agents"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case aiGateway
        case dex
        case access
        case containers
        case websearch
        case agents
        case other(String)
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "comment": comment as Any,
                "scopes": scopes as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "ai_gateway": .aiGateway
            case "dex": .dex
            case "access": .access
            case "containers": .containers
            case "websearch": .websearch
            case "agents": .agents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .aiGateway: "ai_gateway"
        case .dex: "dex"
        case .access: "access"
        case .containers: "containers"
        case .websearch: "websearch"
        case .agents: "agents"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case aiGateway
        case dex
        case access
        case containers
        case websearch
        case agents
        case other(String)
    }
}
