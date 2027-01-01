public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Allowlist: Allowlist.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse
            func update(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse
            func delete(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
        \.prefixId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionInfraPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountIdPrefixId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/allowlist"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var enabled: Bool
        public var prefix: String

        public init(comment: String, enabled: Bool, prefix: String) {
            self.comment = comment
            self.enabled = enabled
            self.prefix = prefix
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var enabled: Bool?

        public init(comment: String? = nil, enabled: Bool? = nil) {
            self.comment = comment
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: [Cloudflare.AdvancedDdosProtectionNewPrefix]) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixListResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes/bulk"
        HTTP.Body.json([Cloudflare.AdvancedDdosProtectionNewPrefix].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionPrefixListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionPrefixListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
