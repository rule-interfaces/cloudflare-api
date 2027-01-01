public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_5
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct MetadataIndex: MetadataIndex.Interface, Sendable {
        public protocol Interface {
            var create: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create { get }
            var delete: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete { get }
            var list: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            var info: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info { get }
            var list: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List { get }
            var metadataIndex: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex { get }
            func listAccountId(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId
            func create(
                accountId: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create
            func get(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get
            func delete(accountId: String, indexName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete
            func deleteByIds(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.DeleteByIds
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds
            func getByIds(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.GetByIds
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds
            func insert(
                accountId: String,
                indexName: String,
                _ query: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert
            func query(
                accountId: String,
                indexName: String,
                _ request: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query
            func upsert(
                accountId: String,
                indexName: String,
                _ query: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.ListAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.DeleteByIds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "delete_by_ids"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.DeleteByIds.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.GetByIds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "get_by_ids"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.GetByIds.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Insert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "insert"
        HTTP.Query.form(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "query"
        HTTP.Body.json(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "vectorize/v2/indexes"
        \.indexName
        "upsert"
        HTTP.Query.form(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create.Config
        public var name: String
        public var description: String?

        public init(config: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create.Config, name: String, description: String? = nil) {
            self.config = config
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByIds: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetByIds: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InsertQuery: Hashable, Sendable, Form.Coded {
        @Named("unparsable-behavior")
        public var unparsableBehavior: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery.UnparsableBehavior?

        public init(unparsableBehavior: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery.UnparsableBehavior? = nil) {
            self.unparsableBehavior = unparsableBehavior
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var vector: [Double]
        public var filter: JSON?
        @Named("returnMetadata")
        public var returnMetadata: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query.ReturnMetadata?
        @Named("returnValues")
        public var returnValues: Bool?
        @Named("topK")
        public var topK: Int64?

        public init(
            vector: [Double],
            filter: JSON? = nil,
            returnMetadata: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query.ReturnMetadata? = nil,
            returnValues: Bool? = nil,
            topK: Int64? = nil
        ) {
            self.vector = vector
            self.filter = filter
            self.returnMetadata = returnMetadata
            self.returnValues = returnValues
            self.topK = topK
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        @Named("unparsable-behavior")
        public var unparsableBehavior: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery.UnparsableBehavior?

        public init(unparsableBehavior: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery.UnparsableBehavior? = nil) {
            self.unparsableBehavior = unparsableBehavior
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAccountId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.VectorizeCreateIndexResponse]
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId.Success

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
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create.Success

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
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeCreateIndexResponse
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get.Success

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
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteByIds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexDeleteVectorsByIdV2Response
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexDeleteVectorsByIdV2Response) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexDeleteVectorsByIdV2Response,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetByIds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Result]
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Result],
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexInsertV2Response
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexInsertV2Response) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexInsertV2Response,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexQueryV2Response
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexQueryV2Response) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexQueryV2Response,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.VectorizeIndexUpsertV2Response
        public let success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.VectorizeIndexUpsertV2Response) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.VectorizeIndexUpsertV2Response,
            success: CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.ListAccountId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create.Config {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case vectorizeIndexDimensionConfiguration(Cloudflare.VectorizeIndexDimensionConfiguration)
        indirect case vectorizeIndexPresetConfiguration(Cloudflare.VectorizeIndexPresetConfiguration)
        case other(JSON)
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.DeleteByIds {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.GetByIds {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery.UnparsableBehavior {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.InsertQuery {
    public enum UnparsableBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case error
        case discard
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Insert {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "indexed": .indexed
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .indexed: "indexed"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.Query {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case indexed
        case all
        case other(String)
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Query {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery.UnparsableBehavior {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Request.UpsertQuery {
    public enum UnparsableBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case error
        case discard
    }
}

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert.Success {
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

extension CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Reply.Upsert {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
