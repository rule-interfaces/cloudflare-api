public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            var constants: CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants { get }
            var new: CloudflareContracts47.Accounts.CloudforceOne.Requests.New { get }
            var priority: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority { get }
            var quota: CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota { get }
            var types: CloudflareContracts47.Accounts.CloudforceOne.Requests.Types { get }
            var asset: CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset { get }
            var message: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create
            func get(accountId: String, requestId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get
            func replace(
                accountId: String,
                requestId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace
            func delete(accountId: String, requestId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/requests/constants", "client/v4/accounts/{}/cloudforce-one/requests/quota", "client/v4/accounts/{}/cloudforce-one/requests/types")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudforceOneRequestsApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudforceOneRequestsApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        public var perPage: Int64
        public var completedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestType: String?
        public var sortBy: String?
        public var sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.SortOrder?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.Status?

        public init(
            page: Int64,
            perPage: Int64,
            completedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestType: String? = nil,
            sortBy: String? = nil,
            sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.SortOrder? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.completedAfter = completedAfter
            self.completedBefore = completedBefore
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.requestType = requestType
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.status = status
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var priority: String?
        public var requestType: String?
        public var summary: String?
        public var tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace.Tlp?

        public init(
            content: String? = nil,
            priority: String? = nil,
            requestType: String? = nil,
            summary: String? = nil,
            tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace.Tlp? = nil
        ) {
            self.content = content
            self.priority = priority
            self.requestType = requestType
            self.summary = summary
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create.Success
        public var result: [Cloudflare.CloudforceOneRequestsRequestListItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudforceOneRequestsRequestListItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create.Success,
            result: [Cloudflare.CloudforceOneRequestsRequestListItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get.Success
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
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get.Success,
            result: Cloudflare.CloudforceOneRequestsRequestItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace.Success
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
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace.Success,
            result: Cloudflare.CloudforceOneRequestsRequestItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "accepted": .accepted
            case "reported": .reported
            case "approved": .approved
            case "completed": .completed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .accepted: "accepted"
        case .reported: "reported"
        case .approved: "approved"
        case .completed: "completed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case accepted
        case reported
        case approved
        case completed
        case declined
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace.Tlp {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
