public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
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

extension CloudflareContracts42.Ai.Catalog.Models.Cf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema: HTTP.Interface {}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ai/catalog/models/@cf"
        \.author
        \.name
        "schema"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema {
    public enum Reply {}
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Success
        public var result: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Result

        public init(errors: [JSON], messages: [JSON], result: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Success,
            result: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get.Success {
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

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var schema: Cloudflare.AiModelCatalogInputOutputSchema
        public var version: String

        public init(modelId: String, schema: Cloudflare.AiModelCatalogInputOutputSchema, version: String) {
            self.modelId = modelId
            self.schema = schema
            self.version = version
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cf: Cf.Interface, Sendable {
        public protocol Interface {
            var schema: CloudflareContracts42.Ai.Catalog.Models.Cf.Schema { get }
            func get(author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf: HTTP.Interface {}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ai/catalog/models/@cf"
        \.author
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf {
    public enum Reply {}
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get.Success
        public var result: Cloudflare.AiModelCatalogCatalogModelDetail

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [JSON], success: CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get.Success, result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get.Success {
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

extension CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Ai.Catalog.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Schema: HTTP.Interface {}

extension CloudflareContracts42.Ai.Catalog.Models.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/ai/catalog/models/@cf/{}/{}")
        "client/v4/ai/catalog/models"
        \.author
        \.name
        "schema"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Schema {
    public enum Reply {}
}

extension CloudflareContracts42.Ai.Catalog.Models.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Success
        public var result: CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Result

        public init(errors: [JSON], messages: [JSON], result: CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Success,
            result: CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get.Success {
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

extension CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var schema: Cloudflare.AiModelCatalogInputOutputSchema
        public var version: String

        public init(modelId: String, schema: Cloudflare.AiModelCatalogInputOutputSchema, version: String) {
            self.modelId = modelId
            self.schema = schema
            self.version = version
        }
    }
}

extension CloudflareContracts42.Ai.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var cf: CloudflareContracts42.Ai.Catalog.Models.Cf { get }
            var schema: CloudflareContracts42.Ai.Catalog.Models.Schema { get }
            func list(_ query: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Reply.List
            func get(author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Reply.Get
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models: HTTP.Interface {}

extension CloudflareContracts42.Ai.Catalog.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ai/catalog/models"
        HTTP.Query.form(CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Ai.Catalog.Models.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Ai.Catalog.Models.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ai/catalog/models"
        \.author
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Ai.Catalog.Models.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Ai.Catalog.Models.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Ai.Catalog.Models {
    public enum Request {}
}

extension CloudflareContracts42.Ai.Catalog.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var author: String?
        public var modality: String?
        public var task: String?
        public var providerId: String?
        public var tags: String?
        public var orderBy: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderBy?
        public var orderByDirection: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderByDirection?
        public var page: Int64?
        public var perPage: Int64?
        public var examples: Bool?

        public init(
            search: String? = nil,
            author: String? = nil,
            modality: String? = nil,
            task: String? = nil,
            providerId: String? = nil,
            tags: String? = nil,
            orderBy: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderBy? = nil,
            orderByDirection: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderByDirection? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            examples: Bool? = nil
        ) {
            self.search = search
            self.author = author
            self.modality = modality
            self.task = task
            self.providerId = providerId
            self.tags = tags
            self.orderBy = orderBy
            self.orderByDirection = orderByDirection
            self.page = page
            self.perPage = perPage
            self.examples = examples
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models {
    public enum Reply {}
}

extension CloudflareContracts42.Ai.Catalog.Models.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts42.Ai.Catalog.Models.Reply.List.Success
        public var result: [Cloudflare.AiModelCatalogModel]
        public var resultInfo: Cloudflare.AiModelCatalogResultInfo

        public init(errors: [JSON], messages: [JSON], result: [Cloudflare.AiModelCatalogModel], resultInfo: Cloudflare.AiModelCatalogResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts42.Ai.Catalog.Models.Reply.List.Success,
            result: [Cloudflare.AiModelCatalogModel],
            resultInfo: Cloudflare.AiModelCatalogResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts42.Ai.Catalog.Models.Reply.Get.Success
        public var result: Cloudflare.AiModelCatalogCatalogModelDetail

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [JSON], success: CloudflareContracts42.Ai.Catalog.Models.Reply.Get.Success, result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderByDirection {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery {
    public enum OrderByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Reply.List.Success {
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

extension CloudflareContracts42.Ai.Catalog.Models.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Ai.Catalog.Models.Reply.Get.Success {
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

extension CloudflareContracts42.Ai.Catalog.Models.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
