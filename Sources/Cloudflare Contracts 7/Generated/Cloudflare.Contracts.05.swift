public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse
            func update(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: String?
        public var direction: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, order: String? = nil, direction: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String
        public var mode: String
        public var name: String
        public var rateSensitivity: String
        public var scope: String
        public var mitigationType: String?

        public init(burstSensitivity: String, mode: String, name: String, rateSensitivity: String, scope: String, mitigationType: String? = nil) {
            self.burstSensitivity = burstSensitivity
            self.mode = mode
            self.name = name
            self.rateSensitivity = rateSensitivity
            self.scope = scope
            self.mitigationType = mitigationType
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String?
        public var mitigationType: String?
        public var mode: String?
        public var rateSensitivity: String?

        public init(burstSensitivity: String? = nil, mitigationType: String? = nil, mode: String? = nil, rateSensitivity: String? = nil) {
            self.burstSensitivity = burstSensitivity
            self.mitigationType = mitigationType
            self.mode = mode
            self.rateSensitivity = rateSensitivity
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SynProtection: SynProtection.Interface, Sendable {
        public protocol Interface {
            var filters: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters { get }
            var rules: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection: HTTP.Interface {}
