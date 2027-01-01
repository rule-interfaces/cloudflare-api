public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespaceId: String,
                _ query: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "keys"
        HTTP.Query.form(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var prefix: String?
        public var cursor: String?

        public init(limit: Int64? = nil, prefix: String? = nil, cursor: String? = nil) {
            self.limit = limit
            self.prefix = prefix
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Success
        public var result: [Cloudflare.WorkersKvKey]?
        public var resultInfo: Cloudflare.WorkersKvCursorResultInfo?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Messages],
            result: [Cloudflare.WorkersKvKey]? = nil,
            resultInfo: Cloudflare.WorkersKvCursorResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Success,
            result: [Cloudflare.WorkersKvKey]?,
            resultInfo: Cloudflare.WorkersKvCursorResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, namespaceId: String, keyName: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "metadata"
        \.keyName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Errors]
        public var messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Messages]
        public let success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Success
        public var result: Cloudflare.WorkersKvListMetadata?

        public init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Messages],
            result: Cloudflare.WorkersKvListMetadata? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Errors],
            messages: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Messages],
            success: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Success,
            result: Cloudflare.WorkersKvListMetadata?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get.Success {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get {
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

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, namespaceId: String, keyName: String) async throws(Cloudflare.Failure) -> [Byte]
            func replace(
                accountId: String,
                namespaceId: String,
                keyName: String,
                _ query: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceQuery,
                _ request: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult
            func delete(accountId: String, namespaceId: String, keyName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult
            func replaceBytes(
                accountId: String,
                namespaceId: String,
                keyName: String,
                _ query: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceBytesQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "values"
        \.keyName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "values"
        \.keyName
        HTTP.Query.form(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceQuery.self)
        HTTP.Body.multipart(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersKvApiResponseCommonNoResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersKvApiResponseCommonNoResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "values"
        \.keyName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersKvApiResponseCommonNoResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersKvApiResponseCommonNoResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.ReplaceBytes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "storage/kv/namespaces"
        \.namespaceId
        "values"
        \.keyName
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/octet-stream"))
        HTTP.Query.form(CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceBytesQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersKvApiResponseCommonNoResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersKvApiResponseCommonNoResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var expiration: Int64?
        public var expirationTtl: Int64?

        public init(expiration: Int64? = nil, expirationTtl: Int64? = nil) {
            self.expiration = expiration
            self.expirationTtl = expirationTtl
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var value: String
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersKvMetadata>?

        public init(value: String, metadata: Cloudflare.Encoded<Cloudflare.WorkersKvMetadata>? = nil) {
            self.value = value
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceBytesQuery: Hashable, Sendable, Form.Coded {
        public var expiration: Int64?
        public var expirationTtl: Int64?

        public init(expiration: Int64? = nil, expirationTtl: Int64? = nil) {
            self.expiration = expiration
            self.expirationTtl = expirationTtl
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(value: values.value, metadata: values.metadata)
    }

    public var values: Values { .init(value: value, metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var value: String
        public var metadata: Cloudflare.Encoded<Cloudflare.WorkersKvMetadata>?

        public init(value: String, metadata: Cloudflare.Encoded<Cloudflare.WorkersKvMetadata>? = nil) {
            self.value = value
            self.metadata = metadata
        }
    }
}
