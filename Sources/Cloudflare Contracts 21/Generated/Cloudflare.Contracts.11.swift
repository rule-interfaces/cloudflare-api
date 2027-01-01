public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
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

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackSurfaceReport: AttackSurfaceReport.Interface, Sendable {
        public protocol Interface {
            var issueTypes: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes { get }
            var issues: CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.AttackSurfaceReport: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Dns.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelComponentsSchemasSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Dns: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Dns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/dns"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Dns.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Dns {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Dns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startEndParams: Cloudflare.IntelStartEndParamsForm?
        public var ipv4: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(startEndParams: Cloudflare.IntelStartEndParamsForm? = nil, ipv4: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.startEndParams = startEndParams
            self.ipv4 = ipv4
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Domain {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Domain.Bulk.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelCollectionResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Domain.Bulk: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Domain.Bulk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/domain/bulk"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Domain.Bulk.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Domain.Bulk {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Domain.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: [String]?
        public var includeRanking: Bool?
        public var skipDns: Bool?
        public var skipRanking: Bool?

        public init(domain: [String]? = nil, includeRanking: Bool? = nil, skipDns: Bool? = nil, skipRanking: Bool? = nil) {
            self.domain = domain
            self.includeRanking = includeRanking
            self.skipDns = skipDns
            self.skipRanking = skipRanking
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domain: Domain.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts21.Accounts.Intel.Domain.Bulk { get }
            func get(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Domain.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelSingleResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Domain: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Domain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/domain"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Domain.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Domain {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Domain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?
        public var skipDns: Bool?
        public var skipRanking: Bool?

        public init(domain: String? = nil, skipDns: Bool? = nil, skipRanking: Bool? = nil) {
            self.domain = domain
            self.skipDns = skipDns
            self.skipRanking = skipRanking
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainHistory: DomainHistory.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.DomainHistory.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.DomainHistory: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.DomainHistory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/domain-history"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.DomainHistory.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.DomainHistory {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.DomainHistory.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?

        public init(domain: String? = nil) {
            self.domain = domain
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionsResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds/permissions/add"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsPermissionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsPermissionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var accountTag: String?
        public var feedId: Int64?

        public init(accountTag: String? = nil, feedId: Int64? = nil) {
            self.accountTag = accountTag
            self.feedId = feedId
        }
    }
}
