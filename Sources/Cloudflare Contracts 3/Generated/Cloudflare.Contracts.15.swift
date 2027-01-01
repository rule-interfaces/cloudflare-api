public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var columns: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns { get }
            var export: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export { get }
            var items: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create
            func get(accountId: String, collectionId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get
            func update(
                accountId: String,
                collectionId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update
            func delete(accountId: String, collectionId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete
            func search(
                accountId: String,
                collectionId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetItemQueryReply
            func createMultipart(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateMultipart
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "search"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetItemQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetItemQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.CreateMultipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        HTTP.Body.multipart(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateMultipart.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object)
        indirect case object2(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object2)
        indirect case object3(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object3)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update.Metadata?
        public var name: String?

        public init(metadata: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update.Metadata? = nil, name: String? = nil) {
            self.metadata = metadata
            self.name = name
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var filter: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter?
        public var limit: Int64?
        public var q: String?
        public var sort: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort?

        public init(
            cursor: String? = nil,
            filter: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter? = nil,
            limit: Int64? = nil,
            q: String? = nil,
            sort: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort? = nil
        ) {
            self.cursor = cursor
            self.filter = filter
            self.limit = limit
            self.q = q
            self.sort = sort
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request {
    public struct CreateMultipart: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var name: String
        public var description: String?
        public var metadata: String?
        public var projectId: String?
        public var tags: String?

        public init(file: HTTP.Body.Multipart.File, name: String, description: String? = nil, metadata: String? = nil, projectId: String? = nil, tags: String? = nil) {
            self.file = file
            self.name = name
            self.description = description
            self.metadata = metadata
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Pagination
        public var result: [Cloudflare.Result34]
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Success

        public init(pagination: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Pagination, result: [Cloudflare.Result34]) {
            self.pagination = pagination
            self.result = result
            self.success = .`true`
        }

        private init(
            pagination: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Pagination,
            result: [Cloudflare.Result34],
            success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Success
        ) {
            self.pagination = pagination
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Success

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result, success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Success

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result, success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result34
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update.Success

        public init(result: Cloudflare.Result34) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result34, success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete.Success

        public init(errors: [JSON], messages: [JSON]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [JSON], success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMultipart: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Success

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result,
            success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var page: Int64
        public var total: Double

        public init(limit: Int64, page: Int64, total: Double) {
            self.limit = limit
            self.page = page
            self.total = total
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "columns", "rows"]) {
                    return .object3(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object3.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["name", "columns"]) {
                    return .object(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["name", "rows"]) {
                    return .object2(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object.coder.json(value)
                case .object2(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object2.coder.json(value)
                case .object3(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody.Object3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var columns: [Cloudflare.Columns]
        public var name: String
        public var description: String?
        public var metadata: JSON?
        public var projectId: String?
        public var tags: [String]?

        public init(columns: [Cloudflare.Columns], name: String, description: String? = nil, metadata: JSON? = nil, projectId: String? = nil, tags: [String]? = nil) {
            self.columns = columns
            self.name = name
            self.description = description
            self.metadata = metadata
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var rows: [JSON]
        public var description: String?
        public var metadata: JSON?
        public var projectId: String?
        public var tags: [String]?

        public init(name: String, rows: [JSON], description: String? = nil, metadata: JSON? = nil, projectId: String? = nil, tags: [String]? = nil) {
            self.name = name
            self.rows = rows
            self.description = description
            self.metadata = metadata
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var columns: [Cloudflare.Columns]
        public var name: String
        public var rows: [JSON]
        public var description: String?
        public var metadata: JSON?
        public var projectId: String?
        public var tags: [String]?

        public init(columns: [Cloudflare.Columns], name: String, rows: [JSON], description: String? = nil, metadata: JSON? = nil, projectId: String? = nil, tags: [String]? = nil) {
            self.columns = columns
            self.name = name
            self.rows = rows
            self.description = description
            self.metadata = metadata
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "processing": .processing
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .processing: "processing"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result {
    @Coded(keys: .snake)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var position: Int64
        public var required: Bool
        public var type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns.TypeValue
        public var defaultValue: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            position: Int64,
            required: Bool,
            type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns.TypeValue,
            defaultValue: String? = nil
        ) {
            self.id = id
            self.name = name
            self.position = position
            self.required = required
            self.type = type
            self.defaultValue = defaultValue
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case processing
        case failed
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var itemCount: Int64
        public var name: String
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var projectId: String?
        public var tags: [String]?

        public init(
            columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Columns],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            itemCount: Int64,
            name: String,
            status: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create.Result.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            projectId: String? = nil,
            tags: [String]? = nil
        ) {
            self.columns = columns
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.itemCount = itemCount
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.description = description
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var position: Double
        public var required: Bool
        public var type: String
        public var `default`: JSON?

        public init(id: String, name: String, position: Double, required: Bool, type: String, default: JSON? = nil) {
            self.id = id
            self.name = name
            self.position = position
            self.required = required
            self.type = type
            self.`default` = `default`
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result.Columns]
        public var createdAt: String
        public var createdBy: String
        public var id: String
        public var itemCount: Double
        public var name: String
        public var status: String
        public var updatedAt: String
        public var metadata: JSON?

        public init(
            columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get.Result.Columns],
            createdAt: String,
            createdBy: String,
            id: String,
            itemCount: Double,
            name: String,
            status: String,
            updatedAt: String,
            metadata: JSON? = nil
        ) {
            self.columns = columns
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.itemCount = itemCount
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var projectId: String?
        public var tags: [String]?

        public init(description: String? = nil, projectId: String? = nil, tags: [String]? = nil) {
            self.description = description
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            case "gt": .gt
            case "lt": .lt
            case "gte": .gte
            case "lte": .lte
            case "contains": .contains
            case "is_empty": .isEmpty
            case "is_not_empty": .isNotEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .gt: "gt"
        case .lt: "lt"
        case .gte: "gte"
        case .lte: "lte"
        case .contains: "contains"
        case .isEmpty: "is_empty"
        case .isNotEmpty: "is_not_empty"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value.List.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case gt
        case lt
        case gte
        case lte
        case contains
        case isEmpty
        case isNotEmpty
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value.List])
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["field", "op"]) {
                    return .field(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["and"]) { return .and(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.And.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["or"]) { return .or(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Or.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .field(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.coder.json(value)
                case .and(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.And.coder.json(value)
                case .or(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Or.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Field: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var op: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Op
        public var value: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value?

        public init(
            field: String,
            op: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Op,
            value: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field.Value? = nil
        ) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct And: Hashable, Sendable, JSON.Coded {
        public var and: [JSON]

        public init(and: [JSON]) {
            self.and = and
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Or: Hashable, Sendable, JSON.Coded {
        public var or: [JSON]

        public init(or: [JSON]) {
            self.or = or
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort.Order {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case field(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Field)
        indirect case and(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.And)
        indirect case or(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter.Or)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sort: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var order: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort.Order?

        public init(field: String, order: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateMultipart {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, name: values.name, description: values.description, metadata: values.metadata, projectId: values.projectId, tags: values.tags)
    }

    public var values: Values { .init(name: name, description: description, metadata: metadata, projectId: projectId, tags: tags) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateMultipart {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var metadata: String?
        public var projectId: String?
        public var tags: String?

        public init(name: String, description: String? = nil, metadata: String? = nil, projectId: String? = nil, tags: String? = nil) {
            self.name = name
            self.description = description
            self.metadata = metadata
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "processing": .processing
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .processing: "processing"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result {
    @Coded(keys: .snake)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var position: Int64
        public var required: Bool
        public var type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns.TypeValue
        public var defaultValue: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            position: Int64,
            required: Bool,
            type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns.TypeValue,
            defaultValue: String? = nil
        ) {
            self.id = id
            self.name = name
            self.position = position
            self.required = required
            self.type = type
            self.defaultValue = defaultValue
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case processing
        case failed
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var itemCount: Int64
        public var name: String
        public var status: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var projectId: String?
        public var tags: [String]?

        public init(
            columns: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Columns],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            itemCount: Int64,
            name: String,
            status: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart.Result.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            projectId: String? = nil,
            tags: [String]? = nil
        ) {
            self.columns = columns
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.itemCount = itemCount
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.description = description
            self.projectId = projectId
            self.tags = tags
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
