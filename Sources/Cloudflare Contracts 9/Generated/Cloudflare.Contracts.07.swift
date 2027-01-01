public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, id: String, _ query: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/durable_objects/namespaces"
        \.id
        "export"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var durableObjectId: String?
        public var durableObjectName: String?
        public var jurisdiction: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery.Jurisdiction?
        public var bookmark: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            durableObjectId: String? = nil,
            durableObjectName: String? = nil,
            jurisdiction: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery.Jurisdiction? = nil,
            bookmark: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.durableObjectId = durableObjectId
            self.durableObjectName = durableObjectName
            self.jurisdiction = jurisdiction
            self.bookmark = bookmark
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery.Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery {
    public enum Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fedramp
        case eu
        case none
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                id: String,
                _ query: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/durable_objects/namespaces"
        \.id
        "objects"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.Success
        public var resultInfo: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.ResultInfo?
        public var result: [Cloudflare.WorkersObject]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.ResultInfo? = nil,
            result: [Cloudflare.WorkersObject]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.Success,
            resultInfo: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.ResultInfo?,
            result: [Cloudflare.WorkersObject]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?
        public var cursor: String?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil, cursor: String? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                id: String,
                _ request: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/durable_objects/namespaces"
        \.id
        "query/v2"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2 {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case workersQueryById(Cloudflare.WorkersQueryById)
        indirect case workersQueryByName(Cloudflare.WorkersQueryByName)
        case other(JSON)
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2 {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create.Success
        public var result: Cloudflare.WorkersQueryResult?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersQueryResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create.Success,
            result: Cloudflare.WorkersQueryResult?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["durable_object_name", "jurisdiction", "queries"]) { return .workersQueryByName(try Cloudflare.WorkersQueryByName.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["durable_object_id", "queries"]) { return .workersQueryById(try Cloudflare.WorkersQueryById.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersQueryById(let value): try Cloudflare.WorkersQueryById.coder.json(value)
                case .workersQueryByName(let value): try Cloudflare.WorkersQueryByName.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var v2: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2 { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.DurableObjects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var export: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export { get }
            var objects: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects { get }
            var query: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/durable_objects/namespaces"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.WorkersNamespace]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.WorkersNamespace]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.WorkersNamespace]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DurableObjects: DurableObjects.Interface, Sendable {
        public protocol Interface {
            var namespaces: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.DurableObjects: HTTP.Interface {}
