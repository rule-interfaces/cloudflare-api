public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                gatewayId: String,
                id: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        \.id
        "usage"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Success

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result,
            success: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageByDimension: Hashable, Sendable, JSON.Coded {
        public var cost: Double
        public var requests: Int64
        public var value: String

        public init(cost: Double, requests: Int64, value: String) {
            self.cost = cost
            self.requests = requests
            self.value = value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totalCost: Double
        public var totalRequests: Int64
        public var usageByDimension: [String: [CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result.UsageByDimension]]

        public init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totalCost: Double,
            totalRequests: Int64,
            usageByDimension: [String: [CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get.Result.UsageByDimension]]
        ) {
            self.end = end
            self.start = start
            self.totalCost = totalCost
            self.totalRequests = totalRequests
            self.usageByDimension = usageByDimension
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var simulate: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate { get }
            var usage: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Usage { get }
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigListPoliciesReply
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func update(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeletePolicyReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigListPoliciesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigListPoliciesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeletePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeletePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Action
        public var actor: String
        public var condition: String
        public var name: String
        public var resource: Cloudflare.Resource4
        public var enabled: Bool?

        public init(action: Cloudflare.Action, actor: String, condition: String, name: String, resource: Cloudflare.Resource4, enabled: Bool? = nil) {
            self.action = action
            self.actor = actor
            self.condition = condition
            self.name = name
            self.resource = resource
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Action?
        public var actor: String?
        public var condition: String?
        public var enabled: Bool?
        public var name: String?
        public var resource: Cloudflare.Resource4?

        public init(action: Cloudflare.Action? = nil, actor: String? = nil, condition: String? = nil, enabled: Bool? = nil, name: String? = nil, resource: Cloudflare.Resource4? = nil) {
            self.action = action
            self.actor = actor
            self.condition = condition
            self.enabled = enabled
            self.name = name
            self.resource = resource
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commit: Commit.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts/commit"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Success

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result,
            success: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var message: String

        public init(id: String, message: String) {
            self.id = id
            self.message = message
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var committed: [Cloudflare.Result17]
        public var failed: [CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result.Failed]

        public init(committed: [Cloudflare.Result17], failed: [CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create.Result.Failed]) {
            self.committed = committed
            self.failed = failed
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
