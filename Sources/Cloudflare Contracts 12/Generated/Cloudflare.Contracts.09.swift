public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finetunes: Finetunes.Interface, Sendable {
        public protocol Interface {
            var `public`: CloudflareContracts12.Accounts.Ai.Finetunes.Public { get }
            var finetuneAssets: CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.Finetunes.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Create
            func delete(accountId: String, finetuneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/finetunes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/finetunes"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.Finetunes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai/finetunes"
        \.finetuneId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var name: String
        public var description: String?
        public var `public`: Bool?

        public init(model: String, name: String, description: String? = nil, public: Bool? = nil) {
            self.model = model
            self.name = name
            self.description = description
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result24
        public var success: Bool

        public init(result: Cloudflare.Result24, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var model: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            model: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.model = model
            self.modifiedAt = modifiedAt
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models/@cf"
        \.author
        \.name
        "schema"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Success
        public var result: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Result

        public init(errors: [JSON], messages: [JSON], result: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Success,
            result: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get.Success {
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

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Reply.Get {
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

extension CloudflareContracts12.Accounts.Ai.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cf: Cf.Interface, Sendable {
        public protocol Interface {
            var schema: CloudflareContracts12.Accounts.Ai.Models.Cf.Schema { get }
            func get(accountId: String, author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models/@cf"
        \.author
        \.name
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get.Success
        public var result: Cloudflare.AiModelCatalogCatalogModelDetail

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [JSON], success: CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get.Success, result: Cloudflare.AiModelCatalogCatalogModelDetail) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get.Success {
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

extension CloudflareContracts12.Accounts.Ai.Models.Cf.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.Ai.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts12.Accounts.Ai.Models.Schema.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery
            func get(accountId: String, author: String, name: String) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai/models/schema"
        HTTP.Query.form(CloudflareContracts12.Accounts.Ai.Models.Schema.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdAuthor: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/ai/models/@cf/{}/{}")
        "client/v4/accounts"
        \.accountId
        "ai/models"
        \.author
        \.name
        "schema"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdAuthor: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Success
        public var result: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Result

        public init(errors: [JSON], messages: [JSON], result: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [JSON],
            success: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Success,
            result: CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var input: Cloudflare.Input2
        public var output: Cloudflare.Input2

        public init(input: Cloudflare.Input2, output: Cloudflare.Input2) {
            self.input = input
            self.output = output
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor.Success {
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

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts12.Accounts.Ai.Models.Schema.Reply.GetAccountIdAuthor {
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
