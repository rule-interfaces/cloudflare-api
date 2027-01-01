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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prefixes: Prefixes.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse
            func update(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse
            func delete(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionPrefixListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionPrefixListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
        \.prefixId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionPrefixResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionPrefixResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountIdPrefixId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/prefixes"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var excluded: Bool
        public var prefix: String

        public init(comment: String, excluded: Bool, prefix: String) {
            self.comment = comment
            self.excluded = excluded
            self.prefix = prefix
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var excluded: Bool?

        public init(comment: String? = nil, excluded: Bool? = nil) {
            self.comment = comment
            self.excluded = excluded
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func update(
                accountId: String,
                filterId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func delete(accountId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
        \.filterId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountIdFilterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/syn_protection/filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: String?
        public var direction: String?

        public init(mode: String? = nil, page: Int64? = nil, perPage: Int64? = nil, order: String? = nil, direction: String? = nil) {
            self.mode = mode
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var mode: String

        public init(expression: String, mode: String) {
            self.expression = expression
            self.mode = mode
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var mode: String?

        public init(expression: String? = nil, mode: String? = nil) {
            self.expression = expression
            self.mode = mode
        }
    }
}
