public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts28.Accounts.Slurper {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Target: Target.Interface, Sendable {
        public protocol Interface {
            var connectivityPrecheck: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target: HTTP.Interface {}

extension CloudflareContracts28.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slurper: Slurper.Interface, Sendable {
        public protocol Interface {
            var jobs: CloudflareContracts28.Accounts.Slurper.Jobs { get }
            var source: CloudflareContracts28.Accounts.Slurper.Source { get }
            var target: CloudflareContracts28.Accounts.Slurper.Target { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper: HTTP.Interface {}

extension CloudflareContracts28.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SsoConnectors: SsoConnectors.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorCollectionResponse
            func create(accountId: String, _ request: CloudflareContracts28.Accounts.SsoConnectors.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse
            func get(accountId: String, ssoConnectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse
            func update(
                accountId: String,
                ssoConnectorId: String,
                _ request: CloudflareContracts28.Accounts.SsoConnectors.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse
            func delete(accountId: String, ssoConnectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
            func beginVerification(accountId: String, ssoConnectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors: HTTP.Interface {}

extension CloudflareContracts28.Accounts.SsoConnectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSsoConnectorCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSsoConnectorCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
        HTTP.Body.json(CloudflareContracts28.Accounts.SsoConnectors.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSsoConnectorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSsoConnectorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
        \.ssoConnectorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSsoConnectorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSsoConnectorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
        \.ssoConnectorId
        HTTP.Body.json(CloudflareContracts28.Accounts.SsoConnectors.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSsoConnectorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSsoConnectorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
        \.ssoConnectorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.BeginVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "sso_connectors"
        \.ssoConnectorId
        "begin_verification"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.SsoConnectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailDomain: String
        public var beginVerification: Bool?
        public var useFedrampLanguage: Bool?

        public init(emailDomain: String, beginVerification: Bool? = nil, useFedrampLanguage: Bool? = nil) {
            self.emailDomain = emailDomain
            self.beginVerification = beginVerification
            self.useFedrampLanguage = useFedrampLanguage
        }
    }
}

extension CloudflareContracts28.Accounts.SsoConnectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var useFedrampLanguage: Bool?

        public init(enabled: Bool? = nil, useFedrampLanguage: Bool? = nil) {
            self.enabled = enabled
            self.useFedrampLanguage = useFedrampLanguage
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, namespaceId: String, _ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "bulk/delete"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Success
        public var result: Cloudflare.WorkersKvBulkResult?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Messages],
            result: Cloudflare.WorkersKvBulkResult? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Success,
            result: Cloudflare.WorkersKvBulkResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
