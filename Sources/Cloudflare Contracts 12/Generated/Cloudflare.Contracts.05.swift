public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                namespace: String,
                id: String,
                jobId: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobLogsReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "jobs"
        \.jobId
        "logs"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceListJobLogsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceListJobLogsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.Request {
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var logs: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs { get }
            func list(
                accountId: String,
                namespace: String,
                id: String,
                _ query: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobsReply
            func create(
                accountId: String,
                namespace: String,
                id: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply
            func get(accountId: String, namespace: String, id: String, jobId: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply
            func update(
                accountId: String,
                namespace: String,
                id: String,
                jobId: String,
                _ request: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceCreateJobReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "jobs"
        HTTP.Query.form(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceListJobsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceListJobsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "jobs"
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceCreateJobReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceCreateJobReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceCreateJobReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceCreateJobReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "jobs"
        \.jobId
        HTTP.Body.json(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceCreateJobReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceCreateJobReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request {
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

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update.Action

        public init() {
            self.action = .cancel
        }

        private init(action: CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update.Action) {
            self.action = action
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Request.Update {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, namespace: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchStatsReply
        }
    }
}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Stats: HTTP.Interface {}

extension CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-search/namespaces"
        \.namespace
        "instances"
        \.id
        "stats"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchStatsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchStatsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
