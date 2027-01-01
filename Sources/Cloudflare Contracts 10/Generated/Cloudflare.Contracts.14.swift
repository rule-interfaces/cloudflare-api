public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var previews: CloudflareContracts10.Accounts.Workers.Workers.Previews { get }
            var versions: CloudflareContracts10.Accounts.Workers.Workers.Versions { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Create
            func get(accountId: String, workerId: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Get
            func replace(
                accountId: String,
                workerId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace
            func update(
                accountId: String,
                workerId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Update
            func delete(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.OrderBy?
        public var order: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.Order?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.OrderBy? = nil,
            order: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.Order? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.order = order
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Observability
        public var references: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References
        public var subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Subdomain
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Observability,
            references: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References,
            subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Subdomain,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.references = references
            self.subdomain = subdomain
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.deployedOn = deployedOn
            self.previewsBaseConfig = previewsBaseConfig
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Observability
        public var references: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References
        public var subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Subdomain
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Observability,
            references: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References,
            subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Subdomain,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.references = references
            self.subdomain = subdomain
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.deployedOn = deployedOn
            self.previewsBaseConfig = previewsBaseConfig
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var logpush: Bool
        public var name: String
        public var observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Observability
        public var references: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References
        public var subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Subdomain
        public var tags: [String]
        public var tailConsumers: [Cloudflare.QueueProducers]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            logpush: Bool,
            name: String,
            observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Observability,
            references: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References,
            subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Subdomain,
            tags: [String],
            tailConsumers: [Cloudflare.QueueProducers],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.logpush = logpush
            self.name = name
            self.observability = observability
            self.references = references
            self.subdomain = subdomain
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.updatedOn = updatedOn
            self.deployedOn = deployedOn
            self.previewsBaseConfig = previewsBaseConfig
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Reply.List.Success
        public var result: [Cloudflare.WorkersWorker]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersWorker], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Reply.List.Success,
            result: [Cloudflare.WorkersWorker],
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Create.Success
        public var result: Cloudflare.WorkersWorker

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Create.Success, result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Get.Success
        public var result: Cloudflare.WorkersWorker

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Get.Success, result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace.Success
        public var result: Cloudflare.WorkersWorker

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace.Success, result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Update.Success
        public var result: Cloudflare.WorkersWorker

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts10.Accounts.Workers.Workers.Reply.Update.Success, result: Cloudflare.WorkersWorker) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deployedOn = "deployed_on"
        case updatedOn = "updated_on"
        case createdOn = "created_on"
        case name
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var hostname: String
        public var id: String
        public var zoneId: String
        public var zoneName: String

        public init(certificateId: String, hostname: String, id: String, zoneId: String, zoneName: String) {
            self.certificateId = certificateId
            self.hostname = hostname
            self.id = id
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queues: Hashable, Sendable, JSON.Coded {
        public var queueConsumerId: String
        public var queueId: String
        public var queueName: String

        public init(queueConsumerId: String, queueId: String, queueName: String) {
            self.queueConsumerId = queueConsumerId
            self.queueId = queueId
            self.queueName = queueName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.Traces? = nil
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

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewsBaseConfig: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig.Limits?
        public var logpush: Bool?
        public var observability: Cloudflare.WorkersObservability?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var tailConsumers: [Cloudflare.QueueProducers]?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig.Limits? = nil,
            logpush: Bool? = nil,
            observability: Cloudflare.WorkersObservability? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            tailConsumers: [Cloudflare.QueueProducers]? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.env = env
            self.limits = limits
            self.logpush = logpush
            self.observability = observability
            self.placement = placement
            self.tailConsumers = tailConsumers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds]
        public var domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References.Domains]
        public var durableObjects: [Cloudflare.DispatchNamespaceOutbounds]
        public var queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References.Queues]
        public var workers: [Cloudflare.Votes]

        public init(
            dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds],
            domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References.Domains],
            durableObjects: [Cloudflare.DispatchNamespaceOutbounds],
            queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References.Queues],
            workers: [Cloudflare.Votes]
        ) {
            self.dispatchNamespaceOutbounds = dispatchNamespaceOutbounds
            self.domains = domains
            self.durableObjects = durableObjects
            self.queues = queues
            self.workers = workers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var previewUrlSuffix: String?
        public var previewsEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, previewUrlSuffix: String? = nil, previewsEnabled: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.previewUrlSuffix = previewUrlSuffix
            self.previewsEnabled = previewsEnabled
            self.url = url
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var hostname: String
        public var id: String
        public var zoneId: String
        public var zoneName: String

        public init(certificateId: String, hostname: String, id: String, zoneId: String, zoneName: String) {
            self.certificateId = certificateId
            self.hostname = hostname
            self.id = id
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queues: Hashable, Sendable, JSON.Coded {
        public var queueConsumerId: String
        public var queueId: String
        public var queueName: String

        public init(queueConsumerId: String, queueId: String, queueName: String) {
            self.queueConsumerId = queueConsumerId
            self.queueId = queueId
            self.queueName = queueName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.Traces? = nil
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

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewsBaseConfig: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig.Limits?
        public var logpush: Bool?
        public var observability: Cloudflare.WorkersObservability?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var tailConsumers: [Cloudflare.QueueProducers]?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig.Limits? = nil,
            logpush: Bool? = nil,
            observability: Cloudflare.WorkersObservability? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            tailConsumers: [Cloudflare.QueueProducers]? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.env = env
            self.limits = limits
            self.logpush = logpush
            self.observability = observability
            self.placement = placement
            self.tailConsumers = tailConsumers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds]
        public var domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References.Domains]
        public var durableObjects: [Cloudflare.DispatchNamespaceOutbounds]
        public var queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References.Queues]
        public var workers: [Cloudflare.Votes]

        public init(
            dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds],
            domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References.Domains],
            durableObjects: [Cloudflare.DispatchNamespaceOutbounds],
            queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References.Queues],
            workers: [Cloudflare.Votes]
        ) {
            self.dispatchNamespaceOutbounds = dispatchNamespaceOutbounds
            self.domains = domains
            self.durableObjects = durableObjects
            self.queues = queues
            self.workers = workers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var previewUrlSuffix: String?
        public var previewsEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, previewUrlSuffix: String? = nil, previewsEnabled: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.previewUrlSuffix = previewUrlSuffix
            self.previewsEnabled = previewsEnabled
            self.url = url
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var hostname: String
        public var id: String
        public var zoneId: String
        public var zoneName: String

        public init(certificateId: String, hostname: String, id: String, zoneId: String, zoneName: String) {
            self.certificateId = certificateId
            self.hostname = hostname
            self.id = id
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queues: Hashable, Sendable, JSON.Coded {
        public var queueConsumerId: String
        public var queueId: String
        public var queueName: String

        public init(queueConsumerId: String, queueId: String, queueName: String) {
            self.queueConsumerId = queueConsumerId
            self.queueId = queueId
            self.queueName = queueName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Observability: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var issues: Cloudflare.Issues?
        public var logs: Cloudflare.Logs?
        public var redactQueryString: Bool?
        public var traces: Cloudflare.Traces?

        public init(
            enabled: Bool? = nil,
            headSamplingRate: Double? = nil,
            issues: Cloudflare.Issues? = nil,
            logs: Cloudflare.Logs? = nil,
            redactQueryString: Bool? = nil,
            traces: Cloudflare.Traces? = nil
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

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewsBaseConfig: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig.Limits?
        public var logpush: Bool?
        public var observability: Cloudflare.WorkersObservability?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var tailConsumers: [Cloudflare.QueueProducers]?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            limits: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig.Limits? = nil,
            logpush: Bool? = nil,
            observability: Cloudflare.WorkersObservability? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            tailConsumers: [Cloudflare.QueueProducers]? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.env = env
            self.limits = limits
            self.logpush = logpush
            self.observability = observability
            self.placement = placement
            self.tailConsumers = tailConsumers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds]
        public var domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References.Domains]
        public var durableObjects: [Cloudflare.DispatchNamespaceOutbounds]
        public var queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References.Queues]
        public var workers: [Cloudflare.Votes]

        public init(
            dispatchNamespaceOutbounds: [Cloudflare.DispatchNamespaceOutbounds],
            domains: [CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References.Domains],
            durableObjects: [Cloudflare.DispatchNamespaceOutbounds],
            queues: [CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References.Queues],
            workers: [Cloudflare.Votes]
        ) {
            self.dispatchNamespaceOutbounds = dispatchNamespaceOutbounds
            self.domains = domains
            self.durableObjects = durableObjects
            self.queues = queues
            self.workers = workers
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subdomain: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var previewUrlSuffix: String?
        public var previewsEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, previewUrlSuffix: String? = nil, previewsEnabled: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.previewUrlSuffix = previewUrlSuffix
            self.previewsEnabled = previewsEnabled
            self.url = url
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
