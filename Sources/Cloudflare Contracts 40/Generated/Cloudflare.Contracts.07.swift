public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts40.Zones.SchemaValidation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var hosts: CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts { get }
            var operations: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create
            func get(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPublicSchemaSuccessResult
            func update(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPublicSchemaSuccessResult
            func delete(zoneId: String, schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas: HTTP.Interface {}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Query.form(CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Body.json(CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/schema_validation/schemas/hosts")
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldPublicSchemaSuccessResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldPublicSchemaSuccessResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldPublicSchemaSuccessResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldPublicSchemaSuccessResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "schema_validation/schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var omitSource: Bool?
        public var validationEnabled: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, omitSource: Bool? = nil, validationEnabled: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.omitSource = omitSource
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let kind: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create.Kind
        public var name: String
        public var source: String
        public var validationEnabled: Bool

        public init(name: String, source: String, validationEnabled: Bool) {
            self.name = name
            self.source = source
            self.validationEnabled = validationEnabled
            self.kind = .openapiV3
        }

        private init(kind: CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create.Kind, name: String, source: String, validationEnabled: Bool) {
            self.kind = kind
            self.name = name
            self.source = source
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var omitSource: Bool?

        public init(omitSource: Bool? = nil) {
            self.omitSource = omitSource
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var validationEnabled: Bool?

        public init(validationEnabled: Bool? = nil) {
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List.Success
        public var result: [Cloudflare.ApiShieldPublicSchema]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldPublicSchema], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List.Success,
            result: [Cloudflare.ApiShieldPublicSchema],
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ApiShieldSchemaIssueNotification]
        public var messages: [Cloudflare.ApiShieldSchemaIssueNotification]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create.Success
        public var result: Cloudflare.ApiShieldPublicSchema

        public init(errors: [Cloudflare.ApiShieldSchemaIssueNotification], messages: [Cloudflare.ApiShieldSchemaIssueNotification], result: Cloudflare.ApiShieldPublicSchema) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ApiShieldSchemaIssueNotification],
            messages: [Cloudflare.ApiShieldSchemaIssueNotification],
            success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create.Success,
            result: Cloudflare.ApiShieldPublicSchema
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openapiV3 = "openapi_v3"
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete.Success {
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

extension CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
