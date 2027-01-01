public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts22.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var audit: CloudflareContracts22.Accounts.Logs.Audit { get }
            var control: CloudflareContracts22.Accounts.Logs.Control { get }
            var explorer: CloudflareContracts22.Accounts.Logs.Explorer { get }
            var list: CloudflareContracts22.Accounts.Logs.List { get }
            var retrieve: CloudflareContracts22.Accounts.Logs.Retrieve { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logs: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans.Report: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/repos"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "scans"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "report"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            var report: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans.Report { get }
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var scans: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Scans { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse
            func create(
                accountId: String,
                _ headers: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders,
                _ request: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse>
            func get(
                accountId: String,
                repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse
            func token(accountId: String, repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/repos"
        HTTP.Query.form(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/repos"
        HTTP.Header.record(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse.Codec>>, Cloudflare.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/repos"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/repos"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var workerScriptName: String?

        public init(name: String, workerScriptName: String? = nil) {
            self.name = name
            self.workerScriptName = workerScriptName
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var scanLimit: Int64?
        public var scanCursor: String?

        public init(scanLimit: Int64? = nil, scanCursor: String? = nil) {
            self.scanLimit = scanLimit
            self.scanCursor = scanCursor
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Report: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/scans"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "report"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
