public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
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

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlQueryZonesCanBeEnabledResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/zones_can_be_enabled/query"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlQueryZonesCanBeEnabledResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlQueryZonesCanBeEnabledResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var zones: [String]?

        public init(zones: [String]? = nil) {
            self.zones = zones
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ZonesCanBeEnabled: ZonesCanBeEnabled.Interface, Sendable {
        public protocol Interface {
            var query: CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query { get }
            func update(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/zones_can_be_enabled"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlApiNoResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlApiNoResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var zones: [Cloudflare.PayPerCrawlDaricZoneCanBeEnabledUpdate]

        public init(zones: [Cloudflare.PayPerCrawlDaricZoneCanBeEnabledUpdate]) {
            self.zones = zones
        }
    }
}

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayPerCrawl: PayPerCrawl.Interface, Sendable {
        public protocol Interface {
            var crawler: CloudflareContracts24.Accounts.PayPerCrawl.Crawler { get }
            var crawlers: CloudflareContracts24.Accounts.PayPerCrawl.Crawlers { get }
            var publisher: CloudflareContracts24.Accounts.PayPerCrawl.Publisher { get }
            var signatureLink: CloudflareContracts24.Accounts.PayPerCrawl.SignatureLink { get }
            var terms: CloudflareContracts24.Accounts.PayPerCrawl.Terms { get }
            var zonesCanBeEnabled: CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResultResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/buyer/configuration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUOperatorConfigurationResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUOperatorConfigurationResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "pay-per-use/buyer/configuration"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pay-per-use/buyer/configuration"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageStats: UsageStats.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorUsageStatsResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/buyer/usage-stats"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUOperatorUsageStatsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUOperatorUsageStatsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var publisherId: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, publisherId: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.since = since
            self.until = until
            self.publisherId = publisherId
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buyer: Buyer.Interface, Sendable {
        public protocol Interface {
            var configuration: CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration { get }
            var usageStats: CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Buyer: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deals: Deals.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts24.Accounts.PayPerUse.Deals.Request.GetAccountIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealsResponse
            func create(accountId: String, _ request: CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse
            func get(accountId: String, dealId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse
            func update(
                accountId: String,
                dealId: String,
                _ request: CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/deals"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.Deals.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUDealsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUDealsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-use/deals"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUDealResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUDealResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.GetAccountIdDealId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/deals"
        \.dealId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUDealResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUDealResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-use/deals"
        \.dealId
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUDealResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUDealResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publisherId: String
        public var labels: [String]?
        public var prices: [Cloudflare.PayPerCrawlPPUAgreementRequest]?

        public init(publisherId: String, labels: [String]? = nil, prices: [Cloudflare.PayPerCrawlPPUAgreementRequest]? = nil) {
            self.publisherId = publisherId
            self.labels = labels
            self.prices = prices
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update.Action

        public init() {
            self.action = .accept
        }

        private init(action: CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update.Action) {
            self.action = action
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accept
    }
}
