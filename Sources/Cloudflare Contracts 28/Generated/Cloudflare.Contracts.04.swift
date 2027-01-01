public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                namespaceId: String,
                _ request: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "bulk/get"
        HTTP.Body.json(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keys: [String]
        public var type: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create.TypeValue?
        @Named("withMetadata")
        public var withMetadata: Bool?

        public init(keys: [String], type: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create.TypeValue? = nil, withMetadata: Bool? = nil) {
            self.keys = keys
            self.type = type
            self.withMetadata = withMetadata
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Success
        public var result: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Result?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Messages],
            result: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Success,
            result: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersKvBulkGetResult(try Cloudflare.WorkersKvBulkGetResult.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .workersKvBulkGetResultWithMetadata(try Cloudflare.WorkersKvBulkGetResultWithMetadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersKvBulkGetResult(let value): try Cloudflare.WorkersKvBulkGetResult.coder.json(value)
                case .workersKvBulkGetResultWithMetadata(let value): try Cloudflare.WorkersKvBulkGetResultWithMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case workersKvBulkGetResult(Cloudflare.WorkersKvBulkGetResult)
        indirect case workersKvBulkGetResultWithMetadata(Cloudflare.WorkersKvBulkGetResultWithMetadata)
        case other(JSON)
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var delete: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete { get }
            var get: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get { get }
            func replace(
                accountId: String,
                namespaceId: String,
                _ request: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Request.ReplaceBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace
            func deleteNamespaceId(
                accountId: String,
                namespaceId: String,
                _ request: [String]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "bulk"
        HTTP.Body.json([CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Request.ReplaceBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.DeleteNamespaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "bulk"
        HTTP.Body.json([String].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceBody: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var base64: Bool?
        public var expiration: Int64?
        public var expirationTtl: Int64?
        public var metadata: Cloudflare.WorkersKvListMetadata?

        public init(key: String, value: String, base64: Bool? = nil, expiration: Int64? = nil, expirationTtl: Int64? = nil, metadata: Cloudflare.WorkersKvListMetadata? = nil) {
            self.key = key
            self.value = value
            self.base64 = base64
            self.expiration = expiration
            self.expirationTtl = expirationTtl
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Success
        public var result: Cloudflare.WorkersKvBulkResult?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Messages],
            result: Cloudflare.WorkersKvBulkResult? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Success,
            result: Cloudflare.WorkersKvBulkResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteNamespaceId: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Success
        public var result: Cloudflare.WorkersKvBulkResult?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Messages],
            result: Cloudflare.WorkersKvBulkResult? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Success,
            result: Cloudflare.WorkersKvBulkResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
