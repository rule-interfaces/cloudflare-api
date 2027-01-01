public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List
            func replace(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ request: Cloudflare.WorkersSecret
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace
            func get(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                secretName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get
            func delete(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                secretName: String,
                _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "secrets"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "secrets"
        HTTP.Body.json(Cloudflare.WorkersSecret.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "secrets"
        \.secretName
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "secrets"
        \.secretName
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var urlEncoded: Bool?

        public init(urlEncoded: Bool? = nil) {
            self.urlEncoded = urlEncoded
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var urlEncoded: Bool?

        public init(urlEncoded: Bool? = nil) {
            self.urlEncoded = urlEncoded
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List.Success
        public var result: [Cloudflare.WorkersSecret]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersSecret]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List.Success,
            result: [Cloudflare.WorkersSecret]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace.Success
        public var result: Cloudflare.WorkersSecret

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSecret) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace.Success,
            result: Cloudflare.WorkersSecret
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get.Success
        public var result: Cloudflare.WorkersSecret

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSecret) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get.Success,
            result: Cloudflare.WorkersSecret
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretsBulk: SecretsBulk.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "secrets-bulk"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var secrets: [String: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update.Secrets?]?
        public var versionTags: JSON?

        public init(secrets: [String: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update.Secrets?]? = nil, versionTags: JSON? = nil) {
            self.secrets = secrets
            self.versionTags = versionTags
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update.Success
        public var result: [String: Cloudflare.WorkersSecret]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: Cloudflare.WorkersSecret]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update.Success,
            result: [String: Cloudflare.WorkersSecret]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update.Secrets {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("secret_key") { return .workersBindingKindSecretKey(try Cloudflare.WorkersBindingKindSecretKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .workersBindingKindSecretText(try Cloudflare.WorkersBindingKindSecretText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersBindingKindSecretText(let value): try Cloudflare.WorkersBindingKindSecretText.coder.json(value)
                case .workersBindingKindSecretKey(let value): try Cloudflare.WorkersBindingKindSecretKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update {
    public enum Secrets: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindSecretText(Cloudflare.WorkersBindingKindSecretText)
        indirect case workersBindingKindSecretKey(Cloudflare.WorkersBindingKindSecretKey)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
