public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.Workers.Routes.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Create
            func get(zoneId: String, routeId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Get
            func replace(
                zoneId: String,
                routeId: String,
                _ request: CloudflareContracts42.Zones.Workers.Routes.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Replace
            func delete(zoneId: String, routeId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Delete
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes: HTTP.Interface {}

extension CloudflareContracts42.Zones.Workers.Routes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "workers/routes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Workers.Routes.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Workers.Routes.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "workers/routes"
        HTTP.Body.json(CloudflareContracts42.Zones.Workers.Routes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Workers.Routes.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Workers.Routes.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "workers/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Workers.Routes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Workers.Routes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "workers/routes"
        \.routeId
        HTTP.Body.json(CloudflareContracts42.Zones.Workers.Routes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Workers.Routes.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Workers.Routes.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "workers/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Workers.Routes {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Workers.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pattern: String
        public var script: String?

        public init(id: String, pattern: String, script: String? = nil) {
            self.id = id
            self.pattern = pattern
            self.script = script
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pattern: String
        public var script: String?

        public init(id: String, pattern: String, script: String? = nil) {
            self.id = id
            self.pattern = pattern
            self.script = script
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.Workers.Routes.Reply.List.Success
        public var result: [Cloudflare.WorkersRoute]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersRoute]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.Workers.Routes.Reply.List.Success, result: [Cloudflare.WorkersRoute]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.Workers.Routes.Reply.Create.Success
        public var result: Cloudflare.WorkersRoute

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.Workers.Routes.Reply.Create.Success, result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.Workers.Routes.Reply.Get.Success
        public var result: Cloudflare.WorkersRoute

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.Workers.Routes.Reply.Get.Success, result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.Workers.Routes.Reply.Replace.Success
        public var result: Cloudflare.WorkersRoute

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts42.Zones.Workers.Routes.Reply.Replace.Success, result: Cloudflare.WorkersRoute) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Success
        public var result: CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Success,
            result: CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.List.Success {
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

extension CloudflareContracts42.Zones.Workers.Routes.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Create.Success {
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

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Get.Success {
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

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Replace.Success {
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

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Delete.Success {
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

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.Workers.Routes.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var routes: CloudflareContracts42.Zones.Workers.Routes { get }
        }
    }
}

extension CloudflareContracts42.Zones.Workers: HTTP.Interface {}
