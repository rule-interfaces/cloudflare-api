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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts: HTTP.Interface {}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas/hosts"
        HTTP.Query.form(CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Request {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List.Success
        public var result: [Cloudflare.ApiShieldSchemaHosts]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldSchemaHosts], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List.Success,
            result: [Cloudflare.ApiShieldSchemaHosts],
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations: HTTP.Interface {}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "operations"
        HTTP.Query.form(CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var feature: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.Feature]?
        public var host: [String]?
        public var method: [String]?
        public var endpoint: String?
        public var page: Int64?
        public var perPage: Int64?
        public var operationStatus: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.OperationStatus?

        public init(
            feature: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.Feature]? = nil,
            host: [String]? = nil,
            method: [String]? = nil,
            endpoint: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            operationStatus: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.OperationStatus? = nil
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Success
        public var result: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Result],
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
            success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Success,
            result: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Result],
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.Feature {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.OperationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery {
    public enum Feature: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case thresholds
        case parameterSchemas = "parameter_schemas"
        case schemaInfo = "schema_info"
        case confidenceIntervals = "confidence_intervals"
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery {
    public enum OperationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case existing
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List.Result {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldOperation(Cloudflare.ApiShieldOperation)
        indirect case apiShieldBasicOperation(Cloudflare.ApiShieldBasicOperation)
        case other(JSON)
    }
}
