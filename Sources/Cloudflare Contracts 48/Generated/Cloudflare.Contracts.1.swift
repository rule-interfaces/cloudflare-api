public import Cloudflare_Contracts_10
public import Cloudflare_Contracts_11
public import Cloudflare_Contracts_12
public import Cloudflare_Contracts_13
public import Cloudflare_Contracts_14
public import Cloudflare_Contracts_15
public import Cloudflare_Contracts_16
public import Cloudflare_Contracts_17
public import Cloudflare_Contracts_18
public import Cloudflare_Contracts_19
public import Cloudflare_Contracts_20
public import Cloudflare_Contracts_21
public import Cloudflare_Contracts_22
public import Cloudflare_Contracts_23
public import Cloudflare_Contracts_24
public import Cloudflare_Contracts_25
public import Cloudflare_Contracts_26
public import Cloudflare_Contracts_27
public import Cloudflare_Contracts_28
public import Cloudflare_Contracts_29
public import Cloudflare_Contracts_30
public import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts48 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var abuseReports: CloudflareContracts10.Accounts.AbuseReports { get }
            var access: CloudflareContracts47.Accounts.Access { get }
            var addressing: CloudflareContracts11.Accounts.Addressing { get }
            var agentMemory: CloudflareContracts11.Accounts.AgentMemory { get }
            var aiGateway: CloudflareContracts11.Accounts.AiGateway { get }
            var aiSearch: CloudflareContracts12.Accounts.AiSearch { get }
            var ai: CloudflareContracts12.Accounts.Ai { get }
            var alerting: CloudflareContracts13.Accounts.Alerting { get }
            var analytics: CloudflareContracts13.Accounts.Analytics { get }
            var analyticsEngine: CloudflareContracts13.Accounts.AnalyticsEngine { get }
            var argo: CloudflareContracts13.Accounts.Argo { get }
            var artifacts: CloudflareContracts13.Accounts.Artifacts { get }
            var auditLogs: CloudflareContracts13.Accounts.AuditLogs { get }
            var autorag: CloudflareContracts13.Accounts.Autorag { get }
            var basinCatalog: CloudflareContracts13.Accounts.BasinCatalog { get }
            var billableUsage: CloudflareContracts13.Accounts.BillableUsage { get }
            var billable: CloudflareContracts13.Accounts.Billable { get }
            var billing: CloudflareContracts14.Accounts.Billing { get }
            var botnetFeed: CloudflareContracts14.Accounts.BotnetFeed { get }
            var brandProtection: CloudflareContracts14.Accounts.BrandProtection { get }
            var browserExtension: CloudflareContracts14.Accounts.BrowserExtension { get }
            var browserIsolation: CloudflareContracts14.Accounts.BrowserIsolation { get }
            var browserRendering: CloudflareContracts14.Accounts.BrowserRendering { get }
            var browserRun: CloudflareContracts15.Accounts.BrowserRun { get }
            var browser: CloudflareContracts15.Accounts.Browser { get }
            var builds: CloudflareContracts15.Accounts.Builds { get }
            var bulk: CloudflareContracts15.Accounts.Bulk { get }
            var calls: CloudflareContracts16.Accounts.Calls { get }
            var cfdTunnel: CloudflareContracts16.Accounts.CfdTunnel { get }
            var challenges: CloudflareContracts16.Accounts.Challenges { get }
            var cloudforceOne: CloudflareContracts47.Accounts.CloudforceOne { get }
            var cni: CloudflareContracts16.Accounts.Cni { get }
            var connectivity: CloudflareContracts16.Accounts.Connectivity { get }
            var containers: CloudflareContracts16.Accounts.Containers { get }
            var customCsrs: CloudflareContracts16.Accounts.CustomCsrs { get }
            var customNs: CloudflareContracts16.Accounts.CustomNs { get }
            var customPages: CloudflareContracts16.Accounts.CustomPages { get }
            var cws: CloudflareContracts17.Accounts.Cws { get }
            var d1: CloudflareContracts17.Accounts.D1 { get }
            var dataSecurity: CloudflareContracts17.Accounts.DataSecurity { get }
            var devices: CloudflareContracts18.Accounts.Devices { get }
            var dex: CloudflareContracts18.Accounts.Dex { get }
            var diagnostics: CloudflareContracts19.Accounts.Diagnostics { get }
            var dlp: CloudflareContracts47.Accounts.Dlp { get }
            var dls: CloudflareContracts19.Accounts.Dls { get }
            var dnsFirewall: CloudflareContracts19.Accounts.DnsFirewall { get }
            var dnsRecords: CloudflareContracts19.Accounts.DnsRecords { get }
            var dnsSettings: CloudflareContracts19.Accounts.DnsSettings { get }
            var emailSecurity: CloudflareContracts47.Accounts.EmailSecurity { get }
            var email: CloudflareContracts19.Accounts.Email { get }
            var entitlements: CloudflareContracts19.Accounts.Entitlements { get }
            var eventNotifications: CloudflareContracts19.Accounts.EventNotifications { get }
            var eventSubscriptions: CloudflareContracts19.Accounts.EventSubscriptions { get }
            var fieldExtractors: CloudflareContracts19.Accounts.FieldExtractors { get }
            var firewall: CloudflareContracts19.Accounts.Firewall { get }
            var flagship: CloudflareContracts19.Accounts.Flagship { get }
            var gateway: CloudflareContracts20.Accounts.Gateway { get }
            var hyperdrive: CloudflareContracts20.Accounts.Hyperdrive { get }
            var iam: CloudflareContracts20.Accounts.Iam { get }
            var images: CloudflareContracts21.Accounts.Images { get }
            var infrastructure: CloudflareContracts21.Accounts.Infrastructure { get }
            var intel: CloudflareContracts21.Accounts.Intel { get }
            var invoices: CloudflareContracts21.Accounts.Invoices { get }
            var k2: CloudflareContracts21.Accounts.K2 { get }
            var loadBalancers: CloudflareContracts22.Accounts.LoadBalancers { get }
            var logpush: CloudflareContracts22.Accounts.Logpush { get }
            var logs: CloudflareContracts22.Accounts.Logs { get }
            var magic: CloudflareContracts47.Accounts.Magic { get }
            var managedDefense: CloudflareContracts22.Accounts.ManagedDefense { get }
            var media: CloudflareContracts23.Accounts.Media { get }
            var members: CloudflareContracts23.Accounts.Members { get }
            var mnm: CloudflareContracts23.Accounts.Mnm { get }
            var monetization: CloudflareContracts23.Accounts.Monetization { get }
            var moq: CloudflareContracts23.Accounts.Moq { get }
            var mtlsCertificates: CloudflareContracts23.Accounts.MtlsCertificates { get }
            var networkquality: CloudflareContracts23.Accounts.Networkquality { get }
            var oauthClients: CloudflareContracts23.Accounts.OauthClients { get }
            var observability: CloudflareContracts23.Accounts.Observability { get }
            var one: CloudflareContracts24.Accounts.One { get }
            var organizations: CloudflareContracts24.Accounts.Organizations { get }
            var pages: CloudflareContracts24.Accounts.Pages { get }
            var payPerCrawl: CloudflareContracts24.Accounts.PayPerCrawl { get }
            var payPerUse: CloudflareContracts24.Accounts.PayPerUse { get }
            var paymentMethods: CloudflareContracts24.Accounts.PaymentMethods { get }
            var pcaps: CloudflareContracts24.Accounts.Pcaps { get }
            var pipelines: CloudflareContracts24.Accounts.Pipelines { get }
            var profile: CloudflareContracts25.Accounts.Profile { get }
            var queues: CloudflareContracts25.Accounts.Queues { get }
            var r2Catalog: CloudflareContracts25.Accounts.R2Catalog { get }
            var r2: CloudflareContracts25.Accounts.R2 { get }
            var realtime: CloudflareContracts47.Accounts.Realtime { get }
            var receipts: CloudflareContracts25.Accounts.Receipts { get }
            var registrarSandbox: CloudflareContracts26.Accounts.RegistrarSandbox { get }
            var registrar: CloudflareContracts26.Accounts.Registrar { get }
            var reporting: CloudflareContracts26.Accounts.Reporting { get }
            var requestTracer: CloudflareContracts26.Accounts.RequestTracer { get }
            var resourceLibrary: CloudflareContracts26.Accounts.ResourceLibrary { get }
            var roles: CloudflareContracts26.Accounts.Roles { get }
            var rules: CloudflareContracts26.Accounts.Rules { get }
            var rulesets: CloudflareContracts26.Accounts.Rulesets { get }
            var rum: CloudflareContracts27.Accounts.Rum { get }
            var scim: CloudflareContracts27.Accounts.Scim { get }
            var secondaryDns: CloudflareContracts27.Accounts.SecondaryDns { get }
            var secretsStore: CloudflareContracts27.Accounts.SecretsStore { get }
            var securityCenter: CloudflareContracts27.Accounts.SecurityCenter { get }
            var settings: CloudflareContracts27.Accounts.Settings { get }
            var shares: CloudflareContracts27.Accounts.Shares { get }
            var slurper: CloudflareContracts28.Accounts.Slurper { get }
            var ssoConnectors: CloudflareContracts28.Accounts.SsoConnectors { get }
            var storage: CloudflareContracts28.Accounts.Storage { get }
            var stream: CloudflareContracts28.Accounts.Stream { get }
            var subscriptions: CloudflareContracts28.Accounts.Subscriptions { get }
            var tags: CloudflareContracts28.Accounts.Tags { get }
            var teamnet: CloudflareContracts29.Accounts.Teamnet { get }
            var tokens: CloudflareContracts29.Accounts.Tokens { get }
            var triggers: CloudflareContracts29.Accounts.Triggers { get }
            var tunnels: CloudflareContracts29.Accounts.Tunnels { get }
            var urlscanner: CloudflareContracts29.Accounts.Urlscanner { get }
            var vectorize: CloudflareContracts29.Accounts.Vectorize { get }
            var vulnScanner: CloudflareContracts29.Accounts.VulnScanner { get }
            var waitingRooms: CloudflareContracts30.Accounts.WaitingRooms { get }
            var wallets: CloudflareContracts30.Accounts.Wallets { get }
            var warp: CloudflareContracts30.Accounts.Warp { get }
            var warpConnector: CloudflareContracts30.Accounts.WarpConnector { get }
            var workers: CloudflareContracts47.Accounts.Workers { get }
            var workflows: CloudflareContracts30.Accounts.Workflows { get }
            var zerotrust: CloudflareContracts30.Accounts.Zerotrust { get }
            var ztRiskScoring: CloudflareContracts30.Accounts.ZtRiskScoring { get }
            func list(_ query: CloudflareContracts48.Accounts.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseCollectionAccounts
            func create(
                _ headers: CloudflareContracts48.Accounts.Request.CreateHeaders,
                _ request: CloudflareContracts48.Accounts.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount
            func replace(accountId: String, _ request: CloudflareContracts48.Accounts.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
            func clientSecret(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsClientSecretResponseSingle
            func move(accountId: String, _ request: CloudflareContracts48.Accounts.Request.Move) async throws(Cloudflare.Failure) -> CloudflareContracts48.Accounts.Reply.Move
            func payInvoice(accountId: String, _ request: CloudflareContracts48.Accounts.Request.PayInvoice) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsClientSecretResponseSingle
        }
    }
}

extension CloudflareContracts48.Accounts: HTTP.Interface {}

extension CloudflareContracts48.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        HTTP.Query.form(CloudflareContracts48.Accounts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseCollectionAccounts.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseCollectionAccounts.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        HTTP.Header.record(CloudflareContracts48.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts48.Accounts.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseSingleAccount.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseSingleAccount.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseSingleAccount.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseSingleAccount.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        HTTP.Body.json(CloudflareContracts48.Accounts.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseSingleAccount.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseSingleAccount.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.ClientSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "client-secret"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsClientSecretResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsClientSecretResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "move"
        HTTP.Body.json(CloudflareContracts48.Accounts.Request.Move.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts48.Accounts.Reply.Move.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts48.Accounts.Reply.Move.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts.PayInvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-invoice"
        HTTP.Body.json(CloudflareContracts48.Accounts.Request.PayInvoice.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsClientSecretResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsClientSecretResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts48.Accounts {
    public enum Request {}
}

extension CloudflareContracts48.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts48.Accounts.Request.ListQuery.Direction?

        public init(name: String? = nil, page: Int64? = nil, perPage: Int64? = nil, direction: CloudflareContracts48.Accounts.Request.ListQuery.Direction? = nil) {
            self.name = name
            self.page = page
            self.perPage = perPage
            self.direction = direction
        }
    }
}

extension CloudflareContracts48.Accounts.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts48.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var standalone: Bool?
        public var type: JSON?
        public var unit: CloudflareContracts48.Accounts.Request.Create.Unit?

        public init(name: String, standalone: Bool? = nil, type: JSON? = nil, unit: CloudflareContracts48.Accounts.Request.Create.Unit? = nil) {
            self.name = name
            self.standalone = standalone
            self.type = type
            self.unit = unit
        }
    }
}

extension CloudflareContracts48.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: CloudflareContracts48.Accounts.Request.Replace.TypeValue
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var legacyFlags: CloudflareContracts48.Accounts.Request.Replace.LegacyFlags?
        public var managedBy: CloudflareContracts48.Accounts.Request.Replace.ManagedBy?
        public var settings: CloudflareContracts48.Accounts.Request.Replace.Settings?

        public init(
            id: String,
            name: String,
            type: CloudflareContracts48.Accounts.Request.Replace.TypeValue,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            legacyFlags: CloudflareContracts48.Accounts.Request.Replace.LegacyFlags? = nil,
            managedBy: CloudflareContracts48.Accounts.Request.Replace.ManagedBy? = nil,
            settings: CloudflareContracts48.Accounts.Request.Replace.Settings? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdOn = createdOn
            self.legacyFlags = legacyFlags
            self.managedBy = managedBy
            self.settings = settings
        }
    }
}

extension CloudflareContracts48.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var destinationOrganizationId: String

        public init(destinationOrganizationId: String) {
            self.destinationOrganizationId = destinationOrganizationId
        }
    }
}

extension CloudflareContracts48.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayInvoice: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String?
        public var paymentMethodId: String?
        public var validatePaymentMethod: Bool?

        public init(invoiceId: String? = nil, paymentMethodId: String? = nil, validatePaymentMethod: Bool? = nil) {
            self.invoiceId = invoiceId
            self.paymentMethodId = paymentMethodId
            self.validatePaymentMethod = validatePaymentMethod
        }
    }
}

extension CloudflareContracts48.Accounts {
    public enum Reply {}
}

extension CloudflareContracts48.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts48.Accounts.Reply.Move.Success
        public var result: Cloudflare.OrganizationsMoveAccountResult

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsMoveAccountResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts48.Accounts.Reply.Move.Success, result: Cloudflare.OrganizationsMoveAccountResult) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts48.Accounts.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts48.Accounts.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts48.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts48.Accounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unit: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace.LegacyFlags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseZoneQuota: Hashable, Sendable, JSON.Coded {
        public var available: Int64?
        public var current: Int64?
        public var maximum: Int64?

        public init(available: Int64? = nil, current: Int64? = nil, maximum: Int64? = nil) {
            self.available = available
            self.current = current
            self.maximum = maximum
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyFlags: Hashable, Sendable, JSON.Coded {
        public var enterpriseZoneQuota: CloudflareContracts48.Accounts.Request.Replace.LegacyFlags.EnterpriseZoneQuota?

        public init(enterpriseZoneQuota: CloudflareContracts48.Accounts.Request.Replace.LegacyFlags.EnterpriseZoneQuota? = nil) {
            self.enterpriseZoneQuota = enterpriseZoneQuota
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedBy: Hashable, Sendable, JSON.Coded {
        public var parentOrgId: String?
        public var parentOrgName: String?
        public var rootOrgId: String?
        public var shouldDisplayParentOrgs: Bool?

        public init(parentOrgId: String? = nil, parentOrgName: String? = nil, rootOrgId: String? = nil, shouldDisplayParentOrgs: Bool? = nil) {
            self.parentOrgId = parentOrgId
            self.parentOrgName = parentOrgName
            self.rootOrgId = rootOrgId
            self.shouldDisplayParentOrgs = shouldDisplayParentOrgs
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var abuseContactEmail: String?
        public var enforceTwofactor: Bool?

        public init(abuseContactEmail: String? = nil, enforceTwofactor: Bool? = nil) {
            self.abuseContactEmail = abuseContactEmail
            self.enforceTwofactor = enforceTwofactor
        }
    }
}

extension CloudflareContracts48.Accounts.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enterprise
        case other(String)
    }
}

extension CloudflareContracts48.Accounts.Reply.Move.Success {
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

extension CloudflareContracts48.Accounts.Reply.Move {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts48.Accounts {
    public typealias AbuseReports = CloudflareContracts10.Accounts.AbuseReports
}

extension CloudflareContracts48.Accounts {
    public typealias Access = CloudflareContracts47.Accounts.Access
}

extension CloudflareContracts48.Accounts {
    public typealias Addressing = CloudflareContracts11.Accounts.Addressing
}

extension CloudflareContracts48.Accounts {
    public typealias AgentMemory = CloudflareContracts11.Accounts.AgentMemory
}

extension CloudflareContracts48.Accounts {
    public typealias AiGateway = CloudflareContracts11.Accounts.AiGateway
}

extension CloudflareContracts48.Accounts {
    public typealias AiSearch = CloudflareContracts12.Accounts.AiSearch
}

extension CloudflareContracts48.Accounts {
    public typealias Ai = CloudflareContracts12.Accounts.Ai
}

extension CloudflareContracts48.Accounts {
    public typealias Alerting = CloudflareContracts13.Accounts.Alerting
}

extension CloudflareContracts48.Accounts {
    public typealias Analytics = CloudflareContracts13.Accounts.Analytics
}

extension CloudflareContracts48.Accounts {
    public typealias AnalyticsEngine = CloudflareContracts13.Accounts.AnalyticsEngine
}

extension CloudflareContracts48.Accounts {
    public typealias Argo = CloudflareContracts13.Accounts.Argo
}

extension CloudflareContracts48.Accounts {
    public typealias Artifacts = CloudflareContracts13.Accounts.Artifacts
}

extension CloudflareContracts48.Accounts {
    public typealias AuditLogs = CloudflareContracts13.Accounts.AuditLogs
}

extension CloudflareContracts48.Accounts {
    public typealias Autorag = CloudflareContracts13.Accounts.Autorag
}

extension CloudflareContracts48.Accounts {
    public typealias BasinCatalog = CloudflareContracts13.Accounts.BasinCatalog
}

extension CloudflareContracts48.Accounts {
    public typealias BillableUsage = CloudflareContracts13.Accounts.BillableUsage
}

extension CloudflareContracts48.Accounts {
    public typealias Billable = CloudflareContracts13.Accounts.Billable
}

extension CloudflareContracts48.Accounts {
    public typealias Billing = CloudflareContracts14.Accounts.Billing
}

extension CloudflareContracts48.Accounts {
    public typealias BotnetFeed = CloudflareContracts14.Accounts.BotnetFeed
}

extension CloudflareContracts48.Accounts {
    public typealias BrandProtection = CloudflareContracts14.Accounts.BrandProtection
}

extension CloudflareContracts48.Accounts {
    public typealias BrowserExtension = CloudflareContracts14.Accounts.BrowserExtension
}

extension CloudflareContracts48.Accounts {
    public typealias BrowserIsolation = CloudflareContracts14.Accounts.BrowserIsolation
}

extension CloudflareContracts48.Accounts {
    public typealias BrowserRendering = CloudflareContracts14.Accounts.BrowserRendering
}

extension CloudflareContracts48.Accounts {
    public typealias BrowserRun = CloudflareContracts15.Accounts.BrowserRun
}

extension CloudflareContracts48.Accounts {
    public typealias Browser = CloudflareContracts15.Accounts.Browser
}

extension CloudflareContracts48.Accounts {
    public typealias Builds = CloudflareContracts15.Accounts.Builds
}

extension CloudflareContracts48.Accounts {
    public typealias Bulk = CloudflareContracts15.Accounts.Bulk
}

extension CloudflareContracts48.Accounts {
    public typealias Calls = CloudflareContracts16.Accounts.Calls
}

extension CloudflareContracts48.Accounts {
    public typealias CfdTunnel = CloudflareContracts16.Accounts.CfdTunnel
}

extension CloudflareContracts48.Accounts {
    public typealias Challenges = CloudflareContracts16.Accounts.Challenges
}

extension CloudflareContracts48.Accounts {
    public typealias CloudforceOne = CloudflareContracts47.Accounts.CloudforceOne
}

extension CloudflareContracts48.Accounts {
    public typealias Cni = CloudflareContracts16.Accounts.Cni
}

extension CloudflareContracts48.Accounts {
    public typealias Connectivity = CloudflareContracts16.Accounts.Connectivity
}

extension CloudflareContracts48.Accounts {
    public typealias Containers = CloudflareContracts16.Accounts.Containers
}

extension CloudflareContracts48.Accounts {
    public typealias CustomCsrs = CloudflareContracts16.Accounts.CustomCsrs
}

extension CloudflareContracts48.Accounts {
    public typealias CustomNs = CloudflareContracts16.Accounts.CustomNs
}

extension CloudflareContracts48.Accounts {
    public typealias CustomPages = CloudflareContracts16.Accounts.CustomPages
}

extension CloudflareContracts48.Accounts {
    public typealias Cws = CloudflareContracts17.Accounts.Cws
}

extension CloudflareContracts48.Accounts {
    public typealias D1 = CloudflareContracts17.Accounts.D1
}

extension CloudflareContracts48.Accounts {
    public typealias DataSecurity = CloudflareContracts17.Accounts.DataSecurity
}

extension CloudflareContracts48.Accounts {
    public typealias Devices = CloudflareContracts18.Accounts.Devices
}

extension CloudflareContracts48.Accounts {
    public typealias Dex = CloudflareContracts18.Accounts.Dex
}

extension CloudflareContracts48.Accounts {
    public typealias Diagnostics = CloudflareContracts19.Accounts.Diagnostics
}

extension CloudflareContracts48.Accounts {
    public typealias Dlp = CloudflareContracts47.Accounts.Dlp
}

extension CloudflareContracts48.Accounts {
    public typealias Dls = CloudflareContracts19.Accounts.Dls
}

extension CloudflareContracts48.Accounts {
    public typealias DnsFirewall = CloudflareContracts19.Accounts.DnsFirewall
}

extension CloudflareContracts48.Accounts {
    public typealias DnsRecords = CloudflareContracts19.Accounts.DnsRecords
}

extension CloudflareContracts48.Accounts {
    public typealias DnsSettings = CloudflareContracts19.Accounts.DnsSettings
}

extension CloudflareContracts48.Accounts {
    public typealias EmailSecurity = CloudflareContracts47.Accounts.EmailSecurity
}

extension CloudflareContracts48.Accounts {
    public typealias Email = CloudflareContracts19.Accounts.Email
}

extension CloudflareContracts48.Accounts {
    public typealias Entitlements = CloudflareContracts19.Accounts.Entitlements
}

extension CloudflareContracts48.Accounts {
    public typealias EventNotifications = CloudflareContracts19.Accounts.EventNotifications
}

extension CloudflareContracts48.Accounts {
    public typealias EventSubscriptions = CloudflareContracts19.Accounts.EventSubscriptions
}

extension CloudflareContracts48.Accounts {
    public typealias FieldExtractors = CloudflareContracts19.Accounts.FieldExtractors
}

extension CloudflareContracts48.Accounts {
    public typealias Firewall = CloudflareContracts19.Accounts.Firewall
}

extension CloudflareContracts48.Accounts {
    public typealias Flagship = CloudflareContracts19.Accounts.Flagship
}

extension CloudflareContracts48.Accounts {
    public typealias Gateway = CloudflareContracts20.Accounts.Gateway
}

extension CloudflareContracts48.Accounts {
    public typealias Hyperdrive = CloudflareContracts20.Accounts.Hyperdrive
}

extension CloudflareContracts48.Accounts {
    public typealias Iam = CloudflareContracts20.Accounts.Iam
}

extension CloudflareContracts48.Accounts {
    public typealias Images = CloudflareContracts21.Accounts.Images
}

extension CloudflareContracts48.Accounts {
    public typealias Infrastructure = CloudflareContracts21.Accounts.Infrastructure
}

extension CloudflareContracts48.Accounts {
    public typealias Intel = CloudflareContracts21.Accounts.Intel
}

extension CloudflareContracts48.Accounts {
    public typealias Invoices = CloudflareContracts21.Accounts.Invoices
}

extension CloudflareContracts48.Accounts {
    public typealias K2 = CloudflareContracts21.Accounts.K2
}

extension CloudflareContracts48.Accounts {
    public typealias LoadBalancers = CloudflareContracts22.Accounts.LoadBalancers
}

extension CloudflareContracts48.Accounts {
    public typealias Logpush = CloudflareContracts22.Accounts.Logpush
}

extension CloudflareContracts48.Accounts {
    public typealias Logs = CloudflareContracts22.Accounts.Logs
}

extension CloudflareContracts48.Accounts {
    public typealias Magic = CloudflareContracts47.Accounts.Magic
}

extension CloudflareContracts48.Accounts {
    public typealias ManagedDefense = CloudflareContracts22.Accounts.ManagedDefense
}

extension CloudflareContracts48.Accounts {
    public typealias Media = CloudflareContracts23.Accounts.Media
}

extension CloudflareContracts48.Accounts {
    public typealias Members = CloudflareContracts23.Accounts.Members
}

extension CloudflareContracts48.Accounts {
    public typealias Mnm = CloudflareContracts23.Accounts.Mnm
}

extension CloudflareContracts48.Accounts {
    public typealias Monetization = CloudflareContracts23.Accounts.Monetization
}

extension CloudflareContracts48.Accounts {
    public typealias Moq = CloudflareContracts23.Accounts.Moq
}

extension CloudflareContracts48.Accounts {
    public typealias MtlsCertificates = CloudflareContracts23.Accounts.MtlsCertificates
}

extension CloudflareContracts48.Accounts {
    public typealias Networkquality = CloudflareContracts23.Accounts.Networkquality
}

extension CloudflareContracts48.Accounts {
    public typealias OauthClients = CloudflareContracts23.Accounts.OauthClients
}

extension CloudflareContracts48.Accounts {
    public typealias Observability = CloudflareContracts23.Accounts.Observability
}

extension CloudflareContracts48.Accounts {
    public typealias One = CloudflareContracts24.Accounts.One
}

extension CloudflareContracts48.Accounts {
    public typealias Organizations = CloudflareContracts24.Accounts.Organizations
}

extension CloudflareContracts48.Accounts {
    public typealias Pages = CloudflareContracts24.Accounts.Pages
}

extension CloudflareContracts48.Accounts {
    public typealias PayPerCrawl = CloudflareContracts24.Accounts.PayPerCrawl
}

extension CloudflareContracts48.Accounts {
    public typealias PayPerUse = CloudflareContracts24.Accounts.PayPerUse
}

extension CloudflareContracts48.Accounts {
    public typealias PaymentMethods = CloudflareContracts24.Accounts.PaymentMethods
}

extension CloudflareContracts48.Accounts {
    public typealias Pcaps = CloudflareContracts24.Accounts.Pcaps
}

extension CloudflareContracts48.Accounts {
    public typealias Pipelines = CloudflareContracts24.Accounts.Pipelines
}

extension CloudflareContracts48.Accounts {
    public typealias Profile = CloudflareContracts25.Accounts.Profile
}

extension CloudflareContracts48.Accounts {
    public typealias Queues = CloudflareContracts25.Accounts.Queues
}

extension CloudflareContracts48.Accounts {
    public typealias R2Catalog = CloudflareContracts25.Accounts.R2Catalog
}

extension CloudflareContracts48.Accounts {
    public typealias R2 = CloudflareContracts25.Accounts.R2
}

extension CloudflareContracts48.Accounts {
    public typealias Realtime = CloudflareContracts47.Accounts.Realtime
}

extension CloudflareContracts48.Accounts {
    public typealias Receipts = CloudflareContracts25.Accounts.Receipts
}

extension CloudflareContracts48.Accounts {
    public typealias RegistrarSandbox = CloudflareContracts26.Accounts.RegistrarSandbox
}

extension CloudflareContracts48.Accounts {
    public typealias Registrar = CloudflareContracts26.Accounts.Registrar
}

extension CloudflareContracts48.Accounts {
    public typealias Reporting = CloudflareContracts26.Accounts.Reporting
}

extension CloudflareContracts48.Accounts {
    public typealias RequestTracer = CloudflareContracts26.Accounts.RequestTracer
}

extension CloudflareContracts48.Accounts {
    public typealias ResourceLibrary = CloudflareContracts26.Accounts.ResourceLibrary
}

extension CloudflareContracts48.Accounts {
    public typealias Roles = CloudflareContracts26.Accounts.Roles
}

extension CloudflareContracts48.Accounts {
    public typealias Rules = CloudflareContracts26.Accounts.Rules
}

extension CloudflareContracts48.Accounts {
    public typealias Rulesets = CloudflareContracts26.Accounts.Rulesets
}

extension CloudflareContracts48.Accounts {
    public typealias Rum = CloudflareContracts27.Accounts.Rum
}

extension CloudflareContracts48.Accounts {
    public typealias Scim = CloudflareContracts27.Accounts.Scim
}

extension CloudflareContracts48.Accounts {
    public typealias SecondaryDns = CloudflareContracts27.Accounts.SecondaryDns
}

extension CloudflareContracts48.Accounts {
    public typealias SecretsStore = CloudflareContracts27.Accounts.SecretsStore
}

extension CloudflareContracts48.Accounts {
    public typealias SecurityCenter = CloudflareContracts27.Accounts.SecurityCenter
}

extension CloudflareContracts48.Accounts {
    public typealias Settings = CloudflareContracts27.Accounts.Settings
}

extension CloudflareContracts48.Accounts {
    public typealias Shares = CloudflareContracts27.Accounts.Shares
}

extension CloudflareContracts48.Accounts {
    public typealias Slurper = CloudflareContracts28.Accounts.Slurper
}

extension CloudflareContracts48.Accounts {
    public typealias SsoConnectors = CloudflareContracts28.Accounts.SsoConnectors
}

extension CloudflareContracts48.Accounts {
    public typealias Storage = CloudflareContracts28.Accounts.Storage
}

extension CloudflareContracts48.Accounts {
    public typealias Stream = CloudflareContracts28.Accounts.Stream
}

extension CloudflareContracts48.Accounts {
    public typealias Subscriptions = CloudflareContracts28.Accounts.Subscriptions
}

extension CloudflareContracts48.Accounts {
    public typealias Tags = CloudflareContracts28.Accounts.Tags
}

extension CloudflareContracts48.Accounts {
    public typealias Teamnet = CloudflareContracts29.Accounts.Teamnet
}

extension CloudflareContracts48.Accounts {
    public typealias Tokens = CloudflareContracts29.Accounts.Tokens
}

extension CloudflareContracts48.Accounts {
    public typealias Triggers = CloudflareContracts29.Accounts.Triggers
}

extension CloudflareContracts48.Accounts {
    public typealias Tunnels = CloudflareContracts29.Accounts.Tunnels
}

extension CloudflareContracts48.Accounts {
    public typealias Urlscanner = CloudflareContracts29.Accounts.Urlscanner
}

extension CloudflareContracts48.Accounts {
    public typealias Vectorize = CloudflareContracts29.Accounts.Vectorize
}

extension CloudflareContracts48.Accounts {
    public typealias VulnScanner = CloudflareContracts29.Accounts.VulnScanner
}

extension CloudflareContracts48.Accounts {
    public typealias WaitingRooms = CloudflareContracts30.Accounts.WaitingRooms
}

extension CloudflareContracts48.Accounts {
    public typealias Wallets = CloudflareContracts30.Accounts.Wallets
}

extension CloudflareContracts48.Accounts {
    public typealias Warp = CloudflareContracts30.Accounts.Warp
}

extension CloudflareContracts48.Accounts {
    public typealias WarpConnector = CloudflareContracts30.Accounts.WarpConnector
}

extension CloudflareContracts48.Accounts {
    public typealias Workers = CloudflareContracts47.Accounts.Workers
}

extension CloudflareContracts48.Accounts {
    public typealias Workflows = CloudflareContracts30.Accounts.Workflows
}

extension CloudflareContracts48.Accounts {
    public typealias Zerotrust = CloudflareContracts30.Accounts.Zerotrust
}

extension CloudflareContracts48.Accounts {
    public typealias ZtRiskScoring = CloudflareContracts30.Accounts.ZtRiskScoring
}
