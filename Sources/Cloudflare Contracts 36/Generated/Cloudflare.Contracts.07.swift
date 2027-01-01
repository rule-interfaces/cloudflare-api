public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts36.Zones.ApiGateway.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SchemaValidation: SchemaValidation.Interface, Sendable {
        public protocol Interface {
            func update(
                zoneId: String,
                _ request: [String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update
            func get(zoneId: String, operationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldOperationSchemaValidationSettings
            func replace(
                zoneId: String,
                operationId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldOperationSchemaValidationSettings
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations/schema_validation"
        HTTP.Body.json([String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        "schema_validation"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        "schema_validation"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace.self)
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace.MitigationAction?

        public init(mitigationAction: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace.MitigationAction? = nil) {
            self.mitigationAction = mitigationAction
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update.Success
        public var result: [String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update.Success,
            result: [String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace.MitigationAction {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            var item: CloudflareContracts36.Zones.ApiGateway.Operations.Item { get }
            var labels: CloudflareContracts36.Zones.ApiGateway.Operations.Labels { get }
            var schemaValidation: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldMultipleOperationResponsePaginated
            func create(zoneId: String, _ request: [Cloudflare.ApiShieldBasicOperation]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldMultipleOperationResponse
            func delete(zoneId: String, _ request: [Cloudflare.ApiShieldObjectWithOperationId]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseCommon
            func get(
                zoneId: String,
                operationId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSingleOperationResponse
            func delete(zoneId: String, operationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseCommon
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldMultipleOperationResponsePaginated.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldMultipleOperationResponsePaginated.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        HTTP.Body.json([Cloudflare.ApiShieldBasicOperation].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldMultipleOperationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldMultipleOperationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        HTTP.Body.json([Cloudflare.ApiShieldObjectWithOperationId].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldSingleOperationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldSingleOperationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.DeleteZoneIdOperationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/zones/{}/api_gateway/operations/labels")
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Order?
        public var direction: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Direction?
        public var host: [String]?
        public var method: [String]?
        public var endpoint: String?
        public var feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Feature]?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Direction? = nil,
            host: [String]? = nil,
            method: [String]? = nil,
            endpoint: String? = nil,
            feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Feature]? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.host = host
            self.method = method
            self.endpoint = endpoint
            self.feature = feature
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery.Feature]?
        public var withSchemas: Bool?

        public init(feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery.Feature]? = nil, withSchemas: Bool? = nil) {
            self.feature = feature
            self.withSchemas = withSchemas
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Feature {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case method
        case host
        case endpoint
        case thresholdsKey = "thresholds.$key"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery {
    public enum Feature: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case thresholds
        case parameterSchemas = "parameter_schemas"
        case schemaInfo = "schema_info"
        case confidenceIntervals = "confidence_intervals"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery.Feature {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery {
    public enum Feature: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case thresholds
        case parameterSchemas = "parameter_schemas"
        case schemaInfo = "schema_info"
        case confidenceIntervals = "confidence_intervals"
    }
}

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSchemaResponseWithThresholds
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Schemas: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/schemas"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldSchemaResponseWithThresholds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldSchemaResponseWithThresholds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Schemas {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var host: [String]?
        public var feature: [CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery.Feature]?
        public var includeSchemaKind: [String]?

        public init(host: [String]? = nil, feature: [CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery.Feature]? = nil, includeSchemaKind: [String]? = nil) {
            self.host = host
            self.feature = feature
            self.includeSchemaKind = includeSchemaKind
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery.Feature {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery {
    public enum Feature: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case thresholds
        case parameterSchemas = "parameter_schemas"
        case schemaInfo = "schema_info"
        case confidenceIntervals = "confidence_intervals"
    }
}
