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

extension CloudflareContracts36.Zones.ApiGateway.Labels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var resources: CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources { get }
            func create(zoneId: String, _ request: [Cloudflare.ApiShieldLabelRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create
            func delete(zoneId: String, _ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest
            func get(
                zoneId: String,
                name: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get
            func replace(
                zoneId: String,
                name: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace
            func update(
                zoneId: String,
                name: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update
            func delete(zoneId: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        HTTP.Body.json([Cloudflare.ApiShieldLabelRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        \.name
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        \.name
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        \.name
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.DeleteZoneIdName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withMappedResourceCounts: Bool?

        public init(withMappedResourceCounts: Bool? = nil) {
            self.withMappedResourceCounts = withMappedResourceCounts
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: JSON?

        public init(description: String? = nil, metadata: JSON? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: JSON?

        public init(description: String? = nil, metadata: JSON? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create.Success
        public var result: [Cloudflare.ApiShieldLabel]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldLabel], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create.Success,
            result: [Cloudflare.ApiShieldLabel],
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest.Success
        public var result: [Cloudflare.ApiShieldLabel]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldLabel], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest.Success,
            result: [Cloudflare.ApiShieldLabel],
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get.Success
        public var result: Cloudflare.ApiShieldFullLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldFullLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get.Success,
            result: Cloudflare.ApiShieldFullLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace.Success
        public var result: Cloudflare.ApiShieldLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace.Success,
            result: Cloudflare.ApiShieldLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update.Success
        public var result: Cloudflare.ApiShieldLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update.Success,
            result: Cloudflare.ApiShieldLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName.Success
        public var result: Cloudflare.ApiShieldLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName.Success,
            result: Cloudflare.ApiShieldLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
