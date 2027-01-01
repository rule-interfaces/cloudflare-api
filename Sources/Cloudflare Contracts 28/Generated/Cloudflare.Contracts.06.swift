public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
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

extension CloudflareContracts28.Accounts.Storage.Kv {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk { get }
            var keys: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys { get }
            var metadata: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata { get }
            var values: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create
            func get(accountId: String, namespaceId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get
            func replace(
                accountId: String,
                namespaceId: String,
                _ request: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace
            func delete(accountId: String, namespaceId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        HTTP.Query.form(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        HTTP.Body.json(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        HTTP.Body.json(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersKvApiResponseCommonNoResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersKvApiResponseCommonNoResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Order?
        public var direction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var jurisdiction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create.Jurisdiction?
        public var mode: String?

        public init(title: String, jurisdiction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create.Jurisdiction? = nil, mode: String? = nil) {
            self.title = title
            self.jurisdiction = jurisdiction
            self.mode = mode
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var title: String

        public init(title: String) {
            self.title = title
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Success
        public var resultInfo: Cloudflare.WorkersKvResultInfo?
        public var result: [Cloudflare.WorkersKvNamespace]?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Messages],
            resultInfo: Cloudflare.WorkersKvResultInfo? = nil,
            result: [Cloudflare.WorkersKvNamespace]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Success,
            resultInfo: Cloudflare.WorkersKvResultInfo?,
            result: [Cloudflare.WorkersKvNamespace]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Success
        public var result: Cloudflare.WorkersKvNamespace?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Messages],
            result: Cloudflare.WorkersKvNamespace? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Success,
            result: Cloudflare.WorkersKvNamespace?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Success
        public var result: Cloudflare.WorkersKvNamespace?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Messages],
            result: Cloudflare.WorkersKvNamespace? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Success,
            result: Cloudflare.WorkersKvNamespace?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Success
        public var result: Cloudflare.WorkersKvNamespace

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Messages],
            result: Cloudflare.WorkersKvNamespace
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Success,
            result: Cloudflare.WorkersKvNamespace
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case title
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
