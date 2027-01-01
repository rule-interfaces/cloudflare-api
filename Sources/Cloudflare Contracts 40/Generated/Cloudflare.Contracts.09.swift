public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts40.Zones.SchemaValidation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var operations: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace
            func update(
                zoneId: String,
                _ request: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings: HTTP.Interface {}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings"
        HTTP.Body.json(CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings"
        HTTP.Body.json(CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace.ValidationDefaultMitigationAction
        public var validationOverrideMitigationAction: String?

        public init(
            validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace.ValidationDefaultMitigationAction,
            validationOverrideMitigationAction: String? = nil
        ) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update.ValidationDefaultMitigationAction?
        public var validationOverrideMitigationAction: String?

        public init(
            validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update.ValidationDefaultMitigationAction? = nil,
            validationOverrideMitigationAction: String? = nil
        ) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get.Success
        public var result: Cloudflare.ApiShieldGlobalSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldGlobalSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get.Success,
            result: Cloudflare.ApiShieldGlobalSettings
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace.Success
        public var result: Cloudflare.ApiShieldGlobalSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldGlobalSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace.Success,
            result: Cloudflare.ApiShieldGlobalSettings
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update.Success
        public var result: Cloudflare.ApiShieldGlobalSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldGlobalSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update.Success,
            result: Cloudflare.ApiShieldGlobalSettings
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace.ValidationDefaultMitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update.ValidationDefaultMitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SchemaValidation: SchemaValidation.Interface, Sendable {
        public protocol Interface {
            var schemas: CloudflareContracts40.Zones.SchemaValidation.Schemas { get }
            var settings: CloudflareContracts40.Zones.SchemaValidation.Settings { get }
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation: HTTP.Interface {}
