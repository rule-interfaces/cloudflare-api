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
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
            func get(accountId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func update(
                accountId: String,
                filterId: String,
                _ request: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse
            func delete(accountId: String, filterId: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
        \.filterId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountIdFilterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/advanced_tcp_protection/configs/tcp_flow_protection/filters"
        \.filterId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AdvancedDdosProtectionApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AdvancedDdosProtectionApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request {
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

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request {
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
