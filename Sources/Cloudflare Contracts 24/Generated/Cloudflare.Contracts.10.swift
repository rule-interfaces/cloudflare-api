public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnabledPublishers: EnabledPublishers.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlEnabledPublishersResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/enabled-publishers"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlEnabledPublishersResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlEnabledPublishersResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherBalanceResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publisher/balance"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherBalanceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherBalanceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var billable: Bool?
        public var perPage: Int64?
        public var cursor: String?

        public init(billable: Bool? = nil, perPage: Int64? = nil, cursor: String? = nil) {
            self.billable = billable
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherConfigurationResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Configuration: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publisher/configuration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherConfigurationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherConfigurationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SuggestedPricing: SuggestedPricing.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publisher/suggested-pricing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publisher/suggested-pricing"
        HTTP.Body.json(CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var prices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]

        public init(prices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]) {
            self.prices = prices
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageStats: UsageStats.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherUsageStatsResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publisher/usage-stats"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherUsageStatsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherUsageStatsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var buyerId: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, buyerId: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.since = since
            self.until = until
            self.buyerId = buyerId
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publisher: Publisher.Interface, Sendable {
        public protocol Interface {
            var balance: CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance { get }
            var configuration: CloudflareContracts24.Accounts.PayPerUse.Publisher.Configuration { get }
            var suggestedPricing: CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing { get }
            var usageStats: CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publisher: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publishers: Publishers.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerUse.Publishers.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherCatalogResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publishers: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.Publishers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-use/publishers"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerUse.Publishers.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlPPUPublisherCatalogResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlPPUPublisherCatalogResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.Publishers {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerUse.Publishers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageReports: UsageReports.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: [Byte]) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.PayPerCrawlUsageReportCreatedResponse>
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerUse.UsageReports: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerUse.UsageReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-use/usage-reports"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "jsonl"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Cloudflare.PayPerCrawlUsageReportCreatedResponse.Codec>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Cloudflare.PayPerCrawlUsageReportCreatedResponse.coder)), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
