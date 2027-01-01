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

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse
            func update(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountIdRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_dns_protection/configs/dns_protection/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String
        public var mode: String
        public var name: String
        public var profileSensitivity: String
        public var rateSensitivity: String
        public var scope: String
        public var blockAnyQueries: Bool?

        public init(burstSensitivity: String, mode: String, name: String, profileSensitivity: String, rateSensitivity: String, scope: String, blockAnyQueries: Bool? = nil) {
            self.burstSensitivity = burstSensitivity
            self.mode = mode
            self.name = name
            self.profileSensitivity = profileSensitivity
            self.rateSensitivity = rateSensitivity
            self.scope = scope
            self.blockAnyQueries = blockAnyQueries
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var blockAnyQueries: Bool?
        public var burstSensitivity: String?
        public var mode: String?
        public var profileSensitivity: String?
        public var rateSensitivity: String?

        public init(blockAnyQueries: Bool? = nil, burstSensitivity: String? = nil, mode: String? = nil, profileSensitivity: String? = nil, rateSensitivity: String? = nil) {
            self.blockAnyQueries = blockAnyQueries
            self.burstSensitivity = burstSensitivity
            self.mode = mode
            self.profileSensitivity = profileSensitivity
            self.rateSensitivity = rateSensitivity
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsProtection: DnsProtection.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var dnsProtection: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdvancedDnsProtection: AdvancedDnsProtection.Interface, Sendable {
        public protocol Interface {
            var configs: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection: HTTP.Interface {}
