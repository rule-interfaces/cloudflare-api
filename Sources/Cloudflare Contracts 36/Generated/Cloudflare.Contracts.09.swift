public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts36.Zones.ApiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserSchemas: UserSchemas.Interface, Sendable {
        public protocol Interface {
            var hosts: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts { get }
            var operations: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create
            func get(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get
            func update(
                zoneId: String,
                schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update
            func delete(zoneId: String, schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseSingle
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Body.multipart(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/api_gateway/user_schemas/hosts")
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/user_schemas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ApiShieldApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ApiShieldApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var name: String?
        public var validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled?

        public init(file: HTTP.Body.Multipart.File, name: String? = nil, validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled? = nil) {
            self.file = file
            self.name = name
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var omitSource: Bool?

        public init(omitSource: Bool? = nil) {
            self.omitSource = omitSource
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var validationEnabled: Bool?

        public init(validationEnabled: Bool? = nil) {
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List.Success
        public var result: [Cloudflare.ApiShieldOldPublicSchema]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOldPublicSchema], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List.Success,
            result: [Cloudflare.ApiShieldOldPublicSchema],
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create.Success
        public var result: Cloudflare.ApiShieldOldSchemaUploadResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOldSchemaUploadResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create.Success,
            result: Cloudflare.ApiShieldOldSchemaUploadResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get.Success
        public var result: Cloudflare.ApiShieldOldPublicSchema

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOldPublicSchema) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get.Success,
            result: Cloudflare.ApiShieldOldPublicSchema
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update.Success
        public var result: Cloudflare.ApiShieldOldPublicSchema

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOldPublicSchema) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update.Success,
            result: Cloudflare.ApiShieldOldPublicSchema
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openapiV3 = "openapi_v3"
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values {
    public enum ValidationEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, name: values.name, validationEnabled: values.validationEnabled)
    }

    public var values: Values { .init(name: name, validationEnabled: validationEnabled) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public let kind: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.Kind
        public var name: String?
        public var validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled?

        public init(name: String? = nil, validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled? = nil) {
            self.name = name
            self.validationEnabled = validationEnabled
            self.kind = .openapiV3
        }

        private init(
            kind: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.Kind,
            name: String?,
            validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled?
        ) {
            self.kind = kind
            self.name = name
            self.validationEnabled = validationEnabled
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiGateway: ApiGateway.Interface, Sendable {
        public protocol Interface {
            var configuration: CloudflareContracts36.Zones.ApiGateway.Configuration { get }
            var discovery: CloudflareContracts36.Zones.ApiGateway.Discovery { get }
            var expressionTemplate: CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate { get }
            var labels: CloudflareContracts36.Zones.ApiGateway.Labels { get }
            var operations: CloudflareContracts36.Zones.ApiGateway.Operations { get }
            var schemas: CloudflareContracts36.Zones.ApiGateway.Schemas { get }
            var settings: CloudflareContracts36.Zones.ApiGateway.Settings { get }
            var userSchemas: CloudflareContracts36.Zones.ApiGateway.UserSchemas { get }
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway: HTTP.Interface {}

extension CloudflareContracts36.Zones.Argo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartRouting: SmartRouting.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigApiResponseSingle
            func update(zoneId: String, _ request: CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigApiResponseSingle
        }
    }
}

extension CloudflareContracts36.Zones.Argo.SmartRouting: HTTP.Interface {}

extension CloudflareContracts36.Zones.Argo.SmartRouting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "argo/smart_routing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoConfigApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoConfigApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Argo.SmartRouting.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "argo/smart_routing"
        HTTP.Body.json(CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ArgoConfigApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ArgoConfigApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Argo.SmartRouting {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Argo.SmartRouting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update.Value

        public init(value: CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
