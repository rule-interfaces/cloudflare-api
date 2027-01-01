public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_5
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTunnelClient: Hashable, Sendable, JSON.Coded {
        public var arch: String?
        public var configVersion: Int64?
        public var conns: [Cloudflare.TunnelSchemasConnection]?
        public var features: [String]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        public init(
            arch: String? = nil,
            configVersion: Int64? = nil,
            conns: [Cloudflare.TunnelSchemasConnection]? = nil,
            features: [String]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.arch = arch
            self.configVersion = configVersion
            self.conns = conns
            self.features = features
            self.id = id
            self.runAt = runAt
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelCfdTunnel: Hashable, Sendable, JSON.Coded {
        public var accountTag: String?
        public var configSrc: Cloudflare.TunnelCfdTunnel.ConfigSrc?
        public var connections: [Cloudflare.TunnelSchemasConnection]?
        public var connsActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var connsInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var name: String?
        public var remoteConfig: Bool?
        public var status: Cloudflare.TunnelCfdTunnel.Status?
        public var tunType: Cloudflare.TunnelCfdTunnel.TunType?

        public init(
            accountTag: String? = nil,
            configSrc: Cloudflare.TunnelCfdTunnel.ConfigSrc? = nil,
            connections: [Cloudflare.TunnelSchemasConnection]? = nil,
            connsActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            connsInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            remoteConfig: Bool? = nil,
            status: Cloudflare.TunnelCfdTunnel.Status? = nil,
            tunType: Cloudflare.TunnelCfdTunnel.TunType? = nil
        ) {
            self.accountTag = accountTag
            self.configSrc = configSrc
            self.connections = connections
            self.connsActiveAt = connsActiveAt
            self.connsInactiveAt = connsInactiveAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.metadata = metadata
            self.name = name
            self.remoteConfig = remoteConfig
            self.status = status
            self.tunType = tunType
        }
    }
}

extension Cloudflare.TunnelCfdTunnel.ConfigSrc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelCfdTunnel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "degraded": .degraded
            case "healthy": .healthy
            case "down": .down
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .degraded: "degraded"
        case .healthy: "healthy"
        case .down: "down"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelCfdTunnel.TunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cfd_tunnel": .cfdTunnel
            case "warp_connector": .warpConnector
            case "warp": .warp
            case "magic": .magic
            case "ip_sec": .ipSec
            case "gre": .gre
            case "cni": .cni
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfdTunnel: "cfd_tunnel"
        case .warpConnector: "warp_connector"
        case .warp: "warp"
        case .magic: "magic"
        case .ipSec: "ip_sec"
        case .gre: "gre"
        case .cni: "cni"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelCfdTunnel {
    public enum ConfigSrc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case cloudflare
        case other(String)
    }
}

extension Cloudflare.TunnelCfdTunnel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case degraded
        case healthy
        case down
        case other(String)
    }
}

extension Cloudflare.TunnelCfdTunnel {
    public enum TunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfdTunnel
        case warpConnector
        case warp
        case magic
        case ipSec
        case gre
        case cni
        case other(String)
    }
}

extension Cloudflare {
    public enum ZeroTrustGatewayAppTypes: Hashable, Sendable, JSON.Coded {
        indirect case zeroTrustGatewayApplication(Cloudflare.ZeroTrustGatewayApplication)
        indirect case zeroTrustGatewayApplicationType(Cloudflare.ZeroTrustGatewayApplicationType)
        case other(JSON)
    }
}

extension Cloudflare.ZeroTrustGatewayAppTypes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zeroTrustGatewayApplication(try Cloudflare.ZeroTrustGatewayApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .zeroTrustGatewayApplicationType(try Cloudflare.ZeroTrustGatewayApplicationType.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zeroTrustGatewayApplication(let value): try Cloudflare.ZeroTrustGatewayApplication.coder.json(value)
                case .zeroTrustGatewayApplicationType(let value): try Cloudflare.ZeroTrustGatewayApplicationType.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCategories: Hashable, Sendable, JSON.Coded {
        public var beta: Bool?
        public var `class`: Cloudflare.ZeroTrustGatewayCategories.Class?
        public var description: String?
        public var id: Int64?
        public var name: String?
        public var subcategories: [Cloudflare.ZeroTrustGatewaySubcategory]?

        public init(
            beta: Bool? = nil,
            class: Cloudflare.ZeroTrustGatewayCategories.Class? = nil,
            description: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            subcategories: [Cloudflare.ZeroTrustGatewaySubcategory]? = nil
        ) {
            self.beta = beta
            self.`class` = `class`
            self.description = description
            self.id = id
            self.name = name
            self.subcategories = subcategories
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCategories.Class {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "premium": .premium
            case "blocked": .blocked
            case "removalPending": .removalPending
            case "noBlock": .noBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .premium: "premium"
        case .blocked: "blocked"
        case .removalPending: "removalPending"
        case .noBlock: "noBlock"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCategories {
    public enum Class: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case premium
        case blocked
        case removalPending
        case noBlock
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCsvOperation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: Cloudflare.ZeroTrustGatewayCsvOperationData?
        public var id: String?
        public var operationType: String?
        public var processingError: String?
        public var result: String?
        public var status: Cloudflare.ZeroTrustGatewayCsvOperation.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: Cloudflare.ZeroTrustGatewayCsvOperationData? = nil,
            id: String? = nil,
            operationType: String? = nil,
            processingError: String? = nil,
            result: String? = nil,
            status: Cloudflare.ZeroTrustGatewayCsvOperation.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.data = data
            self.id = id
            self.operationType = operationType
            self.processingError = processingError
            self.result = result
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCsvOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCsvOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayDohEndpoint: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var networks: [Cloudflare.ZeroTrustGatewayIpNetwork]?
        public var requireToken: Bool?

        public init(enabled: Bool? = nil, networks: [Cloudflare.ZeroTrustGatewayIpNetwork]? = nil, requireToken: Bool? = nil) {
            self.enabled = enabled
            self.networks = networks
            self.requireToken = requireToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayDotEndpoint: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var networks: [Cloudflare.ZeroTrustGatewayIpNetwork]?

        public init(enabled: Bool? = nil, networks: [Cloudflare.ZeroTrustGatewayIpNetwork]? = nil) {
            self.enabled = enabled
            self.networks = networks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayIpv6Endpoint: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var networks: [Cloudflare.ZeroTrustGatewayIpv6Network]?

        public init(enabled: Bool? = nil, networks: [Cloudflare.ZeroTrustGatewayIpv6Network]? = nil) {
            self.enabled = enabled
            self.networks = networks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayGatewayAccountLoggingSettings: Hashable, Sendable, JSON.Coded {
        public var redactPii: Bool?
        public var settingsByRuleType: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings.SettingsByRuleType?

        public init(redactPii: Bool? = nil, settingsByRuleType: Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings.SettingsByRuleType? = nil) {
            self.redactPii = redactPii
            self.settingsByRuleType = settingsByRuleType
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsByRuleType: Hashable, Sendable, JSON.Coded {
        public var dns: Cloudflare.ZeroTrustGatewayAccountLogOptions?
        public var http: Cloudflare.ZeroTrustGatewayAccountLogOptions?
        public var l4: Cloudflare.ZeroTrustGatewayAccountLogOptions?

        public init(dns: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil, http: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil, l4: Cloudflare.ZeroTrustGatewayAccountLogOptions? = nil) {
            self.dns = dns
            self.http = http
            self.l4 = l4
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayProfile: Hashable, Sendable, JSON.Coded {
        public var compatibleFilters: [Cloudflare.ZeroTrustGatewayProfile.CompatibleFilters]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var expression: String
        public var id: String
        public var name: String
        public var section: Cloudflare.ZeroTrustGatewayProfile.Section
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var referencingCount: Cloudflare.ZeroTrustGatewayReferencingCount?

        public init(
            compatibleFilters: [Cloudflare.ZeroTrustGatewayProfile.CompatibleFilters],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            expression: String,
            id: String,
            name: String,
            section: Cloudflare.ZeroTrustGatewayProfile.Section,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            referencingCount: Cloudflare.ZeroTrustGatewayReferencingCount? = nil
        ) {
            self.compatibleFilters = compatibleFilters
            self.createdAt = createdAt
            self.description = description
            self.expression = expression
            self.id = id
            self.name = name
            self.section = section
            self.updatedAt = updatedAt
            self.referencingCount = referencingCount
        }
    }
}

extension Cloudflare.ZeroTrustGatewayProfile.CompatibleFilters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "dns": .dns
            case "dns_resolver": .dnsResolver
            case "l4": .l4
            case "egress": .egress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .dns: "dns"
        case .dnsResolver: "dns_resolver"
        case .l4: "l4"
        case .egress: "egress"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayProfile.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "traffic": .traffic
            case "identity": .identity
            case "device_posture": .devicePosture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .traffic: "traffic"
        case .identity: "identity"
        case .devicePosture: "device_posture"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayProfile {
    public enum CompatibleFilters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case dns
        case dnsResolver
        case l4
        case egress
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayProfile {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case traffic
        case identity
        case devicePosture
        case other(String)
    }
}

extension Cloudflare {
    public enum ZeroTrustGatewayProxyEndpoints: Hashable, Sendable, JSON.Coded {
        indirect case zeroTrustGatewayProxyEndpointIp(Cloudflare.ZeroTrustGatewayProxyEndpointIp)
        indirect case zeroTrustGatewayProxyEndpointIdentity(Cloudflare.ZeroTrustGatewayProxyEndpointIdentity)
        case other(JSON)
    }
}

extension Cloudflare.ZeroTrustGatewayProxyEndpoints {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("identity") { return .zeroTrustGatewayProxyEndpointIdentity(try Cloudflare.ZeroTrustGatewayProxyEndpointIdentity.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("ip") { return .zeroTrustGatewayProxyEndpointIp(try Cloudflare.ZeroTrustGatewayProxyEndpointIp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zeroTrustGatewayProxyEndpointIp(let value): try Cloudflare.ZeroTrustGatewayProxyEndpointIp.coder.json(value)
                case .zeroTrustGatewayProxyEndpointIdentity(let value): try Cloudflare.ZeroTrustGatewayProxyEndpointIdentity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelWarpConnectorTunnel: Hashable, Sendable, JSON.Coded {
        public var accountTag: String?
        public var connections: [Cloudflare.TunnelSchemasConnection]?
        public var connsActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var connsInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var name: String?
        public var status: Cloudflare.TunnelWarpConnectorTunnel.Status?
        public var tunType: Cloudflare.TunnelWarpConnectorTunnel.TunType?

        public init(
            accountTag: String? = nil,
            connections: [Cloudflare.TunnelSchemasConnection]? = nil,
            connsActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            connsInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            status: Cloudflare.TunnelWarpConnectorTunnel.Status? = nil,
            tunType: Cloudflare.TunnelWarpConnectorTunnel.TunType? = nil
        ) {
            self.accountTag = accountTag
            self.connections = connections
            self.connsActiveAt = connsActiveAt
            self.connsInactiveAt = connsInactiveAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.metadata = metadata
            self.name = name
            self.status = status
            self.tunType = tunType
        }
    }
}

extension Cloudflare.TunnelWarpConnectorTunnel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "degraded": .degraded
            case "healthy": .healthy
            case "down": .down
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .degraded: "degraded"
        case .healthy: "healthy"
        case .down: "down"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelWarpConnectorTunnel.TunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cfd_tunnel": .cfdTunnel
            case "warp_connector": .warpConnector
            case "warp": .warp
            case "magic": .magic
            case "ip_sec": .ipSec
            case "gre": .gre
            case "cni": .cni
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfdTunnel: "cfd_tunnel"
        case .warpConnector: "warp_connector"
        case .warp: "warp"
        case .magic: "magic"
        case .ipSec: "ip_sec"
        case .gre: "gre"
        case .cni: "cni"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelWarpConnectorTunnel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case degraded
        case healthy
        case down
        case other(String)
    }
}

extension Cloudflare.TunnelWarpConnectorTunnel {
    public enum TunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfdTunnel
        case warpConnector
        case warp
        case magic
        case ipSec
        case gre
        case cni
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomWaitingroom: Hashable, Sendable, JSON.Coded {
        public var additionalRoutes: [Cloudflare.WaitingroomWaitingroom.AdditionalRoutes]?
        public var cookieAttributes: Cloudflare.WaitingroomCookieAttributes?
        public var cookieSuffix: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customPageHtml: String?
        public var defaultTemplateLanguage: Cloudflare.WaitingroomWaitingroom.DefaultTemplateLanguage?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var enabledOriginCommands: [String]?
        public var host: String?
        public var id: String?
        public var jsonResponseEnabled: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var newUsersPerMinute: Int64?
        public var nextEventPrequeueStartTime: String?
        public var nextEventStartTime: String?
        public var path: String?
        public var queueAll: Bool?
        public var queueingMethod: Cloudflare.WaitingroomWaitingroom.QueueingMethod?
        public var queueingStatusCode: Int64?
        public var sessionDuration: Int64?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?
        public var turnstileAction: Cloudflare.WaitingroomWaitingroom.TurnstileAction?
        public var turnstileMode: Cloudflare.WaitingroomWaitingroom.TurnstileMode?

        public init(
            additionalRoutes: [Cloudflare.WaitingroomWaitingroom.AdditionalRoutes]? = nil,
            cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
            cookieSuffix: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customPageHtml: String? = nil,
            defaultTemplateLanguage: Cloudflare.WaitingroomWaitingroom.DefaultTemplateLanguage? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            enabledOriginCommands: [String]? = nil,
            host: String? = nil,
            id: String? = nil,
            jsonResponseEnabled: Bool? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            newUsersPerMinute: Int64? = nil,
            nextEventPrequeueStartTime: String? = nil,
            nextEventStartTime: String? = nil,
            path: String? = nil,
            queueAll: Bool? = nil,
            queueingMethod: Cloudflare.WaitingroomWaitingroom.QueueingMethod? = nil,
            queueingStatusCode: Int64? = nil,
            sessionDuration: Int64? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil,
            turnstileAction: Cloudflare.WaitingroomWaitingroom.TurnstileAction? = nil,
            turnstileMode: Cloudflare.WaitingroomWaitingroom.TurnstileMode? = nil
        ) {
            self.additionalRoutes = additionalRoutes
            self.cookieAttributes = cookieAttributes
            self.cookieSuffix = cookieSuffix
            self.createdOn = createdOn
            self.customPageHtml = customPageHtml
            self.defaultTemplateLanguage = defaultTemplateLanguage
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.enabledOriginCommands = enabledOriginCommands
            self.host = host
            self.id = id
            self.jsonResponseEnabled = jsonResponseEnabled
            self.modifiedOn = modifiedOn
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.nextEventPrequeueStartTime = nextEventPrequeueStartTime
            self.nextEventStartTime = nextEventStartTime
            self.path = path
            self.queueAll = queueAll
            self.queueingMethod = queueingMethod
            self.queueingStatusCode = queueingStatusCode
            self.sessionDuration = sessionDuration
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom.DefaultTemplateLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            case "nl-NL": .nlNl
            case "pl-PL": .plPl
            case "id-ID": .idId
            case "tr-TR": .trTr
            case "ar-EG": .arEg
            case "ru-RU": .ruRu
            case "fa-IR": .faIr
            case "bg-BG": .bgBg
            case "hr-HR": .hrHr
            case "cs-CZ": .csCz
            case "da-DK": .daDk
            case "fi-FI": .fiFi
            case "lt-LT": .ltLt
            case "lv-LV": .lvLv
            case "ms-MY": .msMy
            case "nb-NO": .nbNo
            case "ro-RO": .roRo
            case "el-GR": .elGr
            case "he-IL": .heIl
            case "hi-IN": .hiIn
            case "hu-HU": .huHu
            case "sr-BA": .srBa
            case "sk-SK": .skSk
            case "sl-SI": .slSi
            case "sv-SE": .svSe
            case "tl-PH": .tlPh
            case "th-TH": .thTh
            case "uk-UA": .ukUa
            case "vi-VN": .viVn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .nlNl: "nl-NL"
        case .plPl: "pl-PL"
        case .idId: "id-ID"
        case .trTr: "tr-TR"
        case .arEg: "ar-EG"
        case .ruRu: "ru-RU"
        case .faIr: "fa-IR"
        case .bgBg: "bg-BG"
        case .hrHr: "hr-HR"
        case .csCz: "cs-CZ"
        case .daDk: "da-DK"
        case .fiFi: "fi-FI"
        case .ltLt: "lt-LT"
        case .lvLv: "lv-LV"
        case .msMy: "ms-MY"
        case .nbNo: "nb-NO"
        case .roRo: "ro-RO"
        case .elGr: "el-GR"
        case .heIl: "he-IL"
        case .hiIn: "hi-IN"
        case .huHu: "hu-HU"
        case .srBa: "sr-BA"
        case .skSk: "sk-SK"
        case .slSi: "sl-SI"
        case .svSe: "sv-SE"
        case .tlPh: "tl-PH"
        case .thTh: "th-TH"
        case .ukUa: "uk-UA"
        case .viVn: "vi-VN"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom.QueueingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fifo": .fifo
            case "random": .random
            case "passthrough": .passthrough
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "fifo"
        case .random: "random"
        case .passthrough: "passthrough"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom.TurnstileAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "infinite_queue": .infiniteQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .infiniteQueue: "infinite_queue"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom.TurnstileMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "invisible": .invisible
            case "visible_non_interactive": .visibleNonInteractive
            case "visible_managed": .visibleManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .invisible: "invisible"
        case .visibleNonInteractive: "visible_non_interactive"
        case .visibleManaged: "visible_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalRoutes: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var path: String?

        public init(host: String? = nil, path: String? = nil) {
            self.host = host
            self.path = path
        }
    }
}

extension Cloudflare.WaitingroomWaitingroom {
    public enum DefaultTemplateLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case nlNl
        case plPl
        case idId
        case trTr
        case arEg
        case ruRu
        case faIr
        case bgBg
        case hrHr
        case csCz
        case daDk
        case fiFi
        case ltLt
        case lvLv
        case msMy
        case nbNo
        case roRo
        case elGr
        case heIl
        case hiIn
        case huHu
        case srBa
        case skSk
        case slSi
        case svSe
        case tlPh
        case thTh
        case ukUa
        case viVn
        case other(String)
    }
}

extension Cloudflare.WaitingroomWaitingroom {
    public enum QueueingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case random
        case passthrough
        case reject
        case other(String)
    }
}

extension Cloudflare.WaitingroomWaitingroom {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension Cloudflare.WaitingroomWaitingroom {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}
