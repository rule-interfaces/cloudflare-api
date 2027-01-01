public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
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

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            var report: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Report { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse
            func create(
                accountId: String,
                _ headers: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.CreateHeaders,
                _ request: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse
            func get(accountId: String, scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans: HTTP.Interface {}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/scans"
        HTTP.Query.form(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/scans"
        HTTP.Header.record(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "managed-defense/vulnerability-discovery/scans"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var status: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status?
        public var repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            status: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status? = nil,
            repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.status = status
            self.repo = repo
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var repos: [CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create.Repos]
        public var telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow?

        public init(
            repos: [CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create.Repos],
            telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow? = nil
        ) {
            self.repos = repos
            self.telemetryWindow = telemetryWindow
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.Choice {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.List {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.List.fields), node) {
                    return .list(value)
                }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case requested
        case accepted
        case running
        case completed
        case failed
        case rejected
        case cancelled
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case requested
        case accepted
        case running
        case completed
        case failed
        case rejected
        case cancelled
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.Choice)
        case list([CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status.List])
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repos: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var branch: String?
        public var hosts: [String]?

        public init(name: String, branch: String? = nil, hosts: [String]? = nil) {
            self.name = name
            self.branch = branch
            self.hosts = hosts
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VulnerabilityDiscovery: VulnerabilityDiscovery.Interface, Sendable {
        public protocol Interface {
            var repos: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos { get }
            var scans: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans { get }
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery: HTTP.Interface {}

extension CloudflareContracts22.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagedDefense: ManagedDefense.Interface, Sendable {
        public protocol Interface {
            var vulnerabilityDiscovery: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery { get }
        }
    }
}

extension CloudflareContracts22.Accounts.ManagedDefense: HTTP.Interface {}
