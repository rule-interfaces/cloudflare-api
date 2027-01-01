public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_9
import Coder_Macros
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "info"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexInfoResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexInfoResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexInfoResponse,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                indexName: String,
                _ query: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "list"
        HTTP.Query.form(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var count: Int64?
        public var cursor: String?

        public init(count: Int64? = nil, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexListVectorsResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexListVectorsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexListVectorsResponse,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "metadata_index/create"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("indexType")
        public var indexType: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create.IndexType
        @Named("propertyName")
        public var propertyName: String

        public init(indexType: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create.IndexType, propertyName: String) {
            self.indexType = indexType
            self.propertyName = propertyName
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateMetadataIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeCreateMetadataIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeCreateMetadataIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create.IndexType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Request.Create {
    public enum IndexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "metadata_index/delete"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("propertyName")
        public var propertyName: String

        public init(propertyName: String) {
            self.propertyName = propertyName
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeDeleteMetadataIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeDeleteMetadataIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeDeleteMetadataIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "metadata_index/list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeListMetadataIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeListMetadataIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeListMetadataIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
