public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayReferencingRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayDnsResolverSettingsV4: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var port: Int64?
        public var routeThroughPrivateNetwork: Bool?
        public var vnetId: String?

        public init(ip: String, port: Int64? = nil, routeThroughPrivateNetwork: Bool? = nil, vnetId: String? = nil) {
            self.ip = ip
            self.port = port
            self.routeThroughPrivateNetwork = routeThroughPrivateNetwork
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayDnsResolverSettingsV6: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var port: Int64?
        public var routeThroughPrivateNetwork: Bool?
        public var vnetId: String?

        public init(ip: String, port: Int64? = nil, routeThroughPrivateNetwork: Bool? = nil, vnetId: String? = nil) {
            self.ip = ip
            self.port = port
            self.routeThroughPrivateNetwork = routeThroughPrivateNetwork
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.Account?
        public var action: Cloudflare.AaaAuditLogAction?
        public var actor: Cloudflare.AaaAuditLogsV2.Actor?
        public var id: String?
        public var raw: Cloudflare.AaaAuditLogRaw?
        public var resource: Cloudflare.Resource2?
        public var zone: Cloudflare.Account?

        public init(
            account: Cloudflare.Account? = nil,
            action: Cloudflare.AaaAuditLogAction? = nil,
            actor: Cloudflare.AaaAuditLogsV2.Actor? = nil,
            id: String? = nil,
            raw: Cloudflare.AaaAuditLogRaw? = nil,
            resource: Cloudflare.Resource2? = nil,
            zone: Cloudflare.Account? = nil
        ) {
            self.account = account
            self.action = action
            self.actor = actor
            self.id = id
            self.raw = raw
            self.resource = resource
            self.zone = zone
        }
    }
}

extension Cloudflare.AaaAuditLogsV2.Actor.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "api_key": .apiKey
            case "api_token": .apiToken
            case "dash": .dash
            case "oauth": .oauth
            case "origin_ca_key": .originCaKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .apiKey: "api_key"
        case .apiToken: "api_token"
        case .dash: "dash"
        case .oauth: "oauth"
        case .originCaKey: "origin_ca_key"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogsV2.Actor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "cloudflare_admin": .cloudflareAdmin
            case "delegated_service": .delegatedService
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .cloudflareAdmin: "cloudflare_admin"
        case .delegatedService: "delegated_service"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogsV2.Actor {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case apiKey
        case apiToken
        case dash
        case oauth
        case originCaKey
        case other(String)
    }
}

extension Cloudflare.AaaAuditLogsV2.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case cloudflareAdmin
        case delegatedService
        case system
        case user
        case other(String)
    }
}

extension Cloudflare.AaaAuditLogsV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var context: Cloudflare.AaaAuditLogsV2.Actor.Context?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?
        public var ipAddress: String?
        public var tokenId: String?
        public var tokenName: String?
        public var type: Cloudflare.AaaAuditLogsV2.Actor.TypeValue?

        public init(
            context: Cloudflare.AaaAuditLogsV2.Actor.Context? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            id: String? = nil,
            ipAddress: String? = nil,
            tokenId: String? = nil,
            tokenName: String? = nil,
            type: Cloudflare.AaaAuditLogsV2.Actor.TypeValue? = nil
        ) {
            self.context = context
            self.email = email
            self.id = id
            self.ipAddress = ipAddress
            self.tokenId = tokenId
            self.tokenName = tokenName
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAnalyticsStreamUsageDataPoint: Hashable, Sendable, JSON.Coded {
        @Named("streamMinutesViewed")
        public var streamMinutesViewed: Int64?
        public var ts: Int64?

        public init(streamMinutesViewed: Int64? = nil, ts: Int64? = nil) {
            self.streamMinutesViewed = streamMinutesViewed
            self.ts = ts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var id: String?
        public var lastName: String?
        public var twoFactorAuthenticationEnabled: Bool?

        public init(email: String, firstName: String? = nil, id: String? = nil, lastName: String? = nil, twoFactorAuthenticationEnabled: Bool? = nil) {
            self.email = email
            self.firstName = firstName
            self.id = id
            self.lastName = lastName
            self.twoFactorAuthenticationEnabled = twoFactorAuthenticationEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesAssociationObject: Hashable, Sendable, JSON.Coded {
        public var service: String?
        public var status: String?

        public init(service: String? = nil, status: String? = nil) {
            self.service = service
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateObject3: Hashable, Sendable, JSON.Coded {
        public var ca: Bool?
        public var certificates: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        public var name: String?
        public var serialNumber: String?
        public var signature: String?
        public var type: Cloudflare.TlsCertificatesAndHostnamesCertificateObject3.TypeValue?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            ca: Bool? = nil,
            certificates: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            name: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            type: Cloudflare.TlsCertificatesAndHostnamesCertificateObject3.TypeValue? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.ca = ca
            self.certificates = certificates
            self.expiresOn = expiresOn
            self.id = id
            self.issuer = issuer
            self.name = name
            self.serialNumber = serialNumber
            self.signature = signature
            self.type = type
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateObject3.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "gateway_managed": .gatewayManaged
            case "access_managed": .accessManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .gatewayManaged: "gateway_managed"
        case .accessManaged: "access_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateObject3 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case gatewayManaged
        case accessManaged
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilitySpanLink: Hashable, Sendable, JSON.Coded {
        @Named("spanId")
        public var spanId: String
        @Named("traceId")
        public var traceId: String

        public init(spanId: String, traceId: String) {
            self.spanId = spanId
            self.traceId = traceId
        }
    }
}

extension Cloudflare {
    public enum WorkersKvAny: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case object(JSON)
        indirect case list([Cloudflare.WorkersKvAny])
        case other(JSON)
    }
}

extension Cloudflare.WorkersKvAny {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.WorkersKvAny.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.WorkersKvAny.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTeamnet: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var network: String?
        public var tunType: Cloudflare.TunnelTeamnet.TunType?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tunnelName: String?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var virtualNetworkName: String?

        public init(
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            network: String? = nil,
            tunType: Cloudflare.TunnelTeamnet.TunType? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tunnelName: String? = nil,
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            virtualNetworkName: String? = nil
        ) {
            self.comment = comment
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.network = network
            self.tunType = tunType
            self.tunnelId = tunnelId
            self.tunnelName = tunnelName
            self.virtualNetworkId = virtualNetworkId
            self.virtualNetworkName = virtualNetworkName
        }
    }
}

extension Cloudflare.TunnelTeamnet.TunType {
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

extension Cloudflare.TunnelTeamnet {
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
    public struct TunnelRoute: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var network: String?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            network: String? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.comment = comment
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.network = network
            self.tunnelId = tunnelId
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelVirtualNetwork: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isDefaultNetwork: Bool
        public var name: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            comment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDefaultNetwork: Bool,
            name: String,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.comment = comment
            self.createdAt = createdAt
            self.id = id
            self.isDefaultNetwork = isDefaultNetwork
            self.name = name
            self.deletedAt = deletedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeVectorListItem: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaCredentialSets: Hashable, Sendable, JSON.Coded {
        public var attacker: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var owner: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(attacker: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, owner: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attacker = attacker
            self.owner = owner
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRecord: Hashable, Sendable, JSON.Coded {
        public var canonical: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hostname: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            canonical: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hostname: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.canonical = canonical
            self.createdAt = createdAt
            self.hostname = hostname
            self.id = id
            self.tunnelId = tunnelId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelMeshVipEntry: Hashable, Sendable, JSON.Coded {
        public var address: String

        public init(address: String) {
            self.address = address
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindAi: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindAi.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .ai
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindAi.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindAi.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindAi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ai
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindAiSearch: Hashable, Sendable, JSON.Coded {
        public var instanceName: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindAiSearch.TypeValue
        public var namespace: String?

        public init(instanceName: String, name: String, namespace: String? = nil) {
            self.instanceName = instanceName
            self.name = name
            self.namespace = namespace
            self.type = .aiSearch
        }

        private init(instanceName: String, name: String, type: Cloudflare.WorkersBindingKindAiSearch.TypeValue, namespace: String?) {
            self.instanceName = instanceName
            self.name = name
            self.type = type
            self.namespace = namespace
        }
    }
}

extension Cloudflare.WorkersBindingKindAiSearch.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindAiSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiSearch = "ai_search"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindAiSearchNamespace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String
        public let type: Cloudflare.WorkersBindingKindAiSearchNamespace.TypeValue

        public init(name: String, namespace: String) {
            self.name = name
            self.namespace = namespace
            self.type = .aiSearchNamespace
        }

        private init(name: String, namespace: String, type: Cloudflare.WorkersBindingKindAiSearchNamespace.TypeValue) {
            self.name = name
            self.namespace = namespace
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindAiSearchNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindAiSearchNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiSearchNamespace = "ai_search_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindMessaging: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String
        public let type: Cloudflare.WorkersBindingKindMessaging.TypeValue

        public init(name: String, namespace: String) {
            self.name = name
            self.namespace = namespace
            self.type = .messaging
        }

        private init(name: String, namespace: String, type: Cloudflare.WorkersBindingKindMessaging.TypeValue) {
            self.name = name
            self.namespace = namespace
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindMessaging.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindMessaging {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messaging
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindAnalyticsEngine: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindAnalyticsEngine.TypeValue

        public init(dataset: String, name: String) {
            self.dataset = dataset
            self.name = name
            self.type = .analyticsEngine
        }

        private init(dataset: String, name: String, type: Cloudflare.WorkersBindingKindAnalyticsEngine.TypeValue) {
            self.dataset = dataset
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindAnalyticsEngine.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindAnalyticsEngine {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analyticsEngine = "analytics_engine"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindArtifacts: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String
        public let type: Cloudflare.WorkersBindingKindArtifacts.TypeValue

        public init(name: String, namespace: String) {
            self.name = name
            self.namespace = namespace
            self.type = .artifacts
        }

        private init(name: String, namespace: String, type: Cloudflare.WorkersBindingKindArtifacts.TypeValue) {
            self.name = name
            self.namespace = namespace
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindArtifacts.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindArtifacts {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case artifacts
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindAssets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindAssets.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .assets
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindAssets.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindAssets.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindAssets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assets
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindBrowser: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindBrowser.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .browser
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindBrowser.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindBrowser.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindBrowser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browser
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindD1: Hashable, Sendable, JSON.Coded {
        public var databaseId: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindD1.TypeValue
        public var id: String?

        public init(databaseId: String, name: String, id: String? = nil) {
            self.databaseId = databaseId
            self.name = name
            self.id = id
            self.type = .d1
        }

        private init(databaseId: String, name: String, type: Cloudflare.WorkersBindingKindD1.TypeValue, id: String?) {
            self.databaseId = databaseId
            self.name = name
            self.type = type
            self.id = id
        }
    }
}

extension Cloudflare.WorkersBindingKindD1.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindD1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case d1
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindDataBlob: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var part: String
        public let type: Cloudflare.WorkersBindingKindDataBlob.TypeValue

        public init(name: String, part: String) {
            self.name = name
            self.part = part
            self.type = .dataBlob
        }

        private init(name: String, part: String, type: Cloudflare.WorkersBindingKindDataBlob.TypeValue) {
            self.name = name
            self.part = part
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindDataBlob.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindDataBlob {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataBlob = "data_blob"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindDurableObjectNamespace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindDurableObjectNamespace.TypeValue
        public var className: String?
        public var dispatchNamespace: String?
        public var environment: String?
        public var namespaceId: String?
        public var scriptName: String?

        public init(name: String, className: String? = nil, dispatchNamespace: String? = nil, environment: String? = nil, namespaceId: String? = nil, scriptName: String? = nil) {
            self.name = name
            self.className = className
            self.dispatchNamespace = dispatchNamespace
            self.environment = environment
            self.namespaceId = namespaceId
            self.scriptName = scriptName
            self.type = .durableObjectNamespace
        }

        private init(
            name: String,
            type: Cloudflare.WorkersBindingKindDurableObjectNamespace.TypeValue,
            className: String?,
            dispatchNamespace: String?,
            environment: String?,
            namespaceId: String?,
            scriptName: String?
        ) {
            self.name = name
            self.type = type
            self.className = className
            self.dispatchNamespace = dispatchNamespace
            self.environment = environment
            self.namespaceId = namespaceId
            self.scriptName = scriptName
        }
    }
}

extension Cloudflare.WorkersBindingKindDurableObjectNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindDurableObjectNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObjectNamespace = "durable_object_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindHyperdrive: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindHyperdrive.TypeValue

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .hyperdrive
        }

        private init(id: String, name: String, type: Cloudflare.WorkersBindingKindHyperdrive.TypeValue) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindHyperdrive.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindHyperdrive {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hyperdrive
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindInherit: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindInherit.TypeValue
        public var oldName: String?
        public var versionId: String?

        public init(name: String, oldName: String? = nil, versionId: String? = nil) {
            self.name = name
            self.oldName = oldName
            self.versionId = versionId
            self.type = .inherit
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindInherit.TypeValue, oldName: String?, versionId: String?) {
            self.name = name
            self.type = type
            self.oldName = oldName
            self.versionId = versionId
        }
    }
}

extension Cloudflare.WorkersBindingKindInherit.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindInherit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindImages: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindImages.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .images
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindImages.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindImages.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindImages {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case images
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindJson: Hashable, Sendable, JSON.Coded {
        public var json: JSON
        public var name: String
        public let type: Cloudflare.WorkersBindingKindJson.TypeValue

        public init(json: JSON, name: String) {
            self.json = json
            self.name = name
            self.type = .json
        }

        private init(json: JSON, name: String, type: Cloudflare.WorkersBindingKindJson.TypeValue) {
            self.json = json
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindJson.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindJson {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindKvNamespace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespaceId: String
        public let type: Cloudflare.WorkersBindingKindKvNamespace.TypeValue

        public init(name: String, namespaceId: String) {
            self.name = name
            self.namespaceId = namespaceId
            self.type = .kvNamespace
        }

        private init(name: String, namespaceId: String, type: Cloudflare.WorkersBindingKindKvNamespace.TypeValue) {
            self.name = name
            self.namespaceId = namespaceId
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindKvNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindKvNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kvNamespace = "kv_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindMedia: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindMedia.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .media
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindMedia.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindMedia.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindMedia {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case media
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindMtlsCertificate: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindMtlsCertificate.TypeValue

        public init(certificateId: String, name: String) {
            self.certificateId = certificateId
            self.name = name
            self.type = .mtlsCertificate
        }

        private init(certificateId: String, name: String, type: Cloudflare.WorkersBindingKindMtlsCertificate.TypeValue) {
            self.certificateId = certificateId
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindMtlsCertificate.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindMtlsCertificate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mtlsCertificate = "mtls_certificate"
    }
}
