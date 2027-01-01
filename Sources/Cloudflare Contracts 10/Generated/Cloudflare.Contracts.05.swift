public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretsBulk: SecretsBulk.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "secrets-bulk"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var secrets: [String: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update.Secrets?]?
        public var versionTags: JSON?

        public init(secrets: [String: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update.Secrets?]? = nil, versionTags: JSON? = nil) {
            self.secrets = secrets
            self.versionTags = versionTags
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update.Success
        public var result: [String: Cloudflare.WorkersSecret]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: Cloudflare.WorkersSecret]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update.Success,
            result: [String: Cloudflare.WorkersSecret]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update.Secrets {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update {
    public enum Secrets: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindSecretText(Cloudflare.WorkersBindingKindSecretText)
        indirect case workersBindingKindSecretKey(Cloudflare.WorkersBindingKindSecretKey)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptAndVersionSettingsResponse
            func update(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptAndVersionSettingsResponse
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptAndVersionSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptAndVersionSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "settings"
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptAndVersionSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptAndVersionSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var settings: Cloudflare.Encoded<Cloudflare.WorkersScriptAndVersionSettingsItem>?

        public init(settings: Cloudflare.Encoded<Cloudflare.WorkersScriptAndVersionSettingsItem>? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(settings: values.settings)
    }

    public var values: Values { .init(settings: settings) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["settings": "application/json"] }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var settings: Cloudflare.Encoded<Cloudflare.WorkersScriptAndVersionSettingsItem>?

        public init(settings: Cloudflare.Encoded<Cloudflare.WorkersScriptAndVersionSettingsItem>? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subdomain: Subdomain.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get
            func create(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create
            func delete(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "subdomain"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "subdomain"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "subdomain"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var previewsEnabled: Bool?

        public init(enabled: Bool, previewsEnabled: Bool? = nil) {
            self.enabled = enabled
            self.previewsEnabled = previewsEnabled
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get.Success
        public var result: Cloudflare.WorkersSubdomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSubdomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get.Success,
            result: Cloudflare.WorkersSubdomain
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create.Success
        public var result: Cloudflare.WorkersSubdomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSubdomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create.Success,
            result: Cloudflare.WorkersSubdomain
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete.Success
        public var result: Cloudflare.WorkersSubdomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSubdomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete.Success,
            result: Cloudflare.WorkersSubdomain
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
