public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List
            func update(
                zoneId: String,
                _ request: [String: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update
            func get(zoneId: String, operationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get
            func replace(
                zoneId: String,
                operationId: String,
                _ request: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace
            func delete(zoneId: String, operationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations: HTTP.Interface {}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings/operations"
        HTTP.Query.form(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings/operations"
        HTTP.Body.json([String: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings/operations"
        \.operationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings/operations"
        \.operationId
        HTTP.Body.json(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "schema_validation/settings/operations"
        \.operationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody.MitigationAction?

        public init(mitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody.MitigationAction? = nil) {
            self.mitigationAction = mitigationAction
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request {
    @Coded(keys: .snake)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace.MitigationAction?

        public init(mitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace.MitigationAction? = nil) {
            self.mitigationAction = mitigationAction
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List.Success
        public var result: [Cloudflare.ApiShieldPerOperationSetting]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldPerOperationSetting], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List.Success,
            result: [Cloudflare.ApiShieldPerOperationSetting],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update.Success
        public var result: [String: Cloudflare.ApiShieldPerOperationSettingChangeBase]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: Cloudflare.ApiShieldPerOperationSettingChangeBase]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update.Success,
            result: [String: Cloudflare.ApiShieldPerOperationSettingChangeBase]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get.Success
        public var result: Cloudflare.ApiShieldPerOperationSetting

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldPerOperationSetting) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get.Success,
            result: Cloudflare.ApiShieldPerOperationSetting
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace.Success
        public var result: Cloudflare.ApiShieldPerOperationSetting

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldPerOperationSetting) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace.Success,
            result: Cloudflare.ApiShieldPerOperationSetting
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Success
        public var result: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Success,
            result: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody.MitigationAction {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace.MitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
