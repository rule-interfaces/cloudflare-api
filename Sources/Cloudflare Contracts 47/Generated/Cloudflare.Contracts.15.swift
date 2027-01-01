public import Cloudflare_Contracts_35
public import Cloudflare_Contracts_36
public import Cloudflare_Contracts_37
public import Cloudflare_Contracts_38
public import Cloudflare_Contracts_39
public import Cloudflare_Contracts_40
public import Cloudflare_Contracts_41
public import Cloudflare_Contracts_42
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Domain
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros

extension CloudflareContracts47 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zones: Zones.Interface, Sendable {
        public protocol Interface {
            var access: CloudflareContracts35.Zones.Access { get }
            var acm: CloudflareContracts35.Zones.Acm { get }
            var activationCheck: CloudflareContracts35.Zones.ActivationCheck { get }
            var addressing: CloudflareContracts35.Zones.Addressing { get }
            var aiAudit: CloudflareContracts35.Zones.AiAudit { get }
            var aiSecurity: CloudflareContracts35.Zones.AiSecurity { get }
            var analytics: CloudflareContracts36.Zones.Analytics { get }
            var apiGateway: CloudflareContracts36.Zones.ApiGateway { get }
            var argo: CloudflareContracts36.Zones.Argo { get }
            var availablePlans: CloudflareContracts36.Zones.AvailablePlans { get }
            var availableRatePlans: CloudflareContracts36.Zones.AvailableRatePlans { get }
            var botManagement: CloudflareContracts36.Zones.BotManagement { get }
            var cache: CloudflareContracts36.Zones.Cache { get }
            var certificateAuthorities: CloudflareContracts36.Zones.CertificateAuthorities { get }
            var clientCertificates: CloudflareContracts36.Zones.ClientCertificates { get }
            var cloudConnector: CloudflareContracts37.Zones.CloudConnector { get }
            var contentUploadScan: CloudflareContracts37.Zones.ContentUploadScan { get }
            var ct: CloudflareContracts37.Zones.Ct { get }
            var customCertificates: CloudflareContracts37.Zones.CustomCertificates { get }
            var customCsrs: CloudflareContracts37.Zones.CustomCsrs { get }
            var customHostnames: CloudflareContracts37.Zones.CustomHostnames { get }
            var customNs: CloudflareContracts37.Zones.CustomNs { get }
            var customPages: CloudflareContracts37.Zones.CustomPages { get }
            var dcvDelegation: CloudflareContracts37.Zones.DcvDelegation { get }
            var devices: CloudflareContracts37.Zones.Devices { get }
            var dnsAnalytics: CloudflareContracts37.Zones.DnsAnalytics { get }
            var dnsRecords: CloudflareContracts37.Zones.DnsRecords { get }
            var dnsSettings: CloudflareContracts37.Zones.DnsSettings { get }
            var dnssec: CloudflareContracts37.Zones.Dnssec { get }
            var email: CloudflareContracts37.Zones.Email { get }
            var entitlements: CloudflareContracts37.Zones.Entitlements { get }
            var environments: CloudflareContracts37.Zones.Environments { get }
            var filters: CloudflareContracts38.Zones.Filters { get }
            var firewall: CloudflareContracts38.Zones.Firewall { get }
            var fraudDetection: CloudflareContracts38.Zones.FraudDetection { get }
            var healthchecks: CloudflareContracts38.Zones.Healthchecks { get }
            var hold: CloudflareContracts38.Zones.Hold { get }
            var hostnames: CloudflareContracts38.Zones.Hostnames { get }
            var images: CloudflareContracts38.Zones.Images { get }
            var intel: CloudflareContracts38.Zones.Intel { get }
            var keylessCertificates: CloudflareContracts38.Zones.KeylessCertificates { get }
            var leakedCredentialChecks: CloudflareContracts38.Zones.LeakedCredentialChecks { get }
            var loadBalancers: CloudflareContracts38.Zones.LoadBalancers { get }
            var logpush: CloudflareContracts38.Zones.Logpush { get }
            var logs: CloudflareContracts39.Zones.Logs { get }
            var managedHeaders: CloudflareContracts39.Zones.ManagedHeaders { get }
            var media: CloudflareContracts39.Zones.Media { get }
            var monetization: CloudflareContracts39.Zones.Monetization { get }
            var observability: CloudflareContracts39.Zones.Observability { get }
            var origin: CloudflareContracts39.Zones.Origin { get }
            var originTlsClientAuth: CloudflareContracts39.Zones.OriginTlsClientAuth { get }
            var pageShield: CloudflareContracts39.Zones.PageShield { get }
            var pagerules: CloudflareContracts39.Zones.Pagerules { get }
            var payPerCrawl: CloudflareContracts39.Zones.PayPerCrawl { get }
            var precursor: CloudflareContracts39.Zones.Precursor { get }
            var purgeCache: CloudflareContracts39.Zones.PurgeCache { get }
            var rateLimitAnalytics: CloudflareContracts39.Zones.RateLimitAnalytics { get }
            var rateLimits: CloudflareContracts39.Zones.RateLimits { get }
            var rulesets: CloudflareContracts40.Zones.Rulesets { get }
            var schemaValidation: CloudflareContracts40.Zones.SchemaValidation { get }
            var secondaryDns: CloudflareContracts40.Zones.SecondaryDns { get }
            var securityCenter: CloudflareContracts40.Zones.SecurityCenter { get }
            var sessionIdentifier: CloudflareContracts40.Zones.SessionIdentifier { get }
            var settings: CloudflareContracts41.Zones.Settings { get }
            var smartShield: CloudflareContracts41.Zones.SmartShield { get }
            var snippets: CloudflareContracts41.Zones.Snippets { get }
            var spectrum: CloudflareContracts41.Zones.Spectrum { get }
            var speedApi: CloudflareContracts41.Zones.SpeedApi { get }
            var ssl: CloudflareContracts42.Zones.Ssl { get }
            var stream: CloudflareContracts42.Zones.Stream { get }
            var subscription: CloudflareContracts42.Zones.Subscription { get }
            var subscriptions: CloudflareContracts42.Zones.Subscriptions { get }
            var tags: CloudflareContracts42.Zones.Tags { get }
            var tokenValidation: CloudflareContracts42.Zones.TokenValidation { get }
            var urlNormalization: CloudflareContracts42.Zones.UrlNormalization { get }
            var waitingRooms: CloudflareContracts42.Zones.WaitingRooms { get }
            var web3: CloudflareContracts42.Zones.Web3 { get }
            var workers: CloudflareContracts42.Zones.Workers { get }
            func list(_ query: CloudflareContracts47.Zones.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.List
            func create(_ request: CloudflareContracts47.Zones.Request.Create) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Create
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Get
            func update(zoneId: String, _ request: CloudflareContracts47.Zones.Request.Update) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Update
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZonesApiResponseSingleId
            func invalidateCache(zoneId: String, _ request: CloudflareContracts47.Zones.Request.InvalidateCacheBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
        }
    }
}

extension CloudflareContracts47.Zones: HTTP.Interface {}

extension CloudflareContracts47.Zones.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        HTTP.Query.form(CloudflareContracts47.Zones.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Zones.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Zones.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        HTTP.Body.json(CloudflareContracts47.Zones.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Zones.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Zones.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Zones.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Zones.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        HTTP.Body.json(CloudflareContracts47.Zones.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts47.Zones.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts47.Zones.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZonesApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZonesApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones.InvalidateCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "invalidate_cache"
        HTTP.Body.json(CloudflareContracts47.Zones.Request.InvalidateCacheBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Zones {
    public enum Request {}
}

extension CloudflareContracts47.Zones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var status: CloudflareContracts47.Zones.Request.ListQuery.Status?
        public var type: Cloudflare.Joined<CloudflareContracts47.Zones.Request.ListQuery.TypeValue>?
        @Named("account.id")
        public var accountId: String?
        @Named("account.name")
        public var accountName: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts47.Zones.Request.ListQuery.Order?
        public var direction: CloudflareContracts47.Zones.Request.ListQuery.Direction?
        public var match: CloudflareContracts47.Zones.Request.ListQuery.Match?

        public init(
            name: String? = nil,
            status: CloudflareContracts47.Zones.Request.ListQuery.Status? = nil,
            type: Cloudflare.Joined<CloudflareContracts47.Zones.Request.ListQuery.TypeValue>? = nil,
            accountId: String? = nil,
            accountName: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts47.Zones.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts47.Zones.Request.ListQuery.Direction? = nil,
            match: CloudflareContracts47.Zones.Request.ListQuery.Match? = nil
        ) {
            self.name = name
            self.status = status
            self.type = type
            self.accountId = accountId
            self.accountName = accountName
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.match = match
        }
    }
}

extension CloudflareContracts47.Zones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.TenantUnit
        public var name: String
        public var type: CloudflareContracts47.Zones.Request.Create.TypeValue?

        public init(account: Cloudflare.TenantUnit, name: String, type: CloudflareContracts47.Zones.Request.Create.TypeValue? = nil) {
            self.account = account
            self.name = name
            self.type = type
        }
    }
}

extension CloudflareContracts47.Zones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var paused: Bool?
        public var plan: Cloudflare.TenantUnit?
        public var type: CloudflareContracts47.Zones.Request.Update.TypeValue?
        public var vanityNameServers: [Coder::Coder.Text<Domain::Domain>]?

        public init(
            paused: Bool? = nil,
            plan: Cloudflare.TenantUnit? = nil,
            type: CloudflareContracts47.Zones.Request.Update.TypeValue? = nil,
            vanityNameServers: [Coder::Coder.Text<Domain::Domain>]? = nil
        ) {
            self.paused = paused
            self.plan = plan
            self.type = type
            self.vanityNameServers = vanityNameServers
        }
    }
}

extension CloudflareContracts47.Zones.Request {
    public enum InvalidateCacheBody: Hashable, Sendable, JSON.Coded {
        indirect case cachePurgeFlexPurgeByTags(Cloudflare.CachePurgeFlexPurgeByTags)
        indirect case cachePurgeFlexPurgeByHostnames(Cloudflare.CachePurgeFlexPurgeByHostnames)
        indirect case cachePurgeFlexPurgeByPrefixes(Cloudflare.CachePurgeFlexPurgeByPrefixes)
        indirect case cachePurgeEverything(Cloudflare.CachePurgeEverything)
        indirect case cachePurgeSingleFile(Cloudflare.CachePurgeSingleFile)
        indirect case cachePurgeSingleFileWithUrlAndHeaders(Cloudflare.CachePurgeSingleFileWithUrlAndHeaders)
        case other(JSON)
    }
}

extension CloudflareContracts47.Zones {
    public enum Reply {}
}

extension CloudflareContracts47.Zones.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var resultInfo: Cloudflare.ZonesResultInfo?
        public var result: [Cloudflare.ZonesZone]?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, resultInfo: Cloudflare.ZonesResultInfo? = nil, result: [Cloudflare.ZonesZone]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts47.Zones.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.ZonesZone?

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.ZonesZone? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Zones.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.ZonesZone?

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.ZonesZone? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Zones.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.ZonesZone?

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.ZonesZone? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts47.Zones.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Zones.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Zones.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Zones.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Zones.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Zones.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initializing
        case pending
        case active
        case moved
    }
}

extension CloudflareContracts47.Zones.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case partial
        case secondary
        case `internal`
    }
}

extension CloudflareContracts47.Zones.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case status
        case accountId = "account.id"
        case accountName = "account.name"
        case planId = "plan.id"
    }
}

extension CloudflareContracts47.Zones.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts47.Zones.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts47.Zones.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "secondary": .secondary
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .secondary: "secondary"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Zones.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case secondary
        case `internal`
        case other(String)
    }
}

extension CloudflareContracts47.Zones.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "secondary": .secondary
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .secondary: "secondary"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Zones.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case secondary
        case `internal`
        case other(String)
    }
}

extension CloudflareContracts47.Zones.Request.InvalidateCacheBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByTags(try Cloudflare.CachePurgeFlexPurgeByTags.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByHostnames(try Cloudflare.CachePurgeFlexPurgeByHostnames.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByPrefixes(try Cloudflare.CachePurgeFlexPurgeByPrefixes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeEverything(try Cloudflare.CachePurgeEverything.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeSingleFile(try Cloudflare.CachePurgeSingleFile.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .cachePurgeSingleFileWithUrlAndHeaders(try Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cachePurgeFlexPurgeByTags(let value): try Cloudflare.CachePurgeFlexPurgeByTags.coder.json(value)
                case .cachePurgeFlexPurgeByHostnames(let value): try Cloudflare.CachePurgeFlexPurgeByHostnames.coder.json(value)
                case .cachePurgeFlexPurgeByPrefixes(let value): try Cloudflare.CachePurgeFlexPurgeByPrefixes.coder.json(value)
                case .cachePurgeEverything(let value): try Cloudflare.CachePurgeEverything.coder.json(value)
                case .cachePurgeSingleFile(let value): try Cloudflare.CachePurgeSingleFile.coder.json(value)
                case .cachePurgeSingleFileWithUrlAndHeaders(let value): try Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts47.Zones {
    public typealias Access = CloudflareContracts35.Zones.Access
}

extension CloudflareContracts47.Zones {
    public typealias Acm = CloudflareContracts35.Zones.Acm
}

extension CloudflareContracts47.Zones {
    public typealias ActivationCheck = CloudflareContracts35.Zones.ActivationCheck
}

extension CloudflareContracts47.Zones {
    public typealias Addressing = CloudflareContracts35.Zones.Addressing
}

extension CloudflareContracts47.Zones {
    public typealias AiAudit = CloudflareContracts35.Zones.AiAudit
}

extension CloudflareContracts47.Zones {
    public typealias AiSecurity = CloudflareContracts35.Zones.AiSecurity
}

extension CloudflareContracts47.Zones {
    public typealias Analytics = CloudflareContracts36.Zones.Analytics
}

extension CloudflareContracts47.Zones {
    public typealias ApiGateway = CloudflareContracts36.Zones.ApiGateway
}

extension CloudflareContracts47.Zones {
    public typealias Argo = CloudflareContracts36.Zones.Argo
}

extension CloudflareContracts47.Zones {
    public typealias AvailablePlans = CloudflareContracts36.Zones.AvailablePlans
}

extension CloudflareContracts47.Zones {
    public typealias AvailableRatePlans = CloudflareContracts36.Zones.AvailableRatePlans
}

extension CloudflareContracts47.Zones {
    public typealias BotManagement = CloudflareContracts36.Zones.BotManagement
}

extension CloudflareContracts47.Zones {
    public typealias Cache = CloudflareContracts36.Zones.Cache
}

extension CloudflareContracts47.Zones {
    public typealias CertificateAuthorities = CloudflareContracts36.Zones.CertificateAuthorities
}

extension CloudflareContracts47.Zones {
    public typealias ClientCertificates = CloudflareContracts36.Zones.ClientCertificates
}

extension CloudflareContracts47.Zones {
    public typealias CloudConnector = CloudflareContracts37.Zones.CloudConnector
}

extension CloudflareContracts47.Zones {
    public typealias ContentUploadScan = CloudflareContracts37.Zones.ContentUploadScan
}

extension CloudflareContracts47.Zones {
    public typealias Ct = CloudflareContracts37.Zones.Ct
}

extension CloudflareContracts47.Zones {
    public typealias CustomCertificates = CloudflareContracts37.Zones.CustomCertificates
}

extension CloudflareContracts47.Zones {
    public typealias CustomCsrs = CloudflareContracts37.Zones.CustomCsrs
}

extension CloudflareContracts47.Zones {
    public typealias CustomHostnames = CloudflareContracts37.Zones.CustomHostnames
}

extension CloudflareContracts47.Zones {
    public typealias CustomNs = CloudflareContracts37.Zones.CustomNs
}

extension CloudflareContracts47.Zones {
    public typealias CustomPages = CloudflareContracts37.Zones.CustomPages
}

extension CloudflareContracts47.Zones {
    public typealias DcvDelegation = CloudflareContracts37.Zones.DcvDelegation
}

extension CloudflareContracts47.Zones {
    public typealias Devices = CloudflareContracts37.Zones.Devices
}

extension CloudflareContracts47.Zones {
    public typealias DnsAnalytics = CloudflareContracts37.Zones.DnsAnalytics
}

extension CloudflareContracts47.Zones {
    public typealias DnsRecords = CloudflareContracts37.Zones.DnsRecords
}

extension CloudflareContracts47.Zones {
    public typealias DnsSettings = CloudflareContracts37.Zones.DnsSettings
}

extension CloudflareContracts47.Zones {
    public typealias Dnssec = CloudflareContracts37.Zones.Dnssec
}

extension CloudflareContracts47.Zones {
    public typealias Email = CloudflareContracts37.Zones.Email
}

extension CloudflareContracts47.Zones {
    public typealias Entitlements = CloudflareContracts37.Zones.Entitlements
}

extension CloudflareContracts47.Zones {
    public typealias Environments = CloudflareContracts37.Zones.Environments
}

extension CloudflareContracts47.Zones {
    public typealias Filters = CloudflareContracts38.Zones.Filters
}

extension CloudflareContracts47.Zones {
    public typealias Firewall = CloudflareContracts38.Zones.Firewall
}

extension CloudflareContracts47.Zones {
    public typealias FraudDetection = CloudflareContracts38.Zones.FraudDetection
}

extension CloudflareContracts47.Zones {
    public typealias Healthchecks = CloudflareContracts38.Zones.Healthchecks
}

extension CloudflareContracts47.Zones {
    public typealias Hold = CloudflareContracts38.Zones.Hold
}

extension CloudflareContracts47.Zones {
    public typealias Hostnames = CloudflareContracts38.Zones.Hostnames
}

extension CloudflareContracts47.Zones {
    public typealias Images = CloudflareContracts38.Zones.Images
}

extension CloudflareContracts47.Zones {
    public typealias Intel = CloudflareContracts38.Zones.Intel
}

extension CloudflareContracts47.Zones {
    public typealias KeylessCertificates = CloudflareContracts38.Zones.KeylessCertificates
}

extension CloudflareContracts47.Zones {
    public typealias LeakedCredentialChecks = CloudflareContracts38.Zones.LeakedCredentialChecks
}

extension CloudflareContracts47.Zones {
    public typealias LoadBalancers = CloudflareContracts38.Zones.LoadBalancers
}

extension CloudflareContracts47.Zones {
    public typealias Logpush = CloudflareContracts38.Zones.Logpush
}

extension CloudflareContracts47.Zones {
    public typealias Logs = CloudflareContracts39.Zones.Logs
}

extension CloudflareContracts47.Zones {
    public typealias ManagedHeaders = CloudflareContracts39.Zones.ManagedHeaders
}

extension CloudflareContracts47.Zones {
    public typealias Media = CloudflareContracts39.Zones.Media
}

extension CloudflareContracts47.Zones {
    public typealias Monetization = CloudflareContracts39.Zones.Monetization
}

extension CloudflareContracts47.Zones {
    public typealias Observability = CloudflareContracts39.Zones.Observability
}

extension CloudflareContracts47.Zones {
    public typealias Origin = CloudflareContracts39.Zones.Origin
}

extension CloudflareContracts47.Zones {
    public typealias OriginTlsClientAuth = CloudflareContracts39.Zones.OriginTlsClientAuth
}

extension CloudflareContracts47.Zones {
    public typealias PageShield = CloudflareContracts39.Zones.PageShield
}

extension CloudflareContracts47.Zones {
    public typealias Pagerules = CloudflareContracts39.Zones.Pagerules
}

extension CloudflareContracts47.Zones {
    public typealias PayPerCrawl = CloudflareContracts39.Zones.PayPerCrawl
}

extension CloudflareContracts47.Zones {
    public typealias Precursor = CloudflareContracts39.Zones.Precursor
}

extension CloudflareContracts47.Zones {
    public typealias PurgeCache = CloudflareContracts39.Zones.PurgeCache
}

extension CloudflareContracts47.Zones {
    public typealias RateLimitAnalytics = CloudflareContracts39.Zones.RateLimitAnalytics
}

extension CloudflareContracts47.Zones {
    public typealias RateLimits = CloudflareContracts39.Zones.RateLimits
}

extension CloudflareContracts47.Zones {
    public typealias Rulesets = CloudflareContracts40.Zones.Rulesets
}

extension CloudflareContracts47.Zones {
    public typealias SchemaValidation = CloudflareContracts40.Zones.SchemaValidation
}

extension CloudflareContracts47.Zones {
    public typealias SecondaryDns = CloudflareContracts40.Zones.SecondaryDns
}

extension CloudflareContracts47.Zones {
    public typealias SecurityCenter = CloudflareContracts40.Zones.SecurityCenter
}

extension CloudflareContracts47.Zones {
    public typealias SessionIdentifier = CloudflareContracts40.Zones.SessionIdentifier
}

extension CloudflareContracts47.Zones {
    public typealias Settings = CloudflareContracts41.Zones.Settings
}

extension CloudflareContracts47.Zones {
    public typealias SmartShield = CloudflareContracts41.Zones.SmartShield
}

extension CloudflareContracts47.Zones {
    public typealias Snippets = CloudflareContracts41.Zones.Snippets
}

extension CloudflareContracts47.Zones {
    public typealias Spectrum = CloudflareContracts41.Zones.Spectrum
}

extension CloudflareContracts47.Zones {
    public typealias SpeedApi = CloudflareContracts41.Zones.SpeedApi
}

extension CloudflareContracts47.Zones {
    public typealias Ssl = CloudflareContracts42.Zones.Ssl
}

extension CloudflareContracts47.Zones {
    public typealias Stream = CloudflareContracts42.Zones.Stream
}

extension CloudflareContracts47.Zones {
    public typealias Subscription = CloudflareContracts42.Zones.Subscription
}

extension CloudflareContracts47.Zones {
    public typealias Subscriptions = CloudflareContracts42.Zones.Subscriptions
}

extension CloudflareContracts47.Zones {
    public typealias Tags = CloudflareContracts42.Zones.Tags
}

extension CloudflareContracts47.Zones {
    public typealias TokenValidation = CloudflareContracts42.Zones.TokenValidation
}

extension CloudflareContracts47.Zones {
    public typealias UrlNormalization = CloudflareContracts42.Zones.UrlNormalization
}

extension CloudflareContracts47.Zones {
    public typealias WaitingRooms = CloudflareContracts42.Zones.WaitingRooms
}

extension CloudflareContracts47.Zones {
    public typealias Web3 = CloudflareContracts42.Zones.Web3
}

extension CloudflareContracts47.Zones {
    public typealias Workers = CloudflareContracts42.Zones.Workers
}
