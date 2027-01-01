public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts8.Accounts.Magic.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetflowConfig: NetflowConfig.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse
            func create(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse
            func update(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse
            func delete(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicNetflowConfigSingleResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "netflow_config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicNetflowConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicNetflowConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "netflow_config"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicNetflowConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicNetflowConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "netflow_config"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicNetflowConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicNetflowConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "netflow_config"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicNetflowConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicNetflowConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "netflow_config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicNetflowConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicNetflowConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var activeTimeout: Int64?
        public var collectorIp: String?
        public var collectorPort: Int64?
        public var inactiveTimeout: Int64?
        public var samplingRate: Int64?

        public init(activeTimeout: Int64? = nil, collectorIp: String? = nil, collectorPort: Int64? = nil, inactiveTimeout: Int64? = nil, samplingRate: Int64? = nil) {
            self.activeTimeout = activeTimeout
            self.collectorIp = collectorIp
            self.collectorPort = collectorPort
            self.inactiveTimeout = inactiveTimeout
            self.samplingRate = samplingRate
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var activeTimeout: Int64?
        public var collectorIp: String?
        public var collectorPort: Int64?
        public var inactiveTimeout: Int64?
        public var samplingRate: Int64?

        public init(activeTimeout: Int64? = nil, collectorIp: String? = nil, collectorPort: Int64? = nil, inactiveTimeout: Int64? = nil, samplingRate: Int64? = nil) {
            self.activeTimeout = activeTimeout
            self.collectorIp = collectorIp
            self.collectorPort = collectorPort
            self.inactiveTimeout = inactiveTimeout
            self.samplingRate = samplingRate
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var activeTimeout: Int64?
        public var collectorIp: String?
        public var collectorPort: Int64?
        public var inactiveTimeout: Int64?
        public var samplingRate: Int64?

        public init(activeTimeout: Int64? = nil, collectorIp: String? = nil, collectorPort: Int64? = nil, inactiveTimeout: Int64? = nil, samplingRate: Int64? = nil) {
            self.activeTimeout = activeTimeout
            self.collectorIp = collectorIp
            self.collectorPort = collectorPort
            self.inactiveTimeout = inactiveTimeout
            self.samplingRate = samplingRate
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wans: Wans.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicWansCollectionResponse
            func create(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWansCollectionResponse
            func get(accountId: String, siteId: String, wanId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                wanId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanModifiedResponse
            func update(
                accountId: String,
                siteId: String,
                wanId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanModifiedResponse
            func delete(accountId: String, siteId: String, wanId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanDeletedResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWansCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWansCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWansCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWansCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
        \.wanId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWanSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWanSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
        \.wanId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWanModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWanModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
        \.wanId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWanModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWanModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "wans"
        \.wanId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicWanDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicWanDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var physport: Int64
        public var healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create.HealthCheckRate?
        public var loadBalanceInnerFlows: Bool?
        public var name: String?
        public var priority: Int64?
        public var provisionedDownloadKbps: Int64?
        public var provisionedUploadKbps: Int64?
        public var staticAddressing: Cloudflare.MagicWanStaticAddressingCreateRequest?
        public var vlanTag: Int64?

        public init(
            physport: Int64,
            healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create.HealthCheckRate? = nil,
            loadBalanceInnerFlows: Bool? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            provisionedDownloadKbps: Int64? = nil,
            provisionedUploadKbps: Int64? = nil,
            staticAddressing: Cloudflare.MagicWanStaticAddressingCreateRequest? = nil,
            vlanTag: Int64? = nil
        ) {
            self.physport = physport
            self.healthCheckRate = healthCheckRate
            self.loadBalanceInnerFlows = loadBalanceInnerFlows
            self.name = name
            self.priority = priority
            self.provisionedDownloadKbps = provisionedDownloadKbps
            self.provisionedUploadKbps = provisionedUploadKbps
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace.HealthCheckRate?
        public var loadBalanceInnerFlows: Bool?
        public var name: String?
        public var physport: Int64?
        public var priority: Int64?
        public var provisionedDownloadKbps: Int64?
        public var provisionedUploadKbps: Int64?
        public var staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate?
        public var vlanTag: Int64?

        public init(
            healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace.HealthCheckRate? = nil,
            loadBalanceInnerFlows: Bool? = nil,
            name: String? = nil,
            physport: Int64? = nil,
            priority: Int64? = nil,
            provisionedDownloadKbps: Int64? = nil,
            provisionedUploadKbps: Int64? = nil,
            staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate? = nil,
            vlanTag: Int64? = nil
        ) {
            self.healthCheckRate = healthCheckRate
            self.loadBalanceInnerFlows = loadBalanceInnerFlows
            self.name = name
            self.physport = physport
            self.priority = priority
            self.provisionedDownloadKbps = provisionedDownloadKbps
            self.provisionedUploadKbps = provisionedUploadKbps
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update.HealthCheckRate?
        public var loadBalanceInnerFlows: Bool?
        public var name: String?
        public var physport: Int64?
        public var priority: Int64?
        public var provisionedDownloadKbps: Int64?
        public var provisionedUploadKbps: Int64?
        public var staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate?
        public var vlanTag: Int64?

        public init(
            healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update.HealthCheckRate? = nil,
            loadBalanceInnerFlows: Bool? = nil,
            name: String? = nil,
            physport: Int64? = nil,
            priority: Int64? = nil,
            provisionedDownloadKbps: Int64? = nil,
            provisionedUploadKbps: Int64? = nil,
            staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate? = nil,
            vlanTag: Int64? = nil
        ) {
            self.healthCheckRate = healthCheckRate
            self.loadBalanceInnerFlows = loadBalanceInnerFlows
            self.name = name
            self.physport = physport
            self.priority = priority
            self.provisionedDownloadKbps = provisionedDownloadKbps
            self.provisionedUploadKbps = provisionedUploadKbps
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create.HealthCheckRate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "mid": .mid
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .mid: "mid"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create {
    public enum HealthCheckRate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace.HealthCheckRate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "mid": .mid
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .mid: "mid"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace {
    public enum HealthCheckRate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update.HealthCheckRate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "mid": .mid
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .mid: "mid"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update {
    public enum HealthCheckRate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sites: Sites.Interface, Sendable {
        public protocol Interface {
            var acls: CloudflareContracts8.Accounts.Magic.Sites.Acls { get }
            var appConfigs: CloudflareContracts8.Accounts.Magic.Sites.AppConfigs { get }
            var lans: CloudflareContracts8.Accounts.Magic.Sites.Lans { get }
            var netflowConfig: CloudflareContracts8.Accounts.Magic.Sites.NetflowConfig { get }
            var wans: CloudflareContracts8.Accounts.Magic.Sites.Wans { get }
            func list(accountId: String, _ query: CloudflareContracts8.Accounts.Magic.Sites.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.MagicSitesCollectionResponse
            func create(accountId: String, _ request: CloudflareContracts8.Accounts.Magic.Sites.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteSingleResponse
            func get(accountId: String, siteId: String, _ headers: CloudflareContracts8.Accounts.Magic.Sites.Request.GetHeaders) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteModifiedResponse
            func update(accountId: String, siteId: String, _ request: CloudflareContracts8.Accounts.Magic.Sites.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteModifiedResponse
            func delete(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicSiteDeletedResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        HTTP.Query.form(CloudflareContracts8.Accounts.Magic.Sites.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSitesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSitesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSiteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSiteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        HTTP.Header.record(CloudflareContracts8.Accounts.Magic.Sites.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSiteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSiteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSiteModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSiteModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSiteModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSiteModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSiteDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSiteDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var connectorid: String?

        public init(connectorid: String? = nil) {
            self.connectorid = connectorid
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var connectorId: String?
        public var description: String?
        public var haMode: Bool?
        public var location: Cloudflare.MagicSiteLocation?
        public var secondaryConnectorId: String?

        public init(name: String, connectorId: String? = nil, description: String? = nil, haMode: Bool? = nil, location: Cloudflare.MagicSiteLocation? = nil, secondaryConnectorId: String? = nil) {
            self.name = name
            self.connectorId = connectorId
            self.description = description
            self.haMode = haMode
            self.location = location
            self.secondaryConnectorId = secondaryConnectorId
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var connectorId: String?
        public var description: String?
        public var haMode: Bool?
        public var location: Cloudflare.MagicSiteLocation?
        public var name: String?
        public var secondaryConnectorId: String?

        public init(
            connectorId: String? = nil,
            description: String? = nil,
            haMode: Bool? = nil,
            location: Cloudflare.MagicSiteLocation? = nil,
            name: String? = nil,
            secondaryConnectorId: String? = nil
        ) {
            self.connectorId = connectorId
            self.description = description
            self.haMode = haMode
            self.location = location
            self.name = name
            self.secondaryConnectorId = secondaryConnectorId
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var connectorId: String?
        public var description: String?
        public var haMode: Bool?
        public var location: Cloudflare.MagicSiteLocation?
        public var name: String?
        public var secondaryConnectorId: String?

        public init(
            connectorId: String? = nil,
            description: String? = nil,
            haMode: Bool? = nil,
            location: Cloudflare.MagicSiteLocation? = nil,
            name: String? = nil,
            secondaryConnectorId: String? = nil
        ) {
            self.connectorId = connectorId
            self.description = description
            self.haMode = haMode
            self.location = location
            self.name = name
            self.secondaryConnectorId = secondaryConnectorId
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request.GetHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}
