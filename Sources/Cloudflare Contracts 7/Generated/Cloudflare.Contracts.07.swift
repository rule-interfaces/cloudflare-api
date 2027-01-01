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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse
            func update(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String
        public var mode: String
        public var name: String
        public var rateSensitivity: String
        public var scope: String

        public init(burstSensitivity: String, mode: String, name: String, rateSensitivity: String, scope: String) {
            self.burstSensitivity = burstSensitivity
            self.mode = mode
            self.name = name
            self.rateSensitivity = rateSensitivity
            self.scope = scope
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String?
        public var mode: String?
        public var rateSensitivity: String?

        public init(burstSensitivity: String? = nil, mode: String? = nil, rateSensitivity: String? = nil) {
            self.burstSensitivity = burstSensitivity
            self.mode = mode
            self.rateSensitivity = rateSensitivity
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TcpFlowProtection: TcpFlowProtection.Interface, Sendable {
        public protocol Interface {
            var filters: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters { get }
            var rules: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TcpProtectionStatus: TcpProtectionStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionProtectionStatusResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionProtectionStatusResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_protection_status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_protection_status"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var allowlist: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist { get }
            var prefixes: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes { get }
            var synProtection: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection { get }
            var tcpFlowProtection: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection { get }
            var tcpProtectionStatus: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs: HTTP.Interface {}
