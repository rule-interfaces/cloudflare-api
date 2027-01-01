public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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

extension CloudflareContracts23.Accounts.Observability.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts23.Accounts.Observability.Agents.Sessions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/agents/sessions"
        HTTP.Query.form(CloudflareContracts23.Accounts.Observability.Agents.Sessions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var service: String?
        public var agent: String?
        public var from: Int64?
        public var to: Int64?
        public var perPage: Int64?
        public var cursor: String?

        public init(service: String? = nil, agent: String? = nil, from: Int64? = nil, to: Int64? = nil, perPage: Int64? = nil, cursor: String? = nil) {
            self.service = service
            self.agent = agent
            self.from = from
            self.to = to
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.WorkersObservabilityAgentSession]
        public var resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo
        public let success: CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: [Cloudflare.WorkersObservabilityAgentSession], resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityAgentSession],
            resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo,
            success: CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List.Success {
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

extension CloudflareContracts23.Accounts.Observability.Agents.Sessions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                traceId: String,
                _ query: CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/agents/traces"
        \.traceId
        "events"
        HTTP.Query.form(CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var to: Int64?
        public var perPage: Int64?
        public var cursor: String?

        public init(from: Int64? = nil, to: Int64? = nil, perPage: Int64? = nil, cursor: String? = nil) {
            self.from = from
            self.to = to
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.WorkersObservabilityTelemetryEvent]
        public var resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo
        public let success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List.Success

        public init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityTelemetryEvent],
            resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo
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
            result: [Cloudflare.WorkersObservabilityTelemetryEvent],
            resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo,
            success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List.Success {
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

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Events.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
