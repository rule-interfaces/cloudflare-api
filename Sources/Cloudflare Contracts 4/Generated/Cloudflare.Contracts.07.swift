public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var new: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New { get }
            func get(
                accountId: String,
                projectType: String,
                requestId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.GetAccountIdProjectTypeRequestIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply.GetAccountIdProjectTypeRequestIdQuery
            func get(accountId: String, projectType: String, requestId: String, messageId: String) async throws(Cloudflare.Failure) -> Cloudflare.Messages3
            func replace(
                accountId: String,
                projectType: String,
                requestId: String,
                messageId: String,
                _ headers: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.ReplaceHeaders,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply.Replace
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "messages"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.GetAccountIdProjectTypeRequestIdQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.GetAccountIdProjectTypeRequestIdMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "messages"
        \.messageId
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "messages"
        \.messageId
        HTTP.Header.record(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdProjectTypeRequestIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var publish: Bool
        public var tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace.Tlp
        public var attachmentAssetIds: [String]?

        public init(content: String, publish: Bool, tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace.Tlp, attachmentAssetIds: [String]? = nil) {
            self.content = content
            self.publish = publish
            self.tlp = tlp
            self.attachmentAssetIds = attachmentAssetIds
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdProjectTypeRequestIdQuery: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.Messages3]
        public var resultInfo: Cloudflare.ResultInfo4

        public init(messages: [Cloudflare.Messages3], resultInfo: Cloudflare.ResultInfo4) {
            self.messages = messages
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Cloudflare.Messages3

        public init(message: Cloudflare.Messages3) {
            self.message = message
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.ReplaceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "green": .green
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "red": .red
            case "white": .white
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .green: "green"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .red: "red"
        case .white: "white"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case green
        case amber
        case amberStrict
        case red
        case white
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            var legalResponse: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse { get }
            var constants: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants { get }
            var metadata: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata { get }
            var quota: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota { get }
            var types: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types { get }
            var user: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User { get }
            var assets: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets { get }
            var messages: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages { get }
            func list(
                accountId: String,
                projectType: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List
            func update(
                accountId: String,
                projectType: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply
            func get(accountId: String, projectType: String, requestId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply
            func replace(
                accountId: String,
                projectType: String,
                requestId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/v2/requests/legal-response/access-check",
            "client/v4/accounts/{}/cloudforce-one/v2/requests/{}/constants",
            "client/v4/accounts/{}/cloudforce-one/v2/requests/{}/metadata",
            "client/v4/accounts/{}/cloudforce-one/v2/requests/{}/quota",
            "client/v4/accounts/{}/cloudforce-one/v2/requests/{}/types"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var status: String?
        public var search: String?
        @Named("createdBy")
        public var createdBy: String?
        public var assignee: String?
        @Named("requestType")
        public var requestType: String?
        public var priority: String?
        public var tlp: String?
        public var id: String?
        @Named("readableId")
        public var readableId: String?
        public var summary: String?
        @Named("accountId")
        public var accountId: String?
        public var metadata: String?
        @Named("orderBy")
        public var orderBy: String?
        public var order: String?

        public init(
            page: Int64? = nil,
            pageSize: Int64? = nil,
            status: String? = nil,
            search: String? = nil,
            createdBy: String? = nil,
            assignee: String? = nil,
            requestType: String? = nil,
            priority: String? = nil,
            tlp: String? = nil,
            id: String? = nil,
            readableId: String? = nil,
            summary: String? = nil,
            accountId: String? = nil,
            metadata: String? = nil,
            orderBy: String? = nil,
            order: String? = nil
        ) {
            self.page = page
            self.pageSize = pageSize
            self.status = status
            self.search = search
            self.createdBy = createdBy
            self.assignee = assignee
            self.requestType = requestType
            self.priority = priority
            self.tlp = tlp
            self.id = id
            self.readableId = readableId
            self.summary = summary
            self.accountId = accountId
            self.metadata = metadata
            self.orderBy = orderBy
            self.order = order
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("eventId")
        public var eventId: String?
        public var metadata: JSON?
        public var priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update.Priority?
        public var requestType: String?
        @Named("subtypeId")
        public var subtypeId: String?
        public var title: String?
        public var tlp: String?

        public init(
            description: String? = nil,
            eventId: String? = nil,
            metadata: JSON? = nil,
            priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update.Priority? = nil,
            requestType: String? = nil,
            subtypeId: String? = nil,
            title: String? = nil,
            tlp: String? = nil
        ) {
            self.description = description
            self.eventId = eventId
            self.metadata = metadata
            self.priority = priority
            self.requestType = requestType
            self.subtypeId = subtypeId
            self.title = title
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("eventId")
        public var eventId: String?
        public var priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace.Priority?
        public var requestType: String?
        @Named("subtypeId")
        public var subtypeId: String?
        public var summary: String?
        public var title: String?
        public var tlp: String?

        public init(
            description: String? = nil,
            eventId: String? = nil,
            priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace.Priority? = nil,
            requestType: String? = nil,
            subtypeId: String? = nil,
            summary: String? = nil,
            title: String? = nil,
            tlp: String? = nil
        ) {
            self.description = description
            self.eventId = eventId
            self.priority = priority
            self.requestType = requestType
            self.subtypeId = subtypeId
            self.summary = summary
            self.title = title
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.Pagination
        public var result: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.Result]
        public var success: String

        public init(
            pagination: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.Pagination,
            result: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List.Result],
            success: String
        ) {
            self.pagination = pagination
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        @Named("pageSize")
        public var pageSize: Int64
        public var total: Double
        @Named("totalPages")
        public var totalPages: Double

        public init(page: Int64, pageSize: Int64, total: Double, totalPages: Double) {
            self.page = page
            self.pageSize = pageSize
            self.total = total
            self.totalPages = totalPages
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("createdBy")
        public var createdBy: String
        public var description: String
        public var id: String
        @Named("projectType")
        public var projectType: String
        public var status: String
        public var title: String
        @Named("updatedAt")
        public var updatedAt: String
        public var priorityId: Int64?

        public init(
            accountId: String,
            createdAt: String,
            createdBy: String,
            description: String,
            id: String,
            projectType: String,
            status: String,
            title: String,
            updatedAt: String,
            priorityId: Int64? = nil
        ) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.projectType = projectType
            self.status = status
            self.title = title
            self.updatedAt = updatedAt
            self.priorityId = priorityId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "routine": .routine
            case "high": .high
            case "urgent": .urgent
            case "unknown": .unknown
            case "medium": .medium
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .routine: "routine"
        case .high: "high"
        case .urgent: "urgent"
        case .unknown: "unknown"
        case .medium: "medium"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case routine
        case high
        case urgent
        case unknown
        case medium
        case critical
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "routine": .routine
            case "high": .high
            case "urgent": .urgent
            case "unknown": .unknown
            case "medium": .medium
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .routine: "routine"
        case .high: "high"
        case .urgent: "urgent"
        case .unknown: "unknown"
        case .medium: "medium"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case routine
        case high
        case urgent
        case unknown
        case medium
        case critical
        case other(String)
    }
}
