public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply
            func get(accountId: String, automationId: String) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply
            func replace(
                accountId: String,
                automationId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply
            func delete(accountId: String, automationId: String) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/automations"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/automations"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesAutomationsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesAutomationsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.GetAccountIdAutomationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/automations"
        \.automationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesAutomationsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesAutomationsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/automations"
        \.automationId
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesAutomationsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesAutomationsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/automations"
        \.automationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesAutomationsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesAutomationsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var service: String?

        public init(service: String? = nil) {
            self.service = service
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("policyId")
        public var policyId: String
        @Named("afterInactivitySeconds")
        public var afterInactivitySeconds: Int64?
        @Named("afterOccurrences")
        public var afterOccurrences: Int64?
        public var enabled: Bool?
        public var name: String?
        public var service: String?

        public init(policyId: String, afterInactivitySeconds: Int64? = nil, afterOccurrences: Int64? = nil, enabled: Bool? = nil, name: String? = nil, service: String? = nil) {
            self.policyId = policyId
            self.afterInactivitySeconds = afterInactivitySeconds
            self.afterOccurrences = afterOccurrences
            self.enabled = enabled
            self.name = name
            self.service = service
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("policyId")
        public var policyId: String
        @Named("afterInactivitySeconds")
        public var afterInactivitySeconds: Int64?
        @Named("afterOccurrences")
        public var afterOccurrences: Int64?
        public var enabled: Bool?
        public var name: String?
        public var service: String?

        public init(policyId: String, afterInactivitySeconds: Int64? = nil, afterOccurrences: Int64? = nil, enabled: Bool? = nil, name: String? = nil, service: String? = nil) {
            self.policyId = policyId
            self.afterInactivitySeconds = afterInactivitySeconds
            self.afterOccurrences = afterOccurrences
            self.enabled = enabled
            self.name = name
            self.service = service
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Result
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Result,
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var automations: [Cloudflare.Automations]

        public init(automations: [Cloudflare.Automations]) {
            self.automations = automations
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                groupId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply
            func delete(accountId: String, groupId: String, issueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/groups"
        \.groupId
        "members"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IssuesGroupsCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IssuesGroupsCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/observability/issues/groups"
        \.groupId
        "members"
        \.issueId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [String]

        public init(issueIds: [String]) {
            self.issueIds = issueIds
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public let success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Success
        public var result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result?

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            success: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Success,
            result: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result.Status {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case resolved
        case ignored
        case other(String)
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Success {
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

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var created: Double
        @Named("firstObserved")
        public var firstObserved: Double
        public var id: String
        @Named("lastObserved")
        public var lastObserved: Double
        public var service: String
        public var status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result.Status
        @Named("statusUpdated")
        public var statusUpdated: Double
        public var title: String
        public var updated: Double
        public var fingerprint: String?
        public var members: [Cloudflare.Members2]?
        public var type: String?

        public init(
            count: Int64,
            created: Double,
            firstObserved: Double,
            id: String,
            lastObserved: Double,
            service: String,
            status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete.Result.Status,
            statusUpdated: Double,
            title: String,
            updated: Double,
            fingerprint: String? = nil,
            members: [Cloudflare.Members2]? = nil,
            type: String? = nil
        ) {
            self.count = count
            self.created = created
            self.firstObserved = firstObserved
            self.id = id
            self.lastObserved = lastObserved
            self.service = service
            self.status = status
            self.statusUpdated = statusUpdated
            self.title = title
            self.updated = updated
            self.fingerprint = fingerprint
            self.members = members
            self.type = type
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
