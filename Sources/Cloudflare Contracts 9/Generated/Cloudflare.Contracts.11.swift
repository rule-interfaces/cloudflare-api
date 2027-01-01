public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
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

extension CloudflareContracts9.Accounts.Workers.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var automations: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations { get }
            var groups: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups { get }
            var summary: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary { get }
            var occurrences: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List
            func get(accountId: String, issueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get
            func update(
                accountId: String,
                issueId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply
            func notificationRuns(
                accountId: String,
                issueId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.NotificationRuns
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workers/observability/issues/automations", "client/v4/accounts/{}/workers/observability/issues/summary")
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues"
        \.issueId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues"
        \.issueId
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesGroupsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesGroupsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.NotificationRuns: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues"
        \.issueId
        "notification-runs"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.NotificationRuns.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("perPage")
        public var perPage: Int64?
        public var order: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Order?
        @Named("orderBy")
        public var orderBy: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.OrderBy?
        public var search: String?
        public var service: String?
        public var type: String?
        public var status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Status?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Order? = nil,
            orderBy: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.OrderBy? = nil,
            search: String? = nil,
            service: String? = nil,
            type: String? = nil,
            status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.orderBy = orderBy
            self.search = search
            self.service = service
            self.type = type
            self.status = status
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update.Status?
        public var title: String?

        public init(status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update.Status? = nil, title: String? = nil) {
            self.status = status
            self.title = title
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRuns: Hashable, Sendable, JSON.Coded {
        @Named("policyId")
        public var policyId: String?

        public init(policyId: String? = nil) {
            self.policyId = policyId
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.Result45]
        public var resultInfo: Cloudflare.ResultInfo2
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [Cloudflare.Result45], resultInfo: Cloudflare.ResultInfo2) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.Result45],
            resultInfo: Cloudflare.ResultInfo2,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRuns: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case service
        case title
        case type
        case status
        case statusUpdated
        case count
        case firstObserved
        case lastObserved
        case created
        case updated
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case resolved
        case ignored
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var issue: Cloudflare.Result45

        public init(issue: Cloudflare.Result45) {
            self.issue = issue
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "resolved": .resolved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .resolved: "resolved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case resolved
        case ignored
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.InitiatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.TriggerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "occurrence_threshold": .occurrenceThreshold
            case "recurrence_after_inactivity": .recurrenceAfterInactivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .occurrenceThreshold: "occurrence_threshold"
        case .recurrenceAfterInactivity: "recurrence_after_inactivity"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run {
    public enum InitiatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case service
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run {
    public enum TriggerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case occurrenceThreshold
        case recurrenceAfterInactivity
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var id: String
        @Named("initiatedBy")
        public var initiatedBy: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.InitiatedBy
        @Named("issueCount")
        public var issueCount: Double
        @Named("issueId")
        public var issueId: String
        @Named("policyId")
        public var policyId: String
        public var status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Status
        @Named("automationId")
        public var automationId: String?
        @Named("automationName")
        public var automationName: String?
        @Named("automationRevision")
        public var automationRevision: Double?
        @Named("inactivitySeconds")
        public var inactivitySeconds: Double?
        @Named("lastError")
        public var lastError: String?
        public var scope: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Scope?
        @Named("terminalAt")
        public var terminalAt: Double?
        public var threshold: Double?
        @Named("triggerType")
        public var triggerType: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.TriggerType?

        public init(
            created: Double,
            id: String,
            initiatedBy: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.InitiatedBy,
            issueCount: Double,
            issueId: String,
            policyId: String,
            status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Status,
            automationId: String? = nil,
            automationName: String? = nil,
            automationRevision: Double? = nil,
            inactivitySeconds: Double? = nil,
            lastError: String? = nil,
            scope: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.Scope? = nil,
            terminalAt: Double? = nil,
            threshold: Double? = nil,
            triggerType: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run.TriggerType? = nil
        ) {
            self.created = created
            self.id = id
            self.initiatedBy = initiatedBy
            self.issueCount = issueCount
            self.issueId = issueId
            self.policyId = policyId
            self.status = status
            self.automationId = automationId
            self.automationName = automationName
            self.automationRevision = automationRevision
            self.inactivitySeconds = inactivitySeconds
            self.lastError = lastError
            self.scope = scope
            self.terminalAt = terminalAt
            self.threshold = threshold
            self.triggerType = triggerType
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var run: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run

        public init(run: CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns.Result.Run) {
            self.run = run
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
