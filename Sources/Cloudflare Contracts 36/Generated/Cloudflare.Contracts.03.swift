public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operation: Operation.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                name: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/managed"
        \.name
        "resources/operation"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var selector: Cloudflare.ApiShieldOperationIdSelector

        public init(selector: Cloudflare.ApiShieldOperationIdSelector) {
            self.selector = selector
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace.Success
        public var result: Cloudflare.ApiShieldFullManagedLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldFullManagedLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace.Success,
            result: Cloudflare.ApiShieldFullManagedLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var operation: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation { get }
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Managed: Managed.Interface, Sendable {
        public protocol Interface {
            var resources: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources { get }
            func get(
                zoneId: String,
                name: String,
                _ query: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/managed"
        \.name
        HTTP.Query.form(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withMappedResourceCounts: Bool?

        public init(withMappedResourceCounts: Bool? = nil) {
            self.withMappedResourceCounts = withMappedResourceCounts
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get.Success
        public var result: Cloudflare.ApiShieldFullManagedLabel

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldFullManagedLabel) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get.Success,
            result: Cloudflare.ApiShieldFullManagedLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operation: Operation.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                name: String,
                _ request: CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation: HTTP.Interface {}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "api_gateway/labels/user"
        \.name
        "resources/operation"
        HTTP.Body.json(CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation {
    public enum Request {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var selector: Cloudflare.ApiShieldOperationIdSelector

        public init(selector: Cloudflare.ApiShieldOperationIdSelector) {
            self.selector = selector
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace.Success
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
            success: CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace.Success,
            result: Cloudflare.ApiShieldFullLabel
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace.Success {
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

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var operation: CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation { get }
        }
    }
}

extension CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources: HTTP.Interface {}
