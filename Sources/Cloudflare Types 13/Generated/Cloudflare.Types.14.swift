public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcScheduledApplication: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var configuration: Cloudflare.CcUserDeploymentConfiguration
        public var createdAt: String
        public var id: String
        public var instances: Int64
        public var name: String
        public let schedulingPolicy: Cloudflare.CcScheduledApplication.SchedulingPolicy
        public var updatedAt: String
        public var version: Int64
        public var activeRolloutId: String?
        public var constraints: Cloudflare.CcApplicationConstraints?
        public var durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId?
        public var health: Cloudflare.CcApplicationHealth?
        public var maxInstances: Int64?
        public var observability: Cloudflare.CcApplicationObservability?
        public var rolloutActiveGracePeriod: Int64?

        public init(
            accountId: String,
            configuration: Cloudflare.CcUserDeploymentConfiguration,
            createdAt: String,
            id: String,
            instances: Int64,
            name: String,
            updatedAt: String,
            version: Int64,
            activeRolloutId: String? = nil,
            constraints: Cloudflare.CcApplicationConstraints? = nil,
            durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId? = nil,
            health: Cloudflare.CcApplicationHealth? = nil,
            maxInstances: Int64? = nil,
            observability: Cloudflare.CcApplicationObservability? = nil,
            rolloutActiveGracePeriod: Int64? = nil
        ) {
            self.accountId = accountId
            self.configuration = configuration
            self.createdAt = createdAt
            self.id = id
            self.instances = instances
            self.name = name
            self.updatedAt = updatedAt
            self.version = version
            self.activeRolloutId = activeRolloutId
            self.constraints = constraints
            self.durableObjects = durableObjects
            self.health = health
            self.maxInstances = maxInstances
            self.observability = observability
            self.rolloutActiveGracePeriod = rolloutActiveGracePeriod
            self.schedulingPolicy = .`default`
        }

        private init(
            accountId: String,
            configuration: Cloudflare.CcUserDeploymentConfiguration,
            createdAt: String,
            id: String,
            instances: Int64,
            name: String,
            schedulingPolicy: Cloudflare.CcScheduledApplication.SchedulingPolicy,
            updatedAt: String,
            version: Int64,
            activeRolloutId: String?,
            constraints: Cloudflare.CcApplicationConstraints?,
            durableObjects: Cloudflare.CcDurableObjectsConfigurationNamespaceId?,
            health: Cloudflare.CcApplicationHealth?,
            maxInstances: Int64?,
            observability: Cloudflare.CcApplicationObservability?,
            rolloutActiveGracePeriod: Int64?
        ) {
            self.accountId = accountId
            self.configuration = configuration
            self.createdAt = createdAt
            self.id = id
            self.instances = instances
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.updatedAt = updatedAt
            self.version = version
            self.activeRolloutId = activeRolloutId
            self.constraints = constraints
            self.durableObjects = durableObjects
            self.health = health
            self.maxInstances = maxInstances
            self.observability = observability
            self.rolloutActiveGracePeriod = rolloutActiveGracePeriod
        }
    }
}

extension Cloudflare.CcScheduledApplication.SchedulingPolicy {
    public var description: String { rawValue }
}

extension Cloudflare.CcScheduledApplication {
    public enum SchedulingPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersCreateScheduledApplicationRequest: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.CcUserDeploymentConfiguration
        public var instances: Int64
        public var maxInstances: Int64
        public var name: String
        public let schedulingPolicy: Cloudflare.CcContainersCreateScheduledApplicationRequest.SchedulingPolicy
        public var constraints: Cloudflare.CcApplicationConstraints?
        public var durableObjects: Cloudflare.CcDurableObjectsConfiguration?
        public var observability: Cloudflare.CcApplicationObservability?
        public var rolloutActiveGracePeriod: Int64?

        public init(
            configuration: Cloudflare.CcUserDeploymentConfiguration,
            instances: Int64,
            maxInstances: Int64,
            name: String,
            constraints: Cloudflare.CcApplicationConstraints? = nil,
            durableObjects: Cloudflare.CcDurableObjectsConfiguration? = nil,
            observability: Cloudflare.CcApplicationObservability? = nil,
            rolloutActiveGracePeriod: Int64? = nil
        ) {
            self.configuration = configuration
            self.instances = instances
            self.maxInstances = maxInstances
            self.name = name
            self.constraints = constraints
            self.durableObjects = durableObjects
            self.observability = observability
            self.rolloutActiveGracePeriod = rolloutActiveGracePeriod
            self.schedulingPolicy = .`default`
        }

        private init(
            configuration: Cloudflare.CcUserDeploymentConfiguration,
            instances: Int64,
            maxInstances: Int64,
            name: String,
            schedulingPolicy: Cloudflare.CcContainersCreateScheduledApplicationRequest.SchedulingPolicy,
            constraints: Cloudflare.CcApplicationConstraints?,
            durableObjects: Cloudflare.CcDurableObjectsConfiguration?,
            observability: Cloudflare.CcApplicationObservability?,
            rolloutActiveGracePeriod: Int64?
        ) {
            self.configuration = configuration
            self.instances = instances
            self.maxInstances = maxInstances
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.constraints = constraints
            self.durableObjects = durableObjects
            self.observability = observability
            self.rolloutActiveGracePeriod = rolloutActiveGracePeriod
        }
    }
}

extension Cloudflare.CcContainersCreateScheduledApplicationRequest.SchedulingPolicy {
    public var description: String { rawValue }
}

extension Cloudflare.CcContainersCreateScheduledApplicationRequest {
    public enum SchedulingPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitTargetResult: Hashable, Sendable, JSON.Coded {
        public var colos: [Cloudflare.MagicTransitColoResult]?
        public var target: String?

        public init(colos: [Cloudflare.MagicTransitColoResult]? = nil, target: String? = nil) {
            self.colos = colos
            self.target = target
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayLocations: Hashable, Sendable, JSON.Coded {
        public var clientDefault: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dns64Enabled: Bool?
        public var dnsDestinationIpsId: String?
        public var dnsDestinationIpv6BlockId: String?
        public var dohSubdomain: String?
        public var ecsSupport: Bool?
        public var endpoints: Cloudflare.ZeroTrustGatewayEndpoints?
        public var id: String?
        public var ip: String?
        public var ipv4Destination: String?
        public var ipv4DestinationBackup: String?
        public var maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl?
        public var name: String?
        public var networks: [Cloudflare.ZeroTrustGatewayIpv4Network]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientDefault: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dns64Enabled: Bool? = nil,
            dnsDestinationIpsId: String? = nil,
            dnsDestinationIpv6BlockId: String? = nil,
            dohSubdomain: String? = nil,
            ecsSupport: Bool? = nil,
            endpoints: Cloudflare.ZeroTrustGatewayEndpoints? = nil,
            id: String? = nil,
            ip: String? = nil,
            ipv4Destination: String? = nil,
            ipv4DestinationBackup: String? = nil,
            maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl? = nil,
            name: String? = nil,
            networks: [Cloudflare.ZeroTrustGatewayIpv4Network]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientDefault = clientDefault
            self.createdAt = createdAt
            self.dns64Enabled = dns64Enabled
            self.dnsDestinationIpsId = dnsDestinationIpsId
            self.dnsDestinationIpv6BlockId = dnsDestinationIpv6BlockId
            self.dohSubdomain = dohSubdomain
            self.ecsSupport = ecsSupport
            self.endpoints = endpoints
            self.id = id
            self.ip = ip
            self.ipv4Destination = ipv4Destination
            self.ipv4DestinationBackup = ipv4DestinationBackup
            self.maxTtl = maxTtl
            self.name = name
            self.networks = networks
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingLoadBalancer: Hashable, Sendable, JSON.Coded {
        public var adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting?
        public var countryPools: [String: [String]]?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultPools: [String]?
        public var description: String?
        public var enabled: Bool?
        public var fallbackPool: String?
        public var id: String?
        public var locationStrategy: Cloudflare.LoadBalancingLocationStrategy?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var networks: [String]?
        public var poolSets: [Cloudflare.LoadBalancingPoolSet]?
        public var popPools: [String: [String]]?
        public var proxied: Bool?
        public var randomSteering: Cloudflare.LoadBalancingRandomSteering?
        public var regionPools: [String: [String]]?
        public var rules: [Cloudflare.LoadBalancingLoadBalancer.Rules]?
        public var sessionAffinity: Cloudflare.LoadBalancingLoadBalancer.SessionAffinity?
        public var sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes?
        public var sessionAffinityTtl: Int64?
        public var steeringPolicy: Cloudflare.LoadBalancingLoadBalancer.SteeringPolicy?
        public var ttl: Int64?
        public var zoneName: String?

        public init(
            adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
            countryPools: [String: [String]]? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultPools: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            fallbackPool: String? = nil,
            id: String? = nil,
            locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            networks: [String]? = nil,
            poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
            popPools: [String: [String]]? = nil,
            proxied: Bool? = nil,
            randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
            regionPools: [String: [String]]? = nil,
            rules: [Cloudflare.LoadBalancingLoadBalancer.Rules]? = nil,
            sessionAffinity: Cloudflare.LoadBalancingLoadBalancer.SessionAffinity? = nil,
            sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
            sessionAffinityTtl: Int64? = nil,
            steeringPolicy: Cloudflare.LoadBalancingLoadBalancer.SteeringPolicy? = nil,
            ttl: Int64? = nil,
            zoneName: String? = nil
        ) {
            self.adaptiveRouting = adaptiveRouting
            self.countryPools = countryPools
            self.createdOn = createdOn
            self.defaultPools = defaultPools
            self.description = description
            self.enabled = enabled
            self.fallbackPool = fallbackPool
            self.id = id
            self.locationStrategy = locationStrategy
            self.modifiedOn = modifiedOn
            self.name = name
            self.networks = networks
            self.poolSets = poolSets
            self.popPools = popPools
            self.proxied = proxied
            self.randomSteering = randomSteering
            self.regionPools = regionPools
            self.rules = rules
            self.sessionAffinity = sessionAffinity
            self.sessionAffinityAttributes = sessionAffinityAttributes
            self.sessionAffinityTtl = sessionAffinityTtl
            self.steeringPolicy = steeringPolicy
            self.ttl = ttl
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancer.SessionAffinity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "cookie": .cookie
            case "ip_cookie": .ipCookie
            case "header": .header
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .cookie: "cookie"
        case .ipCookie: "ip_cookie"
        case .header: "header"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancer.SteeringPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "geo": .geo
            case "random": .random
            case "dynamic_latency": .dynamicLatency
            case "proximity": .proximity
            case "least_outstanding_requests": .leastOutstandingRequests
            case "least_connections": .leastConnections
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .geo: "geo"
        case .random: "random"
        case .dynamicLatency: "dynamic_latency"
        case .proximity: "proximity"
        case .leastOutstandingRequests: "least_outstanding_requests"
        case .leastConnections: "least_connections"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var condition: String?
        public var disabled: Bool?
        public var fixedResponse: Cloudflare.LoadBalancingFixedResponse?
        public var name: String?
        public var overrides: Cloudflare.LoadBalancingRuleOverrides?
        public var priority: Int64?
        public var terminates: Bool?

        public init(
            condition: String? = nil,
            disabled: Bool? = nil,
            fixedResponse: Cloudflare.LoadBalancingFixedResponse? = nil,
            name: String? = nil,
            overrides: Cloudflare.LoadBalancingRuleOverrides? = nil,
            priority: Int64? = nil,
            terminates: Bool? = nil
        ) {
            self.condition = condition
            self.disabled = disabled
            self.fixedResponse = fixedResponse
            self.name = name
            self.overrides = overrides
            self.priority = priority
            self.terminates = terminates
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancer {
    public enum SessionAffinity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cookie
        case ipCookie
        case header
        case other(String)
    }
}

extension Cloudflare.LoadBalancingLoadBalancer {
    public enum SteeringPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case geo
        case random
        case dynamicLatency
        case proximity
        case leastOutstandingRequests
        case leastConnections
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshot: Hashable, Sendable, JSON.Coded {
        public var countReclaimFailures: Double
        public var countReclaimedPaths: Double
        public var countRecordFailed: Double
        public var countTransmitFailures: Double
        public var t: Double
        public var v: String
        public var bonds: [Cloudflare.MconnTelemetrySnapshotBond]?
        public var cpuCount: Double?
        @Named("cpu_pressure_10s")
        public var cpuPressure10S: Double?
        @Named("cpu_pressure_300s")
        public var cpuPressure300S: Double?
        @Named("cpu_pressure_60s")
        public var cpuPressure60S: Double?
        public var cpuPressureTotalUs: Double?
        public var cpuTimeGuestMs: Double?
        public var cpuTimeGuestNiceMs: Double?
        public var cpuTimeIdleMs: Double?
        public var cpuTimeIowaitMs: Double?
        public var cpuTimeIrqMs: Double?
        public var cpuTimeNiceMs: Double?
        public var cpuTimeSoftirqMs: Double?
        public var cpuTimeStealMs: Double?
        public var cpuTimeSystemMs: Double?
        public var cpuTimeUserMs: Double?
        public var delta: Double?
        public var dhcpLeases: [Cloudflare.MconnTelemetrySnapshotDhcpLease]?
        public var disks: [Cloudflare.MconnTelemetrySnapshotDisk]?
        public var epsilon: Double?
        public var haState: String?
        public var haValue: Double?
        public var interfaces: [Cloudflare.MconnTelemetrySnapshotInterface]?
        @Named("io_pressure_full_10s")
        public var ioPressureFull10S: Double?
        @Named("io_pressure_full_300s")
        public var ioPressureFull300S: Double?
        @Named("io_pressure_full_60s")
        public var ioPressureFull60S: Double?
        public var ioPressureFullTotalUs: Double?
        @Named("io_pressure_some_10s")
        public var ioPressureSome10S: Double?
        @Named("io_pressure_some_300s")
        public var ioPressureSome300S: Double?
        @Named("io_pressure_some_60s")
        public var ioPressureSome60S: Double?
        public var ioPressureSomeTotalUs: Double?
        public var kernelBtime: Double?
        public var kernelCtxt: Double?
        public var kernelProcesses: Double?
        public var kernelProcessesBlocked: Double?
        public var kernelProcessesRunning: Double?
        @Named("load_average_15m")
        public var loadAverage15M: Double?
        @Named("load_average_1m")
        public var loadAverage1M: Double?
        @Named("load_average_5m")
        public var loadAverage5M: Double?
        public var loadAverageCur: Double?
        public var loadAverageMax: Double?
        public var memoryActiveBytes: Double?
        public var memoryAnonHugepagesBytes: Double?
        public var memoryAnonPagesBytes: Double?
        public var memoryAvailableBytes: Double?
        public var memoryBounceBytes: Double?
        public var memoryBuffersBytes: Double?
        public var memoryCachedBytes: Double?
        public var memoryCmaFreeBytes: Double?
        public var memoryCmaTotalBytes: Double?
        public var memoryCommitLimitBytes: Double?
        public var memoryCommittedAsBytes: Double?
        public var memoryDirtyBytes: Double?
        public var memoryFreeBytes: Double?
        public var memoryHighFreeBytes: Double?
        public var memoryHighTotalBytes: Double?
        public var memoryHugepagesFree: Double?
        public var memoryHugepagesRsvd: Double?
        public var memoryHugepagesSurp: Double?
        public var memoryHugepagesTotal: Double?
        public var memoryHugepagesizeBytes: Double?
        public var memoryInactiveBytes: Double?
        public var memoryKReclaimableBytes: Double?
        public var memoryKernelStackBytes: Double?
        public var memoryLowFreeBytes: Double?
        public var memoryLowTotalBytes: Double?
        public var memoryMappedBytes: Double?
        public var memoryPageTablesBytes: Double?
        public var memoryPerCpuBytes: Double?
        @Named("memory_pressure_full_10s")
        public var memoryPressureFull10S: Double?
        @Named("memory_pressure_full_300s")
        public var memoryPressureFull300S: Double?
        @Named("memory_pressure_full_60s")
        public var memoryPressureFull60S: Double?
        public var memoryPressureFullTotalUs: Double?
        @Named("memory_pressure_some_10s")
        public var memoryPressureSome10S: Double?
        @Named("memory_pressure_some_300s")
        public var memoryPressureSome300S: Double?
        @Named("memory_pressure_some_60s")
        public var memoryPressureSome60S: Double?
        public var memoryPressureSomeTotalUs: Double?
        public var memorySReclaimableBytes: Double?
        public var memorySUnreclaimBytes: Double?
        public var memorySecondaryPageTablesBytes: Double?
        public var memoryShmemBytes: Double?
        public var memoryShmemHugepagesBytes: Double?
        public var memoryShmemPmdMappedBytes: Double?
        public var memorySlabBytes: Double?
        public var memorySwapCachedBytes: Double?
        public var memorySwapFreeBytes: Double?
        public var memorySwapTotalBytes: Double?
        public var memoryTotalBytes: Double?
        public var memoryVmallocChunkBytes: Double?
        public var memoryVmallocTotalBytes: Double?
        public var memoryVmallocUsedBytes: Double?
        public var memoryWritebackBytes: Double?
        public var memoryWritebackTmpBytes: Double?
        public var memoryZSwapBytes: Double?
        public var memoryZSwappedBytes: Double?
        public var mounts: [Cloudflare.MconnTelemetrySnapshotMount]?
        public var netdevs: [Cloudflare.MconnTelemetrySnapshotNetdev]?
        public var platform: String?
        public var qdiscs: [Cloudflare.MconnTelemetrySnapshotQdisc]?
        public var routes: [Cloudflare.MconnTelemetrySnapshotRoute]?
        public var siteId: String?
        public var snmpIcmpInAddrMaskReps: Double?
        public var snmpIcmpInAddrMasks: Double?
        public var snmpIcmpInCsumErrors: Double?
        public var snmpIcmpInDestUnreachs: Double?
        public var snmpIcmpInEchoReps: Double?
        public var snmpIcmpInEchos: Double?
        public var snmpIcmpInErrors: Double?
        public var snmpIcmpInMsgs: Double?
        public var snmpIcmpInParmProbs: Double?
        public var snmpIcmpInRedirects: Double?
        public var snmpIcmpInSrcQuenchs: Double?
        public var snmpIcmpInTimeExcds: Double?
        public var snmpIcmpInTimestampReps: Double?
        public var snmpIcmpInTimestamps: Double?
        public var snmpIcmpOutAddrMaskReps: Double?
        public var snmpIcmpOutAddrMasks: Double?
        public var snmpIcmpOutDestUnreachs: Double?
        public var snmpIcmpOutEchoReps: Double?
        public var snmpIcmpOutEchos: Double?
        public var snmpIcmpOutErrors: Double?
        public var snmpIcmpOutMsgs: Double?
        public var snmpIcmpOutParmProbs: Double?
        public var snmpIcmpOutRedirects: Double?
        public var snmpIcmpOutSrcQuenchs: Double?
        public var snmpIcmpOutTimeExcds: Double?
        public var snmpIcmpOutTimestampReps: Double?
        public var snmpIcmpOutTimestamps: Double?
        public var snmpIpDefaultTtl: Double?
        public var snmpIpForwDatagrams: Double?
        public var snmpIpForwardingEnabled: Bool?
        public var snmpIpFragCreates: Double?
        public var snmpIpFragFails: Double?
        public var snmpIpFragOks: Double?
        public var snmpIpInAddrErrors: Double?
        public var snmpIpInDelivers: Double?
        public var snmpIpInDiscards: Double?
        public var snmpIpInHdrErrors: Double?
        public var snmpIpInReceives: Double?
        public var snmpIpInUnknownProtos: Double?
        public var snmpIpOutDiscards: Double?
        public var snmpIpOutNoRoutes: Double?
        public var snmpIpOutRequests: Double?
        public var snmpIpReasmFails: Double?
        public var snmpIpReasmOks: Double?
        public var snmpIpReasmReqds: Double?
        public var snmpIpReasmTimeout: Double?
        public var snmpTcpActiveOpens: Double?
        public var snmpTcpAttemptFails: Double?
        public var snmpTcpCurrEstab: Double?
        public var snmpTcpEstabResets: Double?
        public var snmpTcpInCsumErrors: Double?
        public var snmpTcpInErrs: Double?
        public var snmpTcpInSegs: Double?
        public var snmpTcpMaxConn: Double?
        public var snmpTcpOutRsts: Double?
        public var snmpTcpOutSegs: Double?
        public var snmpTcpPassiveOpens: Double?
        public var snmpTcpRetransSegs: Double?
        public var snmpTcpRtoMax: Double?
        public var snmpTcpRtoMin: Double?
        public var snmpUdpInDatagrams: Double?
        public var snmpUdpInErrors: Double?
        public var snmpUdpNoPorts: Double?
        public var snmpUdpOutDatagrams: Double?
        public var systemBootTimeS: Double?
        public var thermals: [Cloudflare.MconnTelemetrySnapshotThermal]?
        public var tunnels: [Cloudflare.MconnTelemetrySnapshotTunnel]?
        public var uptimeIdleMs: Double?
        public var uptimeTotalMs: Double?

        @inline(never)
        public init(
            countReclaimFailures: Double,
            countReclaimedPaths: Double,
            countRecordFailed: Double,
            countTransmitFailures: Double,
            t: Double,
            v: String,
            bonds: [Cloudflare.MconnTelemetrySnapshotBond]? = nil,
            cpuCount: Double? = nil,
            cpuPressure10S: Double? = nil,
            cpuPressure300S: Double? = nil,
            cpuPressure60S: Double? = nil,
            cpuPressureTotalUs: Double? = nil,
            cpuTimeGuestMs: Double? = nil,
            cpuTimeGuestNiceMs: Double? = nil,
            cpuTimeIdleMs: Double? = nil,
            cpuTimeIowaitMs: Double? = nil,
            cpuTimeIrqMs: Double? = nil,
            cpuTimeNiceMs: Double? = nil,
            cpuTimeSoftirqMs: Double? = nil,
            cpuTimeStealMs: Double? = nil,
            cpuTimeSystemMs: Double? = nil,
            cpuTimeUserMs: Double? = nil,
            delta: Double? = nil,
            dhcpLeases: [Cloudflare.MconnTelemetrySnapshotDhcpLease]? = nil,
            disks: [Cloudflare.MconnTelemetrySnapshotDisk]? = nil,
            epsilon: Double? = nil,
            haState: String? = nil,
            haValue: Double? = nil,
            interfaces: [Cloudflare.MconnTelemetrySnapshotInterface]? = nil,
            ioPressureFull10S: Double? = nil,
            ioPressureFull300S: Double? = nil,
            ioPressureFull60S: Double? = nil,
            ioPressureFullTotalUs: Double? = nil,
            ioPressureSome10S: Double? = nil,
            ioPressureSome300S: Double? = nil,
            ioPressureSome60S: Double? = nil,
            ioPressureSomeTotalUs: Double? = nil,
            kernelBtime: Double? = nil,
            kernelCtxt: Double? = nil,
            kernelProcesses: Double? = nil,
            kernelProcessesBlocked: Double? = nil,
            kernelProcessesRunning: Double? = nil,
            loadAverage15M: Double? = nil,
            loadAverage1M: Double? = nil,
            loadAverage5M: Double? = nil,
            loadAverageCur: Double? = nil,
            loadAverageMax: Double? = nil,
            memoryActiveBytes: Double? = nil,
            memoryAnonHugepagesBytes: Double? = nil,
            memoryAnonPagesBytes: Double? = nil,
            memoryAvailableBytes: Double? = nil,
            memoryBounceBytes: Double? = nil,
            memoryBuffersBytes: Double? = nil,
            memoryCachedBytes: Double? = nil,
            memoryCmaFreeBytes: Double? = nil,
            memoryCmaTotalBytes: Double? = nil,
            memoryCommitLimitBytes: Double? = nil,
            memoryCommittedAsBytes: Double? = nil,
            memoryDirtyBytes: Double? = nil,
            memoryFreeBytes: Double? = nil,
            memoryHighFreeBytes: Double? = nil,
            memoryHighTotalBytes: Double? = nil,
            memoryHugepagesFree: Double? = nil,
            memoryHugepagesRsvd: Double? = nil,
            memoryHugepagesSurp: Double? = nil,
            memoryHugepagesTotal: Double? = nil,
            memoryHugepagesizeBytes: Double? = nil,
            memoryInactiveBytes: Double? = nil,
            memoryKReclaimableBytes: Double? = nil,
            memoryKernelStackBytes: Double? = nil,
            memoryLowFreeBytes: Double? = nil,
            memoryLowTotalBytes: Double? = nil,
            memoryMappedBytes: Double? = nil,
            memoryPageTablesBytes: Double? = nil,
            memoryPerCpuBytes: Double? = nil,
            memoryPressureFull10S: Double? = nil,
            memoryPressureFull300S: Double? = nil,
            memoryPressureFull60S: Double? = nil,
            memoryPressureFullTotalUs: Double? = nil,
            memoryPressureSome10S: Double? = nil,
            memoryPressureSome300S: Double? = nil,
            memoryPressureSome60S: Double? = nil,
            memoryPressureSomeTotalUs: Double? = nil,
            memorySReclaimableBytes: Double? = nil,
            memorySUnreclaimBytes: Double? = nil,
            memorySecondaryPageTablesBytes: Double? = nil,
            memoryShmemBytes: Double? = nil,
            memoryShmemHugepagesBytes: Double? = nil,
            memoryShmemPmdMappedBytes: Double? = nil,
            memorySlabBytes: Double? = nil,
            memorySwapCachedBytes: Double? = nil,
            memorySwapFreeBytes: Double? = nil,
            memorySwapTotalBytes: Double? = nil,
            memoryTotalBytes: Double? = nil,
            memoryVmallocChunkBytes: Double? = nil,
            memoryVmallocTotalBytes: Double? = nil,
            memoryVmallocUsedBytes: Double? = nil,
            memoryWritebackBytes: Double? = nil,
            memoryWritebackTmpBytes: Double? = nil,
            memoryZSwapBytes: Double? = nil,
            memoryZSwappedBytes: Double? = nil,
            mounts: [Cloudflare.MconnTelemetrySnapshotMount]? = nil,
            netdevs: [Cloudflare.MconnTelemetrySnapshotNetdev]? = nil,
            platform: String? = nil,
            qdiscs: [Cloudflare.MconnTelemetrySnapshotQdisc]? = nil,
            routes: [Cloudflare.MconnTelemetrySnapshotRoute]? = nil,
            siteId: String? = nil,
            snmpIcmpInAddrMaskReps: Double? = nil,
            snmpIcmpInAddrMasks: Double? = nil,
            snmpIcmpInCsumErrors: Double? = nil,
            snmpIcmpInDestUnreachs: Double? = nil,
            snmpIcmpInEchoReps: Double? = nil,
            snmpIcmpInEchos: Double? = nil,
            snmpIcmpInErrors: Double? = nil,
            snmpIcmpInMsgs: Double? = nil,
            snmpIcmpInParmProbs: Double? = nil,
            snmpIcmpInRedirects: Double? = nil,
            snmpIcmpInSrcQuenchs: Double? = nil,
            snmpIcmpInTimeExcds: Double? = nil,
            snmpIcmpInTimestampReps: Double? = nil,
            snmpIcmpInTimestamps: Double? = nil,
            snmpIcmpOutAddrMaskReps: Double? = nil,
            snmpIcmpOutAddrMasks: Double? = nil,
            snmpIcmpOutDestUnreachs: Double? = nil,
            snmpIcmpOutEchoReps: Double? = nil,
            snmpIcmpOutEchos: Double? = nil,
            snmpIcmpOutErrors: Double? = nil,
            snmpIcmpOutMsgs: Double? = nil,
            snmpIcmpOutParmProbs: Double? = nil,
            snmpIcmpOutRedirects: Double? = nil,
            snmpIcmpOutSrcQuenchs: Double? = nil,
            snmpIcmpOutTimeExcds: Double? = nil,
            snmpIcmpOutTimestampReps: Double? = nil,
            snmpIcmpOutTimestamps: Double? = nil,
            snmpIpDefaultTtl: Double? = nil,
            snmpIpForwDatagrams: Double? = nil,
            snmpIpForwardingEnabled: Bool? = nil,
            snmpIpFragCreates: Double? = nil,
            snmpIpFragFails: Double? = nil,
            snmpIpFragOks: Double? = nil,
            snmpIpInAddrErrors: Double? = nil,
            snmpIpInDelivers: Double? = nil,
            snmpIpInDiscards: Double? = nil,
            snmpIpInHdrErrors: Double? = nil,
            snmpIpInReceives: Double? = nil,
            snmpIpInUnknownProtos: Double? = nil,
            snmpIpOutDiscards: Double? = nil,
            snmpIpOutNoRoutes: Double? = nil,
            snmpIpOutRequests: Double? = nil,
            snmpIpReasmFails: Double? = nil,
            snmpIpReasmOks: Double? = nil,
            snmpIpReasmReqds: Double? = nil,
            snmpIpReasmTimeout: Double? = nil,
            snmpTcpActiveOpens: Double? = nil,
            snmpTcpAttemptFails: Double? = nil,
            snmpTcpCurrEstab: Double? = nil,
            snmpTcpEstabResets: Double? = nil,
            snmpTcpInCsumErrors: Double? = nil,
            snmpTcpInErrs: Double? = nil,
            snmpTcpInSegs: Double? = nil,
            snmpTcpMaxConn: Double? = nil,
            snmpTcpOutRsts: Double? = nil,
            snmpTcpOutSegs: Double? = nil,
            snmpTcpPassiveOpens: Double? = nil,
            snmpTcpRetransSegs: Double? = nil,
            snmpTcpRtoMax: Double? = nil,
            snmpTcpRtoMin: Double? = nil,
            snmpUdpInDatagrams: Double? = nil,
            snmpUdpInErrors: Double? = nil,
            snmpUdpNoPorts: Double? = nil,
            snmpUdpOutDatagrams: Double? = nil,
            systemBootTimeS: Double? = nil,
            thermals: [Cloudflare.MconnTelemetrySnapshotThermal]? = nil,
            tunnels: [Cloudflare.MconnTelemetrySnapshotTunnel]? = nil,
            uptimeIdleMs: Double? = nil,
            uptimeTotalMs: Double? = nil
        ) {
            self.countReclaimFailures = countReclaimFailures
            self.countReclaimedPaths = countReclaimedPaths
            self.countRecordFailed = countRecordFailed
            self.countTransmitFailures = countTransmitFailures
            self.t = t
            self.v = v
            self.bonds = bonds
            self.cpuCount = cpuCount
            self.cpuPressure10S = cpuPressure10S
            self.cpuPressure300S = cpuPressure300S
            self.cpuPressure60S = cpuPressure60S
            self.cpuPressureTotalUs = cpuPressureTotalUs
            self.cpuTimeGuestMs = cpuTimeGuestMs
            self.cpuTimeGuestNiceMs = cpuTimeGuestNiceMs
            self.cpuTimeIdleMs = cpuTimeIdleMs
            self.cpuTimeIowaitMs = cpuTimeIowaitMs
            self.cpuTimeIrqMs = cpuTimeIrqMs
            self.cpuTimeNiceMs = cpuTimeNiceMs
            self.cpuTimeSoftirqMs = cpuTimeSoftirqMs
            self.cpuTimeStealMs = cpuTimeStealMs
            self.cpuTimeSystemMs = cpuTimeSystemMs
            self.cpuTimeUserMs = cpuTimeUserMs
            self.delta = delta
            self.dhcpLeases = dhcpLeases
            self.disks = disks
            self.epsilon = epsilon
            self.haState = haState
            self.haValue = haValue
            self.interfaces = interfaces
            self.ioPressureFull10S = ioPressureFull10S
            self.ioPressureFull300S = ioPressureFull300S
            self.ioPressureFull60S = ioPressureFull60S
            self.ioPressureFullTotalUs = ioPressureFullTotalUs
            self.ioPressureSome10S = ioPressureSome10S
            self.ioPressureSome300S = ioPressureSome300S
            self.ioPressureSome60S = ioPressureSome60S
            self.ioPressureSomeTotalUs = ioPressureSomeTotalUs
            self.kernelBtime = kernelBtime
            self.kernelCtxt = kernelCtxt
            self.kernelProcesses = kernelProcesses
            self.kernelProcessesBlocked = kernelProcessesBlocked
            self.kernelProcessesRunning = kernelProcessesRunning
            self.loadAverage15M = loadAverage15M
            self.loadAverage1M = loadAverage1M
            self.loadAverage5M = loadAverage5M
            self.loadAverageCur = loadAverageCur
            self.loadAverageMax = loadAverageMax
            self.memoryActiveBytes = memoryActiveBytes
            self.memoryAnonHugepagesBytes = memoryAnonHugepagesBytes
            self.memoryAnonPagesBytes = memoryAnonPagesBytes
            self.memoryAvailableBytes = memoryAvailableBytes
            self.memoryBounceBytes = memoryBounceBytes
            self.memoryBuffersBytes = memoryBuffersBytes
            self.memoryCachedBytes = memoryCachedBytes
            self.memoryCmaFreeBytes = memoryCmaFreeBytes
            self.memoryCmaTotalBytes = memoryCmaTotalBytes
            self.memoryCommitLimitBytes = memoryCommitLimitBytes
            self.memoryCommittedAsBytes = memoryCommittedAsBytes
            self.memoryDirtyBytes = memoryDirtyBytes
            self.memoryFreeBytes = memoryFreeBytes
            self.memoryHighFreeBytes = memoryHighFreeBytes
            self.memoryHighTotalBytes = memoryHighTotalBytes
            self.memoryHugepagesFree = memoryHugepagesFree
            self.memoryHugepagesRsvd = memoryHugepagesRsvd
            self.memoryHugepagesSurp = memoryHugepagesSurp
            self.memoryHugepagesTotal = memoryHugepagesTotal
            self.memoryHugepagesizeBytes = memoryHugepagesizeBytes
            self.memoryInactiveBytes = memoryInactiveBytes
            self.memoryKReclaimableBytes = memoryKReclaimableBytes
            self.memoryKernelStackBytes = memoryKernelStackBytes
            self.memoryLowFreeBytes = memoryLowFreeBytes
            self.memoryLowTotalBytes = memoryLowTotalBytes
            self.memoryMappedBytes = memoryMappedBytes
            self.memoryPageTablesBytes = memoryPageTablesBytes
            self.memoryPerCpuBytes = memoryPerCpuBytes
            self.memoryPressureFull10S = memoryPressureFull10S
            self.memoryPressureFull300S = memoryPressureFull300S
            self.memoryPressureFull60S = memoryPressureFull60S
            self.memoryPressureFullTotalUs = memoryPressureFullTotalUs
            self.memoryPressureSome10S = memoryPressureSome10S
            self.memoryPressureSome300S = memoryPressureSome300S
            self.memoryPressureSome60S = memoryPressureSome60S
            self.memoryPressureSomeTotalUs = memoryPressureSomeTotalUs
            self.memorySReclaimableBytes = memorySReclaimableBytes
            self.memorySUnreclaimBytes = memorySUnreclaimBytes
            self.memorySecondaryPageTablesBytes = memorySecondaryPageTablesBytes
            self.memoryShmemBytes = memoryShmemBytes
            self.memoryShmemHugepagesBytes = memoryShmemHugepagesBytes
            self.memoryShmemPmdMappedBytes = memoryShmemPmdMappedBytes
            self.memorySlabBytes = memorySlabBytes
            self.memorySwapCachedBytes = memorySwapCachedBytes
            self.memorySwapFreeBytes = memorySwapFreeBytes
            self.memorySwapTotalBytes = memorySwapTotalBytes
            self.memoryTotalBytes = memoryTotalBytes
            self.memoryVmallocChunkBytes = memoryVmallocChunkBytes
            self.memoryVmallocTotalBytes = memoryVmallocTotalBytes
            self.memoryVmallocUsedBytes = memoryVmallocUsedBytes
            self.memoryWritebackBytes = memoryWritebackBytes
            self.memoryWritebackTmpBytes = memoryWritebackTmpBytes
            self.memoryZSwapBytes = memoryZSwapBytes
            self.memoryZSwappedBytes = memoryZSwappedBytes
            self.mounts = mounts
            self.netdevs = netdevs
            self.platform = platform
            self.qdiscs = qdiscs
            self.routes = routes
            self.siteId = siteId
            self.snmpIcmpInAddrMaskReps = snmpIcmpInAddrMaskReps
            self.snmpIcmpInAddrMasks = snmpIcmpInAddrMasks
            self.snmpIcmpInCsumErrors = snmpIcmpInCsumErrors
            self.snmpIcmpInDestUnreachs = snmpIcmpInDestUnreachs
            self.snmpIcmpInEchoReps = snmpIcmpInEchoReps
            self.snmpIcmpInEchos = snmpIcmpInEchos
            self.snmpIcmpInErrors = snmpIcmpInErrors
            self.snmpIcmpInMsgs = snmpIcmpInMsgs
            self.snmpIcmpInParmProbs = snmpIcmpInParmProbs
            self.snmpIcmpInRedirects = snmpIcmpInRedirects
            self.snmpIcmpInSrcQuenchs = snmpIcmpInSrcQuenchs
            self.snmpIcmpInTimeExcds = snmpIcmpInTimeExcds
            self.snmpIcmpInTimestampReps = snmpIcmpInTimestampReps
            self.snmpIcmpInTimestamps = snmpIcmpInTimestamps
            self.snmpIcmpOutAddrMaskReps = snmpIcmpOutAddrMaskReps
            self.snmpIcmpOutAddrMasks = snmpIcmpOutAddrMasks
            self.snmpIcmpOutDestUnreachs = snmpIcmpOutDestUnreachs
            self.snmpIcmpOutEchoReps = snmpIcmpOutEchoReps
            self.snmpIcmpOutEchos = snmpIcmpOutEchos
            self.snmpIcmpOutErrors = snmpIcmpOutErrors
            self.snmpIcmpOutMsgs = snmpIcmpOutMsgs
            self.snmpIcmpOutParmProbs = snmpIcmpOutParmProbs
            self.snmpIcmpOutRedirects = snmpIcmpOutRedirects
            self.snmpIcmpOutSrcQuenchs = snmpIcmpOutSrcQuenchs
            self.snmpIcmpOutTimeExcds = snmpIcmpOutTimeExcds
            self.snmpIcmpOutTimestampReps = snmpIcmpOutTimestampReps
            self.snmpIcmpOutTimestamps = snmpIcmpOutTimestamps
            self.snmpIpDefaultTtl = snmpIpDefaultTtl
            self.snmpIpForwDatagrams = snmpIpForwDatagrams
            self.snmpIpForwardingEnabled = snmpIpForwardingEnabled
            self.snmpIpFragCreates = snmpIpFragCreates
            self.snmpIpFragFails = snmpIpFragFails
            self.snmpIpFragOks = snmpIpFragOks
            self.snmpIpInAddrErrors = snmpIpInAddrErrors
            self.snmpIpInDelivers = snmpIpInDelivers
            self.snmpIpInDiscards = snmpIpInDiscards
            self.snmpIpInHdrErrors = snmpIpInHdrErrors
            self.snmpIpInReceives = snmpIpInReceives
            self.snmpIpInUnknownProtos = snmpIpInUnknownProtos
            self.snmpIpOutDiscards = snmpIpOutDiscards
            self.snmpIpOutNoRoutes = snmpIpOutNoRoutes
            self.snmpIpOutRequests = snmpIpOutRequests
            self.snmpIpReasmFails = snmpIpReasmFails
            self.snmpIpReasmOks = snmpIpReasmOks
            self.snmpIpReasmReqds = snmpIpReasmReqds
            self.snmpIpReasmTimeout = snmpIpReasmTimeout
            self.snmpTcpActiveOpens = snmpTcpActiveOpens
            self.snmpTcpAttemptFails = snmpTcpAttemptFails
            self.snmpTcpCurrEstab = snmpTcpCurrEstab
            self.snmpTcpEstabResets = snmpTcpEstabResets
            self.snmpTcpInCsumErrors = snmpTcpInCsumErrors
            self.snmpTcpInErrs = snmpTcpInErrs
            self.snmpTcpInSegs = snmpTcpInSegs
            self.snmpTcpMaxConn = snmpTcpMaxConn
            self.snmpTcpOutRsts = snmpTcpOutRsts
            self.snmpTcpOutSegs = snmpTcpOutSegs
            self.snmpTcpPassiveOpens = snmpTcpPassiveOpens
            self.snmpTcpRetransSegs = snmpTcpRetransSegs
            self.snmpTcpRtoMax = snmpTcpRtoMax
            self.snmpTcpRtoMin = snmpTcpRtoMin
            self.snmpUdpInDatagrams = snmpUdpInDatagrams
            self.snmpUdpInErrors = snmpUdpInErrors
            self.snmpUdpNoPorts = snmpUdpNoPorts
            self.snmpUdpOutDatagrams = snmpUdpOutDatagrams
            self.systemBootTimeS = systemBootTimeS
            self.thermals = thermals
            self.tunnels = tunnels
            self.uptimeIdleMs = uptimeIdleMs
            self.uptimeTotalMs = uptimeTotalMs
        }
    }
}
