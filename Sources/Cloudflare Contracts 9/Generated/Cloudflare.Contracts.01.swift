public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_5
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                appId: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders, Cloudflare.CallsAppSecretRotationResponse>
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
        \.appId
        "secrets/rotate"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.CallsAppSecretRotationResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.CallsAppSecretRotationResponse.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders {
    public static var names: [String] { ["Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rotate: CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SfuApps: SfuApps.Interface, Sendable {
        public protocol Interface {
            var secrets: CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseCollection
            func create(accountId: String, _ request: CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingleWithSecret
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
            func replace(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
            func delete(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
        HTTP.Body.json(CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingleWithSecret.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingleWithSecret.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
        \.appId
        HTTP.Body.json(CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/sfu_apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsAppResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsAppResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.SfuApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TurnKeys: TurnKeys.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyCollection
            func create(accountId: String, _ request: CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeySingleWithSecret
            func get(accountId: String, keyId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
            func replace(
                accountId: String,
                keyId: String,
                _ request: CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
            func delete(accountId: String, keyId: String) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/turn_keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/turn_keys"
        HTTP.Body.json(CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeySingleWithSecret.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeySingleWithSecret.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/turn_keys"
        \.keyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/turn_keys"
        \.keyId
        HTTP.Body.json(CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/turn_keys"
        \.keyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CallsTurnKeyResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CallsTurnKeyResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts9.Accounts.Realtime.TurnKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountSettings: AccountSettings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.AccountSettings.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/account-settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/account-settings"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.AccountSettings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultUsageModel: String?
        public var greenCompute: Bool?

        public init(defaultUsageModel: String? = nil, greenCompute: Bool? = nil) {
            self.defaultUsageModel = defaultUsageModel
            self.greenCompute = greenCompute
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get.Success
        public var result: Cloudflare.WorkersAccountSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersAccountSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get.Success,
            result: Cloudflare.WorkersAccountSettings
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace.Success
        public var result: Cloudflare.WorkersAccountSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersAccountSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace.Success,
            result: Cloudflare.WorkersAccountSettings
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace.Success {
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

extension CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
