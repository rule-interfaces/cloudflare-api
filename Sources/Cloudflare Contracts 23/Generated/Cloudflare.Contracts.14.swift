public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_8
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
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            var events: CloudflareContracts23.Accounts.Observability.Agents.Traces.Events { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts23.Accounts.Observability.Agents.Traces.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List
            func get(
                accountId: String,
                traceId: String,
                _ query: CloudflareContracts23.Accounts.Observability.Agents.Traces.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/agents/traces"
        HTTP.Query.form(CloudflareContracts23.Accounts.Observability.Agents.Traces.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/agents/traces"
        \.traceId
        HTTP.Query.form(CloudflareContracts23.Accounts.Observability.Agents.Traces.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var service: String?
        public var agent: String?
        public var conversationId: String?
        public var from: Int64?
        public var to: Int64?
        public var perPage: Int64?
        public var cursor: String?

        public init(service: String? = nil, agent: String? = nil, conversationId: String? = nil, from: Int64? = nil, to: Int64? = nil, perPage: Int64? = nil, cursor: String? = nil) {
            self.service = service
            self.agent = agent
            self.conversationId = conversationId
            self.from = from
            self.to = to
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var to: Int64?

        public init(from: Int64? = nil, to: Int64? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: [Cloudflare.WorkersObservabilityAgentTraceSummary]
        public var resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo
        public let success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List.Success

        public init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: [Cloudflare.WorkersObservabilityAgentTraceSummary],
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
            result: [Cloudflare.WorkersObservabilityAgentTraceSummary],
            resultInfo: Cloudflare.WorkersObservabilityAgentResultInfo,
            success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.WorkersObservabilityAgentTraceSummary
        public var resultInfo: Cloudflare.WorkersObservabilityAgentWindowInfo
        public let success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get.Success

        public init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: Cloudflare.WorkersObservabilityAgentTraceSummary,
            resultInfo: Cloudflare.WorkersObservabilityAgentWindowInfo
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
            result: Cloudflare.WorkersObservabilityAgentTraceSummary,
            resultInfo: Cloudflare.WorkersObservabilityAgentWindowInfo,
            success: CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List.Success {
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

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get.Success {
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

extension CloudflareContracts23.Accounts.Observability.Agents.Traces.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts23.Accounts.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var sessions: CloudflareContracts23.Accounts.Observability.Agents.Sessions { get }
            var traces: CloudflareContracts23.Accounts.Observability.Agents.Traces { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Agents: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, dataset: String) async throws(Cloudflare.Failure) -> Cloudflare.ObservabilityConfigDatasetsGetReply
            func replace(
                accountId: String,
                dataset: String,
                _ request: CloudflareContracts23.Accounts.Observability.Config.Datasets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ObservabilityConfigDatasetsGetReply
            func delete(accountId: String, dataset: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "observability/config/datasets"
        \.dataset
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservabilityConfigDatasetsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservabilityConfigDatasetsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "observability/config/datasets"
        \.dataset
        HTTP.Body.json(CloudflareContracts23.Accounts.Observability.Config.Datasets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ObservabilityConfigDatasetsGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ObservabilityConfigDatasetsGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "observability/config/datasets"
        \.dataset
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var sendTo: [Cloudflare.SendTo]
        public var config: Cloudflare.Config5?
        public var headSamplingRate: Double?
        public var overrides: [Cloudflare.Overrides]?

        public init(enabled: Bool, sendTo: [Cloudflare.SendTo], config: Cloudflare.Config5? = nil, headSamplingRate: Double? = nil, overrides: [Cloudflare.Overrides]? = nil) {
            self.enabled = enabled
            self.sendTo = sendTo
            self.config = config
            self.headSamplingRate = headSamplingRate
            self.overrides = overrides
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public let success: CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], success: CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete.Success {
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

extension CloudflareContracts23.Accounts.Observability.Config.Datasets.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
