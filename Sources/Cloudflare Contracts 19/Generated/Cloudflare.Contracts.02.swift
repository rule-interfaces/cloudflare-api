public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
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

extension CloudflareContracts19.Accounts.Dls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegionalServices: RegionalServices.Interface, Sendable {
        public protocol Interface {
            var prefixBindings: CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Dls.RegionalServices: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Dls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.DlsRegionPublicPaginatedListResponse
            func get(accountId: String, regionId: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsFetchPublicRegionResponse
        }
    }
}

extension CloudflareContracts19.Accounts.Dls.Regions: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Dls.Regions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dls/regions"
        HTTP.Query.form(CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsRegionPublicPaginatedListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsRegionPublicPaginatedListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.Regions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dls/regions"
        \.regionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DlsFetchPublicRegionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DlsFetchPublicRegionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Dls.Regions {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Dls.Regions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var type: CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery.TypeValue?

        public init(cursor: String? = nil, perPage: Int64? = nil, type: CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery.TypeValue? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.type = type
        }
    }
}

extension CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case managed
        case custom
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dls: Dls.Interface, Sendable {
        public protocol Interface {
            var regionalServices: CloudflareContracts19.Accounts.Dls.RegionalServices { get }
            var regions: CloudflareContracts19.Accounts.Dls.Regions { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Dls: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bytime: Bytime.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                dnsFirewallId: String,
                _ query: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
        "dns_analytics/report/bytime"
        HTTP.Query.form(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var dimensions: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var sort: String?
        public var filters: String?
        public var timeDelta: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta?

        public init(
            metrics: String? = nil,
            dimensions: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            sort: String? = nil,
            filters: String? = nil,
            timeDelta: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta? = nil
        ) {
            self.metrics = metrics
            self.dimensions = dimensions
            self.since = since
            self.until = until
            self.limit = limit
            self.sort = sort
            self.filters = filters
            self.timeDelta = timeDelta
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get.Success
        public var result: Cloudflare.DnsAnalyticsReportBytime?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsAnalyticsReportBytime? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get.Success,
            result: Cloudflare.DnsAnalyticsReportBytime?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case auto
        case year
        case quarter
        case month
        case week
        case day
        case hour
        case dekaminute
        case minute
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get.Success {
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

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            var bytime: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime { get }
            func get(
                accountId: String,
                dnsFirewallId: String,
                _ query: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report: HTTP.Interface {}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dns_firewall"
        \.dnsFirewallId
        "dns_analytics/report"
        HTTP.Query.form(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var dimensions: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var sort: String?
        public var filters: String?

        public init(
            metrics: String? = nil,
            dimensions: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            sort: String? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.dimensions = dimensions
            self.since = since
            self.until = until
            self.limit = limit
            self.sort = sort
            self.filters = filters
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get.Success
        public var result: Cloudflare.DnsAnalyticsReport?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsAnalyticsReport? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get.Success,
            result: Cloudflare.DnsAnalyticsReport?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get.Success {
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

extension CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
