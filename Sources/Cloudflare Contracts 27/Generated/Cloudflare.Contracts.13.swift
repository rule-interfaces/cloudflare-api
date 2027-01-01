public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get
            func replace(
                accountId: String,
                _ request: CloudflareContracts27.Accounts.SecurityCenter.State.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/state"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "security-center/state"
        HTTP.Body.json(CloudflareContracts27.Accounts.SecurityCenter.State.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var scansEnabled: Bool

        public init(scansEnabled: Bool) {
            self.scansEnabled = scansEnabled
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get.Success
        public var result: Cloudflare.SecurityCenterAccountStateResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterAccountStateResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get.Success,
            result: Cloudflare.SecurityCenterAccountStateResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace.Success
        public var result: Cloudflare.SecurityCenterAccountStateResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterAccountStateResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace.Success,
            result: Cloudflare.SecurityCenterAccountStateResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get.Success {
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

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace.Success {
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

extension CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityCenter: SecurityCenter.Interface, Sendable {
        public protocol Interface {
            var insights: CloudflareContracts27.Accounts.SecurityCenter.Insights { get }
            var partners: CloudflareContracts27.Accounts.SecurityCenter.Partners { get }
            var state: CloudflareContracts27.Accounts.SecurityCenter.State { get }
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Settings.Transformations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Get
            func replace(
                accountId: String,
                scriptName: String,
                _ request: CloudflareContracts27.Accounts.Settings.Transformations.Workers.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Replace
            func delete(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Delete
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "settings/transformations/workers"
        \.scriptName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "settings/transformations/workers"
        \.scriptName
        HTTP.Body.json(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "settings/transformations/workers"
        \.scriptName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var allowedOrigins: [String]?

        public init(enabled: Bool, allowedOrigins: [String]? = nil) {
            self.enabled = enabled
            self.allowedOrigins = allowedOrigins
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedWorkerTransformationsResult?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedWorkerTransformationsResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedWorkerTransformationsResult?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedWorkerTransformationsResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: JSON?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}
