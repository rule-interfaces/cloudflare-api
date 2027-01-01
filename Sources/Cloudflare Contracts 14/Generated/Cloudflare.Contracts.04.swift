public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogoMatches: LogoMatches.Interface, Sendable {
        public protocol Interface {
            var download: CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogoMatch
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/logo-matches"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Request.ListQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var logoId: [String]?
        public var offset: String?
        public var limit: String?

        public init(logoId: [String]? = nil, offset: String? = nil, limit: String? = nil) {
            self.logoId = logoId
            self.offset = offset
            self.limit = limit
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logos: Logos.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrandProtection.Logos.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrandProtection.Logos.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogo
            func get(accountId: String, logoId: String) async throws(Cloudflare.Failure)
            func delete(accountId: String, logoId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/logos"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/logos"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.Logos.Request.CreateQuery.self)
        HTTP.Body.form(CloudflareContracts14.Accounts.BrandProtection.Logos.Request.Create.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.GetAccountIdLogoId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/logos"
        \.logoId
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "brand-protection/logos"
        \.logoId
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var tag: String?
        public var matchType: String?
        public var threshold: Double?

        public init(tag: String? = nil, matchType: String? = nil, threshold: Double? = nil) {
            self.tag = tag
            self.matchType = matchType
            self.threshold = threshold
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Logos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var image: String?

        public init(image: String? = nil) {
            self.image = image
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiQueryMatch
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.Download: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/matches/download"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Request.GetQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.Download {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var offset: Int64?
        public var limit: Int64?
        public var includeDomainId: Bool?
        public var includeDismissed: Bool?

        public init(id: String? = nil, offset: Int64? = nil, limit: Int64? = nil, includeDomainId: Bool? = nil, includeDismissed: Bool? = nil) {
            self.id = id
            self.offset = offset
            self.limit = limit
            self.includeDomainId = includeDomainId
            self.includeDismissed = includeDismissed
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            var download: CloudflareContracts14.Accounts.BrandProtection.Matches.Download { get }
            func list(accountId: String, _ query: CloudflareContracts14.Accounts.BrandProtection.Matches.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiQueryMatch
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/matches"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.Matches.Request.ListQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.Matches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var offset: Int64?
        public var limit: Int64?
        public var includeDomainId: Bool?
        public var includeDismissed: Bool?

        public init(id: String? = nil, offset: Int64? = nil, limit: Int64? = nil, includeDomainId: Bool? = nil, includeDismissed: Bool? = nil) {
            self.id = id
            self.offset = offset
            self.limit = limit
            self.includeDomainId = includeDomainId
            self.includeDismissed = includeDismissed
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Request.Create) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries/bulk"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Request.Create.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var queries: [[String: JSON]]?

        public init(queries: [[String: JSON]]? = nil) {
            self.queries = queries
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            func dismiss(accountId: String, queryId: Int64, domainId: Int64) async throws(Cloudflare.Failure)
            func undismiss(accountId: String, queryId: Int64, domainId: Int64) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Matches: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Dismiss: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
        \.queryId
        "matches"
        \.domainId
        "dismiss"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Matches.Undismiss: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
        \.queryId
        "matches"
        \.domainId
        "undismiss"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk { get }
            var matches: CloudflareContracts14.Accounts.BrandProtection.Queries.Matches { get }
            func get(accountId: String) async throws(Cloudflare.Failure)
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Create
            ) async throws(Cloudflare.Failure)
            func update(accountId: String, _ request: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Update) async throws(Cloudflare.Failure)
            func delete(accountId: String, _ query: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.DeleteQuery) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.Queries.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Create.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Update.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "brand-protection/queries"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrandProtection.Queries.Request.DeleteQuery.self)
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var tag: String?
        public var scan: Bool?

        public init(id: String? = nil, tag: String? = nil, scan: Bool? = nil) {
            self.id = id
            self.tag = tag
            self.scan = scan
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var maxTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scan: Bool?
        public var stringMatches: [Cloudflare.StringMatches]?
        public var tag: String?

        public init(
            maxTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scan: Bool? = nil,
            stringMatches: [Cloudflare.StringMatches]? = nil,
            tag: String? = nil
        ) {
            self.maxTime = maxTime
            self.minTime = minTime
            self.scan = scan
            self.stringMatches = stringMatches
            self.tag = tag
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var scan: Bool?
        public var stringMatches: [Cloudflare.StringMatches]?
        public var tag: String?

        public init(id: Int64? = nil, scan: Bool? = nil, stringMatches: [Cloudflare.StringMatches]? = nil, tag: String? = nil) {
            self.id = id
            self.scan = scan
            self.stringMatches = stringMatches
            self.tag = tag
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var tag: String?
        public var scan: Bool?

        public init(id: String? = nil, tag: String? = nil, scan: Bool? = nil) {
            self.id = id
            self.tag = tag
            self.scan = scan
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecentSubmissions: RecentSubmissions.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.RecentSubmissions: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.RecentSubmissions.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/recent-submissions"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refute: Refute.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Refute: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Refute.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/refute"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScanLogo: ScanLogo.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.ScanLogo: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.ScanLogo.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/scan-logo"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScanPage: ScanPage.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.ScanPage: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.ScanPage.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/scan-page"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Search: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Search.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/search"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubmissionInfo: SubmissionInfo.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.SubmissionInfo: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.SubmissionInfo.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/submission-info"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submit: Submit.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiURLSubmit
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Submit: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Submit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "brand-protection/submit"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TotalQueries: TotalQueries.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.TotalQueries: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.TotalQueries.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/total-queries"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackedDomains: TrackedDomains.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.TrackedDomains: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.TrackedDomains.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/tracked-domains"
    }
}
