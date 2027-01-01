public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                requestId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
        "message/new"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String?

        public init(content: String? = nil) {
            self.content = content
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create.Success
        public var result: Cloudflare.CloudforceOneRequestsRequestMessageItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsRequestMessageItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create.Success,
            result: Cloudflare.CloudforceOneRequestsRequestMessageItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Message: Message.Interface, Sendable {
        public protocol Interface {
            var new: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New { get }
            func create(
                accountId: String,
                requestId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create
            func replace(
                accountId: String,
                requestId: String,
                messageId: Int64,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace
            func delete(accountId: String, requestId: String, messageId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
        "message"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
        "message"
        \.messageId
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/requests"
        \.requestId
        "message"
        \.messageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudforceOneRequestsApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudforceOneRequestsApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        public var perPage: Int64
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortBy: String?
        public var sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create.SortOrder?

        public init(
            page: Int64,
            perPage: Int64,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortBy: String? = nil,
            sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create.SortOrder? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.after = after
            self.before = before
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var content: String?

        public init(content: String? = nil) {
            self.content = content
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create.Success
        public var result: [Cloudflare.CloudforceOneRequestsRequestMessageItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudforceOneRequestsRequestMessageItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create.Success,
            result: [Cloudflare.CloudforceOneRequestsRequestMessageItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace.Success
        public var result: Cloudflare.CloudforceOneRequestsRequestMessageItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CloudforceOneRequestsRequestMessageItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace.Success,
            result: Cloudflare.CloudforceOneRequestsRequestMessageItem?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create.SortOrder {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace.Success {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
