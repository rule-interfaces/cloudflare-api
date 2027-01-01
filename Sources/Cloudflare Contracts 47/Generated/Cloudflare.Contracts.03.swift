public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Constants: Constants.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/constants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get.Success
        public var result: Cloudflare.CloudforceOneRequestsRequestConstants?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsRequestConstants? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get.Success,
            result: Cloudflare.CloudforceOneRequestsRequestConstants?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/new"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var priority: String?
        public var requestType: String?
        public var summary: String?
        public var tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create.Tlp?

        public init(
            content: String? = nil,
            priority: String? = nil,
            requestType: String? = nil,
            summary: String? = nil,
            tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create.Tlp? = nil
        ) {
            self.content = content
            self.priority = priority
            self.requestType = requestType
            self.summary = summary
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create.Success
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
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create.Success,
            result: Cloudflare.CloudforceOneRequestsRequestItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create.Tlp {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority/new"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [String]
        public var priority: Int64
        public var requirement: String
        public var tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create.Tlp

        public init(labels: [String], priority: Int64, requirement: String, tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create.Tlp) {
            self.labels = labels
            self.priority = priority
            self.requirement = requirement
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create.Success
        public var result: Cloudflare.CloudforceOneRequestsPriorityItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsPriorityItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create.Success,
            result: Cloudflare.CloudforceOneRequestsPriorityItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create.Tlp {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests/priority/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get.Success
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
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get.Success,
            result: Cloudflare.CloudforceOneRequestsQuota?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
