public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_5
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts29.Accounts.Vectorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create
            func get(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get
            func replace(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace
            func delete(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete
            func deleteByIds(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.DeleteByIds
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds
            func getByIds(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.GetByIds
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds
            func insert(accountId: String, indexName: String, _ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert
            func query(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Query
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query
            func upsert(accountId: String, indexName: String, _ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.DeleteByIds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        "delete-by-ids"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.Indexes.Request.DeleteByIds.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.GetByIds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        "get-by-ids"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.Indexes.Request.GetByIds.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Insert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        "insert"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        "query"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Query.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/indexes"
        \.indexName
        "upsert"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create.Config
        public var name: String
        public var description: String?

        public init(config: CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create.Config, name: String, description: String? = nil) {
            self.config = config
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByIds: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetByIds: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var vector: [Double]
        public var filter: JSON?
        @Named("returnMetadata")
        public var returnMetadata: Bool?
        @Named("returnValues")
        public var returnValues: Bool?
        @Named("topK")
        public var topK: Int64?

        public init(vector: [Double], filter: JSON? = nil, returnMetadata: Bool? = nil, returnValues: Bool? = nil, topK: Int64? = nil) {
            self.vector = vector
            self.filter = filter
            self.returnMetadata = returnMetadata
            self.returnValues = returnValues
            self.topK = topK
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.VectorizeCreateIndexResponse]
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.VectorizeCreateIndexResponse]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.VectorizeCreateIndexResponse],
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeCreateIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeCreateIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeCreateIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeCreateIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeCreateIndexResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeCreateIndexResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByIds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexDeleteVectorsByIdResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexDeleteVectorsByIdResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexDeleteVectorsByIdResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetByIds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Result]
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Result],
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexInsertResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexInsertResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexInsertResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexQueryResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexQueryResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexQueryResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexUpsertResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexUpsertResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexUpsertResponse,
            success: CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["dimensions", "metric"]) {
                    return .vectorizeIndexDimensionConfiguration(try Cloudflare.VectorizeIndexDimensionConfiguration.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["preset"]) { return .vectorizeIndexPresetConfiguration(try Cloudflare.VectorizeIndexPresetConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vectorizeIndexDimensionConfiguration(let value): try Cloudflare.VectorizeIndexDimensionConfiguration.coder.json(value)
                case .vectorizeIndexPresetConfiguration(let value): try Cloudflare.VectorizeIndexPresetConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case vectorizeIndexDimensionConfiguration(Cloudflare.VectorizeIndexDimensionConfiguration)
        indirect case vectorizeIndexPresetConfiguration(Cloudflare.VectorizeIndexPresetConfiguration)
        case other(JSON)
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var metadata: JSON?
        public var namespace: String?
        public var values: [Double]?

        public init(id: String? = nil, metadata: JSON? = nil, namespace: String? = nil, values: [Double]? = nil) {
            self.id = id
            self.metadata = metadata
            self.namespace = namespace
            self.values = values
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
