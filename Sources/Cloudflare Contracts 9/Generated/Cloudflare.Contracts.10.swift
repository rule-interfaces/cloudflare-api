public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var members: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply
            func delete(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/groups"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesGroupsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesGroupsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [String]
        public var title: String

        public init(issueIds: [String], title: String) {
            self.issueIds = issueIds
            self.title = title
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result.Deleted {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let deleted: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result.Deleted

        public init() {
            self.deleted = .`true`
        }

        private init(deleted: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete.Result.Deleted) {
            self.deleted = deleted
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/summary"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var service: String?

        public init(service: String? = nil) {
            self.service = service
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("activeIssues")
        public var activeIssues: Double
        @Named("activeOccurrences")
        public var activeOccurrences: Double
        @Named("resolvedIssues")
        public var resolvedIssues: Double
        @Named("lastIssue")
        public var lastIssue: Double?

        public init(activeIssues: Double, activeOccurrences: Double, resolvedIssues: Double, lastIssue: Double? = nil) {
            self.activeIssues = activeIssues
            self.activeOccurrences = activeOccurrences
            self.resolvedIssues = resolvedIssues
            self.lastIssue = lastIssue
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Occurrences: Occurrences.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                issueId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workers/observability/issues/automations/{}")
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues"
        \.issueId
        "occurrences"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.WorkersObservabilityIssueOccurrence]
        public var resultInfo: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.ResultInfo
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.Success

        public init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityIssueOccurrence],
            resultInfo: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityIssueOccurrence],
            resultInfo: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.ResultInfo,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursors: Cloudflare.Cursors
        public var perPage: Int64

        public init(count: Int64, cursors: Cloudflare.Cursors, perPage: Int64) {
            self.count = count
            self.cursors = cursors
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
