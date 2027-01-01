public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get
            func update(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "settings"
        HTTP.Body.multipart(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var settings: Cloudflare.Encoded<Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem>?

        public init(settings: Cloudflare.Encoded<Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem>? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get.Success
        public var result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get.Success,
            result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update.Success
        public var result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update.Success,
            result: Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(settings: values.settings)
    }

    public var values: Values { .init(settings: settings) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["settings": "application/json"] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var settings: Cloudflare.Encoded<Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem>?

        public init(settings: Cloudflare.Encoded<Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem>? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List
            func replace(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                _ request: [String]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest
            func replace(accountId: String, dispatchNamespace: String, scriptName: String, tag: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
            func update(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                tag: String,
                _ headers: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.Update
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders, Cloudflare.WorkersTagsKvResponse>
            func delete(
                accountId: String,
                dispatchNamespace: String,
                scriptName: String,
                tag: String,
                _ headers: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<
                    CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders,
                    CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete
                >
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "tags"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "tags"
        HTTP.Body.json([String].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest.Codec>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest.coder),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.ReplaceAccountIdDispatchNamespaceScriptNameTag: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "tags"
        \.tag
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "tags"
        \.tag
        HTTP.Header.record(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders.self)
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.WorkersTagsKvResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.WorkersTagsKvResponse.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        "scripts"
        \.scriptName
        "tags"
        \.tag
        HTTP.Header.record(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete.coder)
            ),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List.Success
        public var result: [String]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List.Success,
            result: [String]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdDispatchNamespaceScriptNameRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest.Success
        public var result: [String]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest.Success,
            result: [String]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case workersTagsKvResponse(Cloudflare.WorkersTagsKvResponse)
        indirect case workersApiResponseNullResult(Cloudflare.WorkersApiResponseNullResult)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest.Success {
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

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders {
    public static var names: [String] { ["api-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion)
    }

    public var values: Values { .init(apiVersion: apiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders {
    public static var names: [String] { ["api-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion)
    }

    public var values: Values { .init(apiVersion: apiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders {
    public static var names: [String] { ["api-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion)
    }

    public var values: Values { .init(apiVersion: apiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders {
    public static var names: [String] { ["api-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion)
    }

    public var values: Values { .init(apiVersion: apiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) {
                    do throws(JSON.Error) {
                        return .workersTagsKvResponse(try Cloudflare.WorkersTagsKvResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["success"] == .bool(true) { return .workersApiResponseNullResult(try Cloudflare.WorkersApiResponseNullResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersTagsKvResponse(let value): try Cloudflare.WorkersTagsKvResponse.coder.json(value)
                case .workersApiResponseNullResult(let value): try Cloudflare.WorkersApiResponseNullResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
