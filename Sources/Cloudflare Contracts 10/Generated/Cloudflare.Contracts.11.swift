public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Previews: Previews.Interface, Sendable {
        public protocol Interface {
            var deployments: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments { get }
            func list(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List
            func create(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.CreateQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create
            func get(accountId: String, workerId: String, previewId: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get
            func replace(
                accountId: String,
                workerId: String,
                previewId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ReplaceQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace
            func update(
                accountId: String,
                workerId: String,
                previewId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update
            func delete(
                accountId: String,
                workerId: String,
                previewId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ReplaceQuery.self)
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "previews"
        \.previewId
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.OrderBy?
        public var order: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.Order?
        public var slug: String?
        public var name: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.OrderBy? = nil,
            order: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.Order? = nil,
            slug: String? = nil,
            name: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.order = order
            self.slug = slug
            self.name = name
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var ignoreBaseConfig: Bool?

        public init(ignoreBaseConfig: Bool? = nil) {
            self.ignoreBaseConfig = ignoreBaseConfig
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability
        public var slug: String
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var urls: [String]
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability,
            slug: String,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            urls: [String],
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.slug = slug
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.urls = urls
            self.deployedOn = deployedOn
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var ignoreBaseConfig: Bool?

        public init(ignoreBaseConfig: Bool? = nil) {
            self.ignoreBaseConfig = ignoreBaseConfig
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability
        public var slug: String
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var urls: [String]
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability,
            slug: String,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            urls: [String],
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.slug = slug
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.urls = urls
            self.deployedOn = deployedOn
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability
        public var slug: String
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var urls: [String]
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability,
            slug: String,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            urls: [String],
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.slug = slug
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.urls = urls
            self.deployedOn = deployedOn
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List.Success
        public var result: [Cloudflare.WorkersPreview]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersPreview], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List.Success,
            result: [Cloudflare.WorkersPreview],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create.Success
        public var result: Cloudflare.WorkersPreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create.Success,
            result: Cloudflare.WorkersPreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get.Success
        public var result: Cloudflare.WorkersPreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get.Success,
            result: Cloudflare.WorkersPreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace.Success
        public var result: Cloudflare.WorkersPreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace.Success,
            result: Cloudflare.WorkersPreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update.Success
        public var result: Cloudflare.WorkersPreview

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersPreview) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update.Success,
            result: Cloudflare.WorkersPreview
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deployedOn = "deployed_on"
        case updatedOn = "updated_on"
        case createdOn = "created_on"
        case slug
        case name
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var persist: Bool?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, persist: Bool? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.persist = persist
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability.Traces? = nil
        ) {
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.issues = issues
            self.logs = logs
            self.redactQueryString = redactQueryString
            self.traces = traces
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
