public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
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

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get
            func replace(
                accountId: String,
                scriptName: String,
                _ request: [Cloudflare.WorkersSchedule]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "schedules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "schedules"
        HTTP.Body.json([Cloudflare.WorkersSchedule].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get.Success
        public var result: Cloudflare.Result47

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result47) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get.Success, result: Cloudflare.Result47) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace.Success
        public var result: Cloudflare.Result47

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result47) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace.Success,
            result: Cloudflare.Result47
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScriptSettings: ScriptSettings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse
            func update(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "script-settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "script-settings"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var logpush: Bool?
        public var observability: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?

        public init(
            logpush: Bool? = nil,
            observability: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil
        ) {
            self.logpush = logpush
            self.observability = observability
            self.tags = tags
            self.tailConsumers = tailConsumers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated": .authenticated
            case "accept": .accept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticated: "authenticated"
        case .accept: "accept"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticated
        case accept
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var invocationLogs: Bool
        public var destinations: [String]?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(enabled: Bool, invocationLogs: Bool, destinations: [String]? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.enabled = enabled
            self.invocationLogs = invocationLogs
            self.destinations = destinations
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?
        public var propagationPolicy: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces.PropagationPolicy?

        public init(
            destinations: [String]? = nil,
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            persist: Bool? = nil,
            propagationPolicy: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces.PropagationPolicy? = nil
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var headSamplingRate: Double?
        public var issues: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Issues?
        public var logs: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Logs?
        public var redactQueryString: Bool?
        public var traces: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces?

        public init(
            enabled: Bool,
            headSamplingRate: Double? = nil,
            issues: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Issues? = nil,
            logs: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List
            func replace(
                accountId: String,
                scriptName: String,
                _ request: Cloudflare.WorkersSecret
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace
            func get(
                accountId: String,
                scriptName: String,
                secretName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get
            func delete(
                accountId: String,
                scriptName: String,
                secretName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "secrets"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "secrets"
        HTTP.Body.json(Cloudflare.WorkersSecret.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "secrets"
        \.secretName
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "secrets"
        \.secretName
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var urlEncoded: Bool?

        public init(urlEncoded: Bool? = nil) {
            self.urlEncoded = urlEncoded
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var urlEncoded: Bool?

        public init(urlEncoded: Bool? = nil) {
            self.urlEncoded = urlEncoded
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List.Success
        public var result: [Cloudflare.WorkersSecret]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersSecret]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List.Success,
            result: [Cloudflare.WorkersSecret]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace.Success
        public var result: Cloudflare.WorkersSecret?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSecret? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace.Success,
            result: Cloudflare.WorkersSecret?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get.Success
        public var result: Cloudflare.WorkersSecret?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersSecret? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get.Success,
            result: Cloudflare.WorkersSecret?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
