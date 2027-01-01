public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metricsexport: Metricsexport.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/metricsexport"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/metricsexport"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requester: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester
        public var resources: [CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources]

        public init(
            requester: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester,
            resources: [CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources]
        ) {
            self.requester = requester
            self.resources = resources
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.Result46]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [Cloudflare.Result46]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.Result46],
            success: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages5]
        public var result: [Cloudflare.Result46]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages5], result: [Cloudflare.Result46]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages5],
            result: [Cloudflare.Result46],
            success: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester.RequesterType {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester {
    public enum RequesterType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workers
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "d1": .d1
            case "r2": .r2
            case "containers": .containers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .d1: "d1"
        case .r2: "r2"
        case .containers: "containers"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case d1
        case r2
        case containers
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requester: Hashable, Sendable, JSON.Coded {
        @Named("requesterId")
        public var requesterId: String
        @Named("requesterType")
        public let requesterType: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester.RequesterType

        public init(requesterId: String) {
            self.requesterId = requesterId
            self.requesterType = .workers
        }

        private init(requesterId: String, requesterType: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester.RequesterType) {
            self.requesterId = requesterId
            self.requesterType = requesterType
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]
        @Named("resourceId")
        public var resourceId: String
        @Named("resourceType")
        public var resourceType: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources.ResourceType

        public init(destinations: [String], resourceId: String, resourceType: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources.ResourceType) {
            self.destinations = destinations
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List
            func create(accountId: String, _ request: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply
            func get(accountId: String, queryId: String) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply
            func update(
                accountId: String,
                queryId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply
            func delete(accountId: String, queryId: String) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/queries"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/queries"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.QueriesPostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.QueriesPostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/queries"
        \.queryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.QueriesPostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.QueriesPostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/observability/queries"
        \.queryId
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.QueriesPostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.QueriesPostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/observability/queries"
        \.queryId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.QueriesPostReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.QueriesPostReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("perPage")
        public var perPage: Int64?
        public var order: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.Order?
        @Named("orderBy")
        public var orderBy: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.OrderBy?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.Order? = nil,
            orderBy: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.OrderBy? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.orderBy = orderBy
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: Cloudflare.Parameters
        public var description: String?

        public init(name: String, parameters: Cloudflare.Parameters, description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: Cloudflare.Parameters
        public var description: String?

        public init(name: String, parameters: Cloudflare.Parameters, description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.WorkersObservabilityQuery]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [Cloudflare.WorkersObservabilityQuery]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityQuery],
            success: CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
