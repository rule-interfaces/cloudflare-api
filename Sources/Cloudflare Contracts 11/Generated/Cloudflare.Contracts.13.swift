public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PolicyDrafts: PolicyDrafts.Interface, Sendable {
        public protocol Interface {
            var commit: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit { get }
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigListPoliciesReply
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func delete(accountId: String, gatewayId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func replace(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeletePolicyReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigListPoliciesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigListPoliciesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreatePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreatePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.DeleteAccountIdGatewayIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policy_drafts"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigDeletePolicyReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigDeletePolicyReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Action
        public var actor: String
        public var condition: String
        public var enabled: Bool
        public var name: String
        public var resource: Cloudflare.Resource4

        public init(action: Cloudflare.Action, actor: String, condition: String, enabled: Bool, name: String, resource: Cloudflare.Resource4) {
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
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdGatewayId: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Result
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Success

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Result,
            success: CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
