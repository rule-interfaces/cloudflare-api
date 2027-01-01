public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Priority: Priority.Interface, Sendable {
        public protocol Interface {
            var new: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New { get }
            var quota: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create
            func get(accountId: String, priorityId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get
            func replace(
                accountId: String,
                priorityId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace
            func delete(accountId: String, priorityId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/requests/priority/quota")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority"
        \.priorityId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority"
        \.priorityId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority"
        \.priorityId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudforceOneRequestsApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudforceOneRequestsApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        public var perPage: Int64

        public init(page: Int64, perPage: Int64) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [String]
        public var priority: Int64
        public var requirement: String
        public var tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace.Tlp

        public init(labels: [String], priority: Int64, requirement: String, tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace.Tlp) {
            self.labels = labels
            self.priority = priority
            self.requirement = requirement
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create.Success
        public var result: [Cloudflare.CloudforceOneRequestsPriorityItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudforceOneRequestsPriorityItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create.Success,
            result: [Cloudflare.CloudforceOneRequestsPriorityItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get.Success
        public var result: Cloudflare.CloudforceOneRequestsRequestItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsRequestItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get.Success,
            result: Cloudflare.CloudforceOneRequestsRequestItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace.Success
        public var result: Cloudflare.CloudforceOneRequestsRequestItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsRequestItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace.Success,
            result: Cloudflare.CloudforceOneRequestsRequestItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "green": .green
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .green: "green"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get.Success
        public var result: Cloudflare.CloudforceOneRequestsQuota?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsQuota? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get.Success,
            result: Cloudflare.CloudforceOneRequestsQuota?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
