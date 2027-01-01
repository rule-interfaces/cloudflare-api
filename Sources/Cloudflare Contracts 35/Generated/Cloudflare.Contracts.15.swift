public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acm: Acm.Interface, Sendable {
        public protocol Interface {
            var customTrustStore: CloudflareContracts35.Zones.Acm.CustomTrustStore { get }
            var totalTls: CloudflareContracts35.Zones.Acm.TotalTls { get }
        }
    }
}

extension CloudflareContracts35.Zones.Acm: HTTP.Interface {}

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActivationCheck: ActivationCheck.Interface, Sendable {
        public protocol Interface {
            func replace(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.ActivationCheck.Reply.Replace
        }
    }
}

extension CloudflareContracts35.Zones.ActivationCheck: HTTP.Interface {}

extension CloudflareContracts35.Zones.ActivationCheck.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "activation_check"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.ActivationCheck {
    public enum Reply {}
}

extension CloudflareContracts35.Zones.ActivationCheck.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Success
        public var result: CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Success,
            result: CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.ActivationCheck.Reply.Replace.Success {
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

extension CloudflareContracts35.Zones.ActivationCheck.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.ActivationCheck.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts35.Zones.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegionalHostnames: RegionalHostnames.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create
            func get(zoneId: String, hostname: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get
            func update(
                zoneId: String,
                hostname: String,
                _ request: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update
            func delete(zoneId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsApiResponseCommon
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames: HTTP.Interface {}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "addressing/regional_hostnames"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "addressing/regional_hostnames"
        HTTP.Body.json(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "addressing/regional_hostnames"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "addressing/regional_hostnames"
        \.hostname
        HTTP.Body.json(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "addressing/regional_hostnames"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var regionKey: String
        public var routing: String?

        public init(hostname: String, regionKey: String, routing: String? = nil) {
            self.hostname = hostname
            self.regionKey = regionKey
            self.routing = routing
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var regionKey: String

        public init(regionKey: String) {
            self.regionKey = regionKey
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames {
    public enum Reply {}
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DlsRegionalHostnameResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DlsRegionalHostnameResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DlsRegionalHostnameResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create.Success
        public var result: Cloudflare.DlsRegionalHostnameResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlsRegionalHostnameResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create.Success,
            result: Cloudflare.DlsRegionalHostnameResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get.Success
        public var result: Cloudflare.DlsRegionalHostnameResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlsRegionalHostnameResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get.Success,
            result: Cloudflare.DlsRegionalHostnameResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update.Success
        public var result: Cloudflare.DlsRegionalHostnameResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DlsRegionalHostnameResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update.Success,
            result: Cloudflare.DlsRegionalHostnameResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List.Success {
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

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create.Success {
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

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get.Success {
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

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update.Success {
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

extension CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
