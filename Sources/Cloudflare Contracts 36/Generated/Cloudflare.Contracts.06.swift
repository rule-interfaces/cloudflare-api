public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts36.Zones.ApiGateway.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest
            func replace(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest
            func delete(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest
            func create(
                zoneId: String,
                operationId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdOperationId
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId
            func replace(
                zoneId: String,
                operationId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdOperationId
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId
            func delete(
                zoneId: String,
                operationId: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdOperationId
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations/labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations/labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations/labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.CreateZoneIdOperationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        "labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdOperationId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.ReplaceZoneIdOperationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        "labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdOperationId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.DeleteZoneIdOperationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "api_gateway/operations"
        \.operationId
        "labels"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdOperationId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var selector: Cloudflare.ApiShieldOperationIdSelector
        public var managed: Cloudflare.Managed2?
        public var user: Cloudflare.Managed2?

        public init(selector: Cloudflare.ApiShieldOperationIdSelector, managed: Cloudflare.Managed2? = nil, user: Cloudflare.Managed2? = nil) {
            self.selector = selector
            self.managed = managed
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var managed: Cloudflare.Managed3
        public var selector: Cloudflare.ApiShieldOperationIdSelector
        public var user: Cloudflare.Managed3

        public init(managed: Cloudflare.Managed3, selector: Cloudflare.ApiShieldOperationIdSelector, user: Cloudflare.Managed3) {
            self.managed = managed
            self.selector = selector
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var selector: Cloudflare.ApiShieldOperationIdSelector
        public var managed: Cloudflare.Managed?
        public var user: Cloudflare.Managed?

        public init(selector: Cloudflare.ApiShieldOperationIdSelector, managed: Cloudflare.Managed? = nil, user: Cloudflare.Managed? = nil) {
            self.selector = selector
            self.managed = managed
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var managed: [String]?
        public var user: [String]?

        public init(managed: [String]? = nil, user: [String]? = nil) {
            self.managed = managed
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var managed: [String]?
        public var user: [String]?

        public init(managed: [String]? = nil, user: [String]? = nil) {
            self.managed = managed
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var managed: [String]?
        public var user: [String]?

        public init(managed: [String]? = nil, user: [String]? = nil) {
            self.managed = managed
            self.user = user
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest.Success
        public var result: [Cloudflare.ApiShieldOperationWithLabelsOnly]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOperationWithLabelsOnly]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest.Success,
            result: [Cloudflare.ApiShieldOperationWithLabelsOnly]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest.Success
        public var result: [Cloudflare.ApiShieldOperationWithLabelsOnly]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOperationWithLabelsOnly]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest.Success,
            result: [Cloudflare.ApiShieldOperationWithLabelsOnly]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest.Success
        public var result: [Cloudflare.ApiShieldOperationWithLabelsOnly]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOperationWithLabelsOnly]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest.Success,
            result: [Cloudflare.ApiShieldOperationWithLabelsOnly]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId.Success
        public var result: Cloudflare.ApiShieldOperationWithLabelsOnly

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOperationWithLabelsOnly) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId.Success,
            result: Cloudflare.ApiShieldOperationWithLabelsOnly
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId.Success
        public var result: Cloudflare.ApiShieldOperationWithLabelsOnly

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOperationWithLabelsOnly) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId.Success,
            result: Cloudflare.ApiShieldOperationWithLabelsOnly
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteZoneIdOperationId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId.Success
        public var result: Cloudflare.ApiShieldOperationWithLabelsOnly

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldOperationWithLabelsOnly) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId.Success,
            result: Cloudflare.ApiShieldOperationWithLabelsOnly
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
