public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveConfigCreateWithOrigin: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var origin: Cloudflare.HyperdriveHyperdriveOriginFull
        public var caching: Cloudflare.HyperdriveHyperdriveCachingCreate?
        public var mtls: Cloudflare.HyperdriveHyperdriveMtls?
        public var originConnectionLimit: Int64?
        public var startupOptions: [String: String]?
        public var integration: JSON?

        public init(
            name: String,
            origin: Cloudflare.HyperdriveHyperdriveOriginFull,
            caching: Cloudflare.HyperdriveHyperdriveCachingCreate? = nil,
            mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
            originConnectionLimit: Int64? = nil,
            startupOptions: [String: String]? = nil,
            integration: JSON? = nil
        ) {
            self.name = name
            self.origin = origin
            self.caching = caching
            self.mtls = mtls
            self.originConnectionLimit = originConnectionLimit
            self.startupOptions = startupOptions
            self.integration = integration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveConfigCreateWithIntegration: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var integration: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration
        public var caching: Cloudflare.HyperdriveHyperdriveCachingCreate?
        public var mtls: Cloudflare.HyperdriveHyperdriveMtls?
        public var originConnectionLimit: Int64?
        public var startupOptions: [String: String]?
        public var origin: JSON?

        public init(
            name: String,
            integration: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration,
            caching: Cloudflare.HyperdriveHyperdriveCachingCreate? = nil,
            mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
            originConnectionLimit: Int64? = nil,
            startupOptions: [String: String]? = nil,
            origin: JSON? = nil
        ) {
            self.name = name
            self.integration = integration
            self.caching = caching
            self.mtls = mtls
            self.originConnectionLimit = originConnectionLimit
            self.startupOptions = startupOptions
            self.origin = origin
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantsResponse: Hashable, Sendable, JSON.Coded {
        public var variants: Cloudflare.ImagesImageVariantPublicRequest?

        public init(variants: Cloudflare.ImagesImageVariantPublicRequest? = nil) {
            self.variants = variants
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantResponse: Hashable, Sendable, JSON.Coded {
        public var variant: Cloudflare.ImagesImageVariantDefinition?

        public init(variant: Cloudflare.ImagesImageVariantDefinition? = nil) {
            self.variant = variant
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPool: Hashable, Sendable, JSON.Coded {
        public var checkRegions: [Cloudflare.LoadBalancingPool.CheckRegions]?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var healthSources: [Cloudflare.LoadBalancingPool.HealthSources]?
        public var id: String?
        public var latitude: Double?
        public var loadShedding: Cloudflare.LoadBalancingLoadShedding?
        public var longitude: Double?
        public var minimumOrigins: Int64?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var monitor: String?
        public var monitorGroup: String?
        public var name: String?
        public var networks: [String]?
        public var notificationEmail: String?
        public var notificationFilter: Cloudflare.LoadBalancingNotificationFilter?
        public var originSteering: Cloudflare.LoadBalancingOriginSteering?
        public var origins: [Cloudflare.LoadBalancingOrigin]?

        public init(
            checkRegions: [Cloudflare.LoadBalancingPool.CheckRegions]? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            healthSources: [Cloudflare.LoadBalancingPool.HealthSources]? = nil,
            id: String? = nil,
            latitude: Double? = nil,
            loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
            longitude: Double? = nil,
            minimumOrigins: Int64? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            monitor: String? = nil,
            monitorGroup: String? = nil,
            name: String? = nil,
            networks: [String]? = nil,
            notificationEmail: String? = nil,
            notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
            originSteering: Cloudflare.LoadBalancingOriginSteering? = nil,
            origins: [Cloudflare.LoadBalancingOrigin]? = nil
        ) {
            self.checkRegions = checkRegions
            self.createdOn = createdOn
            self.description = description
            self.disabledAt = disabledAt
            self.enabled = enabled
            self.healthSources = healthSources
            self.id = id
            self.latitude = latitude
            self.loadShedding = loadShedding
            self.longitude = longitude
            self.minimumOrigins = minimumOrigins
            self.modifiedOn = modifiedOn
            self.monitor = monitor
            self.monitorGroup = monitorGroup
            self.name = name
            self.networks = networks
            self.notificationEmail = notificationEmail
            self.notificationFilter = notificationFilter
            self.originSteering = originSteering
            self.origins = origins
        }
    }
}

extension Cloudflare.LoadBalancingPool.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "SAS": .sas
            case "SEAS": .seas
            case "NEAS": .neas
            case "CHINA": .china
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .sas: "SAS"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .china: "CHINA"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingPool.HealthSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "regional": .regional
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .regional: "regional"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingPool {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case sas
        case seas
        case neas
        case china
        case allRegions
        case other(String)
    }
}

extension Cloudflare.LoadBalancingPool {
    public enum HealthSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case regional
        case global
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicInterconnect: Hashable, Sendable, JSON.Coded {
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicInterconnectBgpConfig?
        public var coloName: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var gre: Cloudflare.MagicInterconnect.Gre?
        public var healthCheck: Cloudflare.MagicInterconnectHealthCheck?
        public var id: String?
        public var interfaceAddress: String?
        public var interfaceAddress6: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mtu: Int64?
        public var name: String?
        public var version: String?
        public var virtualPortReservationId: String?

        public init(
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicInterconnectBgpConfig? = nil,
            coloName: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            gre: Cloudflare.MagicInterconnect.Gre? = nil,
            healthCheck: Cloudflare.MagicInterconnectHealthCheck? = nil,
            id: String? = nil,
            interfaceAddress: String? = nil,
            interfaceAddress6: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mtu: Int64? = nil,
            name: String? = nil,
            version: String? = nil,
            virtualPortReservationId: String? = nil
        ) {
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.coloName = coloName
            self.createdOn = createdOn
            self.description = description
            self.gre = gre
            self.healthCheck = healthCheck
            self.id = id
            self.interfaceAddress = interfaceAddress
            self.interfaceAddress6 = interfaceAddress6
            self.modifiedOn = modifiedOn
            self.mtu = mtu
            self.name = name
            self.version = version
            self.virtualPortReservationId = virtualPortReservationId
        }
    }
}

extension Cloudflare.MagicInterconnect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gre: Hashable, Sendable, JSON.Coded {
        public var cloudflareEndpoint: String?

        public init(cloudflareEndpoint: String? = nil) {
            self.cloudflareEndpoint = cloudflareEndpoint
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerEventsLatestGetResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var items: [Cloudflare.MconnTelemetryRecordedEvent]

        public init(count: Int64, items: [Cloudflare.MconnTelemetryRecordedEvent]) {
            self.count = count
            self.items = items
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicGreTunnel: Hashable, Sendable, JSON.Coded {
        public var cloudflareGreEndpoint: String
        public var customerGreEndpoint: String
        public var id: String
        public var interfaceAddress: String
        public var name: String
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicBgpConfig?
        public var bgpStatus: Cloudflare.MagicBgpStatusWithState?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mtu: Int64?
        public var ttl: Int64?

        public init(
            cloudflareGreEndpoint: String,
            customerGreEndpoint: String,
            id: String,
            interfaceAddress: String,
            name: String,
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicBgpConfig? = nil,
            bgpStatus: Cloudflare.MagicBgpStatusWithState? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mtu: Int64? = nil,
            ttl: Int64? = nil
        ) {
            self.cloudflareGreEndpoint = cloudflareGreEndpoint
            self.customerGreEndpoint = customerGreEndpoint
            self.id = id
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.bgpStatus = bgpStatus
            self.createdOn = createdOn
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.modifiedOn = modifiedOn
            self.mtu = mtu
            self.ttl = ttl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicIpsecTunnel: Hashable, Sendable, JSON.Coded {
        public var cloudflareEndpoint: String
        public var id: String
        public var interfaceAddress: String
        public var name: String
        public var allowNullCipher: Bool?
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicBgpConfig?
        public var bgpStatus: Cloudflare.MagicBgpStatusWithState?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities?
        public var customerEndpoint: String?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pskMetadata: Cloudflare.MagicPskMetadata?
        public var replayProtection: Bool?

        public init(
            cloudflareEndpoint: String,
            id: String,
            interfaceAddress: String,
            name: String,
            allowNullCipher: Bool? = nil,
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicBgpConfig? = nil,
            bgpStatus: Cloudflare.MagicBgpStatusWithState? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities? = nil,
            customerEndpoint: String? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pskMetadata: Cloudflare.MagicPskMetadata? = nil,
            replayProtection: Bool? = nil
        ) {
            self.cloudflareEndpoint = cloudflareEndpoint
            self.id = id
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.allowNullCipher = allowNullCipher
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.bgpStatus = bgpStatus
            self.createdOn = createdOn
            self.customRemoteIdentities = customRemoteIdentities
            self.customerEndpoint = customerEndpoint
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.modifiedOn = modifiedOn
            self.pskMetadata = pskMetadata
            self.replayProtection = replayProtection
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAcl: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var forwardLocally: Bool?
        public var id: String?
        @Named("lan_1")
        public var lan1: Cloudflare.MagicLanAclConfiguration?
        @Named("lan_2")
        public var lan2: Cloudflare.MagicLanAclConfiguration?
        public var name: String?
        public var protocols: [Cloudflare.MagicAcl.Protocols]?
        public var unidirectional: Bool?

        public init(
            description: String? = nil,
            forwardLocally: Bool? = nil,
            id: String? = nil,
            lan1: Cloudflare.MagicLanAclConfiguration? = nil,
            lan2: Cloudflare.MagicLanAclConfiguration? = nil,
            name: String? = nil,
            protocols: [Cloudflare.MagicAcl.Protocols]? = nil,
            unidirectional: Bool? = nil
        ) {
            self.description = description
            self.forwardLocally = forwardLocally
            self.id = id
            self.lan1 = lan1
            self.lan2 = lan2
            self.name = name
            self.protocols = protocols
            self.unidirectional = unidirectional
        }
    }
}

extension Cloudflare.MagicAcl.Protocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicAcl {
    public enum Protocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case icmp
        case other(String)
    }
}

extension Cloudflare {
    public enum ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult: Hashable, Sendable, JSON.Coded {
        indirect case upload(Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Upload)
        indirect case object(Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Object)
        case other(JSON)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["repository", "upload"]) {
                    return .upload(try Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Upload.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["repository"]) { return .object(try Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .upload(let value): try Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Upload.coder.json(value)
                case .object(let value): try Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository
        public var upload: Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials

        public init(repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository, upload: Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials) {
            self.repository = repository
            self.upload = upload
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository

        public init(repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository) {
            self.repository = repository
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepositoryDetail: Hashable, Sendable, JSON.Coded {
        public var repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository
        public var scans: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan]

        public init(repository: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository, scans: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan]) {
            self.repository = repository
            self.scans = scans
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqRelayConfig: Hashable, Sendable, JSON.Coded {
        public var upstreams: Cloudflare.MoqUpstreams?

        public init(upstreams: Cloudflare.MoqUpstreams? = nil) {
            self.upstreams = upstreams
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneSetupFlow: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool
        public var description: String
        public var id: String
        public var name: String
        public var steps: [Cloudflare.OneSetupFlowStep]
        public var supportedEnvironments: [String]
        public var authConfig: Cloudflare.OneAuthConfig?

        public init(default: Bool, description: String, id: String, name: String, steps: [Cloudflare.OneSetupFlowStep], supportedEnvironments: [String], authConfig: Cloudflare.OneAuthConfig? = nil) {
            self.`default` = `default`
            self.description = description
            self.id = id
            self.name = name
            self.steps = steps
            self.supportedEnvironments = supportedEnvironments
            self.authConfig = authConfig
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthUserGrant: Hashable, Sendable, JSON.Coded {
        public var permissions: [Cloudflare.OneOAuthUserPermission]
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var assetType: String?
        public var id: String?

        public init(permissions: [Cloudflare.OneOAuthUserPermission], assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, assetType: String? = nil, id: String? = nil) {
            self.permissions = permissions
            self.assetId = assetId
            self.assetType = assetType
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthAppDetail: Hashable, Sendable, JSON.Coded {
        public var appliesToAllUsers: Bool
        public var id: String
        public var name: String
        public var permissionCount: Int64
        public var permissions: [Cloudflare.OneOAuthPermission]
        public var userCount: Int64
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var publisher: String?

        public init(
            appliesToAllUsers: Bool,
            id: String,
            name: String,
            permissionCount: Int64,
            permissions: [Cloudflare.OneOAuthPermission],
            userCount: Int64,
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            publisher: String? = nil
        ) {
            self.appliesToAllUsers = appliesToAllUsers
            self.id = id
            self.name = name
            self.permissionCount = permissionCount
            self.permissions = permissions
            self.userCount = userCount
            self.clientId = clientId
            self.createdAt = createdAt
            self.enabled = enabled
            self.publisher = publisher
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUOperatorUsageStats: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsDataPoint]
        public var interval: Cloudflare.PayPerCrawlPPUOperatorUsageStats.Interval
        public var publishers: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsPublisher]
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totals: Cloudflare.PayPerCrawlPPUOperatorUsageStatsTotals
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsDataPoint],
            interval: Cloudflare.PayPerCrawlPPUOperatorUsageStats.Interval,
            publishers: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsPublisher],
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totals: Cloudflare.PayPerCrawlPPUOperatorUsageStatsTotals,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.interval = interval
            self.publishers = publishers
            self.since = since
            self.totals = totals
            self.until = until
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Cloudflare.PayPerCrawlPPUOperatorUsageStats.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hour": .hour
            case "day": .day
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hour: "hour"
        case .day: "day"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUOperatorUsageStats {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hour
        case day
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUDeals: Hashable, Sendable, JSON.Coded {
        public var deals: [Cloudflare.PayPerCrawlPPUDeal]

        public init(deals: [Cloudflare.PayPerCrawlPPUDeal]) {
            self.deals = deals
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlEnabledPublishersResult: Hashable, Sendable, JSON.Coded {
        public var publishers: [Cloudflare.PayPerCrawlEnabledPublisher]
        public var cursor: String?

        public init(publishers: [Cloudflare.PayPerCrawlEnabledPublisher], cursor: String? = nil) {
            self.publishers = publishers
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUPublisherUsageStats: Hashable, Sendable, JSON.Coded {
        public var accumulated: Cloudflare.PayPerCrawlPPUPublisherBalanceAccumulated
        public var buyers: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsBuyer]
        public var data: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsDataPoint]
        public var incoming: Cloudflare.PayPerCrawlPPUPublisherBalanceAmount
        public var interval: Cloudflare.PayPerCrawlPPUPublisherUsageStats.Interval
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totals: Cloudflare.PayPerCrawlPPUOperatorUsageStatsTotals
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accumulated: Cloudflare.PayPerCrawlPPUPublisherBalanceAccumulated,
            buyers: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsBuyer],
            data: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsDataPoint],
            incoming: Cloudflare.PayPerCrawlPPUPublisherBalanceAmount,
            interval: Cloudflare.PayPerCrawlPPUPublisherUsageStats.Interval,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totals: Cloudflare.PayPerCrawlPPUOperatorUsageStatsTotals,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accumulated = accumulated
            self.buyers = buyers
            self.data = data
            self.incoming = incoming
            self.interval = interval
            self.since = since
            self.totals = totals
            self.until = until
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherUsageStats.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hour": .hour
            case "day": .day
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hour: "hour"
        case .day: "day"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherUsageStats {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hour
        case day
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSettings: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ReportSettings.TypeValue
        public var value: Cloudflare.Input

        public init(value: Cloudflare.Input) {
            self.value = value
            self.type = .applicationSecurityReportV1
        }

        private init(type: Cloudflare.ReportSettings.TypeValue, value: Cloudflare.Input) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.ReportSettings.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ReportSettings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationSecurityReportV1 = "application_security_report_v1"
    }
}

extension Cloudflare {
    public enum ListsItem: Hashable, Sendable, JSON.Coded {
        indirect case listsListItemIpFull(Cloudflare.ListsListItemIpFull)
        indirect case listsListItemHostnameFull(Cloudflare.ListsListItemHostnameFull)
        indirect case listsListItemRedirectFull(Cloudflare.ListsListItemRedirectFull)
        indirect case listsListItemAsnFull(Cloudflare.ListsListItemAsnFull)
        case other(JSON)
    }
}

extension Cloudflare.ListsItem {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["ip", "id", "created_on", "modified_on"]) { return .listsListItemIpFull(try Cloudflare.ListsListItemIpFull.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname", "id", "created_on", "modified_on"]) {
                    return .listsListItemHostnameFull(try Cloudflare.ListsListItemHostnameFull.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["redirect", "id", "created_on", "modified_on"]) {
                    return .listsListItemRedirectFull(try Cloudflare.ListsListItemRedirectFull.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["asn", "id", "created_on", "modified_on"]) { return .listsListItemAsnFull(try Cloudflare.ListsListItemAsnFull.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listsListItemIpFull(let value): try Cloudflare.ListsListItemIpFull.coder.json(value)
                case .listsListItemHostnameFull(let value): try Cloudflare.ListsListItemHostnameFull.coder.json(value)
                case .listsListItemRedirectFull(let value): try Cloudflare.ListsListItemRedirectFull.coder.json(value)
                case .listsListItemAsnFull(let value): try Cloudflare.ListsListItemAsnFull.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
