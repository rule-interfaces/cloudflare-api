public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts36.Zones.ApiGateway.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SchemaValidation: SchemaValidation.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings
            func replace(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings
            func update(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/settings/schema_validation"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/settings/schema_validation"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.self)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/settings/schema_validation"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.self)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationDefaultMitigationAction
        public var validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationOverrideMitigationAction?

        public init(
            validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationDefaultMitigationAction,
            validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationOverrideMitigationAction? = nil
        ) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationDefaultMitigationAction?
        public var validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationOverrideMitigationAction?

        public init(
            validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationDefaultMitigationAction? = nil,
            validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationOverrideMitigationAction? = nil
        ) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationDefaultMitigationAction {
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

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationOverrideMitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "disable_override": .disableOverride
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .disableOverride: "disable_override"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace {
    public enum ValidationOverrideMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case disableOverride
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationDefaultMitigationAction {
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

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationOverrideMitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "disable_override": .disableOverride
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .disableOverride: "disable_override"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update {
    public enum ValidationOverrideMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case disableOverride
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var schemaValidation: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation { get }
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Settings: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas/hosts"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Request {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.ApiShieldOldResponseUserSchemasHosts]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.ApiShieldOldResponseUserSchemasHosts]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.ApiShieldOldResponseUserSchemasHosts]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "operations"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var feature: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.Feature]?
        public var host: [String]?
        public var method: [String]?
        public var endpoint: String?
        public var page: Int64?
        public var perPage: Int64?
        public var operationStatus: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.OperationStatus?

        public init(
            feature: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.Feature]? = nil,
            host: [String]? = nil,
            method: [String]? = nil,
            endpoint: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            operationStatus: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.OperationStatus? = nil
        ) {
            self.feature = feature
            self.host = host
            self.method = method
            self.endpoint = endpoint
            self.page = page
            self.perPage = perPage
            self.operationStatus = operationStatus
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Success
        public var result: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Result],
            resultInfo: Cloudflare.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Success,
            result: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Result],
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.Feature {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.OperationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery {
    public enum Feature: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case thresholds
        case parameterSchemas = "parameter_schemas"
        case schemaInfo = "schema_info"
        case confidenceIntervals = "confidence_intervals"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery {
    public enum OperationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case existing
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["method", "host", "endpoint", "operation_id", "last_updated"]) {
                    return .apiShieldOperation(try Cloudflare.ApiShieldOperation.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["method", "host", "endpoint"]) { return .apiShieldBasicOperation(try Cloudflare.ApiShieldBasicOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldOperation(let value): try Cloudflare.ApiShieldOperation.coder.json(value)
                case .apiShieldBasicOperation(let value): try Cloudflare.ApiShieldBasicOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldOperation(Cloudflare.ApiShieldOperation)
        indirect case apiShieldBasicOperation(Cloudflare.ApiShieldBasicOperation)
        case other(JSON)
    }
}
