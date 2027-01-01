public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_5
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
    public struct TunnelTunnelWarpConnectorClient: Hashable, Sendable, JSON.Coded {
        public var arch: String?
        public var conns: [Cloudflare.TunnelSchemasWarpConnectorConnection]?
        public var features: [String]?
        public var haStatus: Cloudflare.TunnelTunnelWarpConnectorClient.HaStatus?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        public init(
            arch: String? = nil,
            conns: [Cloudflare.TunnelSchemasWarpConnectorConnection]? = nil,
            features: [String]? = nil,
            haStatus: Cloudflare.TunnelTunnelWarpConnectorClient.HaStatus? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.arch = arch
            self.conns = conns
            self.features = features
            self.haStatus = haStatus
            self.id = id
            self.runAt = runAt
            self.version = version
        }
    }
}

extension Cloudflare.TunnelTunnelWarpConnectorClient.HaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "offline": .offline
            case "passive": .passive
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offline: "offline"
        case .passive: "passive"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelTunnelWarpConnectorClient {
    public enum HaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offline
        case passive
        case active
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindDispatchNamespace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String
        public let type: Cloudflare.WorkersBindingKindDispatchNamespace.TypeValue
        public var outbound: Cloudflare.WorkersBindingKindDispatchNamespace.Outbound?

        public init(name: String, namespace: String, outbound: Cloudflare.WorkersBindingKindDispatchNamespace.Outbound? = nil) {
            self.name = name
            self.namespace = namespace
            self.outbound = outbound
            self.type = .dispatchNamespace
        }

        private init(name: String, namespace: String, type: Cloudflare.WorkersBindingKindDispatchNamespace.TypeValue, outbound: Cloudflare.WorkersBindingKindDispatchNamespace.Outbound?) {
            self.name = name
            self.namespace = namespace
            self.type = type
            self.outbound = outbound
        }
    }
}

extension Cloudflare.WorkersBindingKindDispatchNamespace.Outbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Worker: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String?
        public var environment: String?
        public var service: String?

        public init(entrypoint: String? = nil, environment: String? = nil, service: String? = nil) {
            self.entrypoint = entrypoint
            self.environment = environment
            self.service = service
        }
    }
}

extension Cloudflare.WorkersBindingKindDispatchNamespace.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindDispatchNamespace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outbound: Hashable, Sendable, JSON.Coded {
        public var params: [Cloudflare.QueueProducers]?
        public var worker: Cloudflare.WorkersBindingKindDispatchNamespace.Outbound.Worker?

        public init(params: [Cloudflare.QueueProducers]? = nil, worker: Cloudflare.WorkersBindingKindDispatchNamespace.Outbound.Worker? = nil) {
            self.params = params
            self.worker = worker
        }
    }
}

extension Cloudflare.WorkersBindingKindDispatchNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dispatchNamespace = "dispatch_namespace"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersQuery: Hashable, Sendable, JSON.Coded {
        public var sql: String
        public var params: [Cloudflare.WorkersQueryParam]?

        public init(sql: String, params: [Cloudflare.WorkersQueryParam]? = nil) {
            self.sql = sql
            self.params = params
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPlacementProvider: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var regions: [Cloudflare.WorkersPlacementRegion]

        public init(id: String, regions: [Cloudflare.WorkersPlacementRegion]) {
            self.id = id
            self.regions = regions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersWorkerExport: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.WorkersWorkerExport.State.created)
        public let state: Cloudflare.WorkersWorkerExport.State
        public let type: Cloudflare.WorkersWorkerExport.TypeValue
        public var cache: Cloudflare.WorkersEntrypointCacheOptions?

        public init(cache: Cloudflare.WorkersEntrypointCacheOptions? = nil) {
            self.cache = cache
            self.state = .created
            self.type = .worker
        }

        private init(state: Cloudflare.WorkersWorkerExport.State, type: Cloudflare.WorkersWorkerExport.TypeValue, cache: Cloudflare.WorkersEntrypointCacheOptions?) {
            self.state = state
            self.type = type
            self.cache = cache
        }
    }
}

extension Cloudflare.WorkersWorkerExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersWorkerExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersWorkerExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case created
    }
}

extension Cloudflare.WorkersWorkerExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare {
    public enum WorkersDurableObjectExportVariants: Hashable, Sendable, JSON.Coded {
        indirect case workersDurableObjectExport(Cloudflare.WorkersDurableObjectExport)
        indirect case workersDurableObjectDeletedExport(Cloudflare.WorkersDurableObjectDeletedExport)
        indirect case workersDurableObjectRenamedExport(Cloudflare.WorkersDurableObjectRenamedExport)
        indirect case workersDurableObjectTransferredExport(Cloudflare.WorkersDurableObjectTransferredExport)
        indirect case workersDurableObjectExpectingTransferExport(Cloudflare.WorkersDurableObjectExpectingTransferExport)
        case other(JSON)
    }
}

extension Cloudflare.WorkersDurableObjectExportVariants {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["state"] == .string("expecting-transfer") && json["type"] == .string("durable-object") {
                    return .workersDurableObjectExpectingTransferExport(try Cloudflare.WorkersDurableObjectExpectingTransferExport.coder.parse(json: json))
                }
                if json.isObject && json["state"] == .string("renamed") && json["type"] == .string("durable-object") {
                    return .workersDurableObjectRenamedExport(try Cloudflare.WorkersDurableObjectRenamedExport.coder.parse(json: json))
                }
                if json.isObject && json["state"] == .string("transferred") && json["type"] == .string("durable-object") {
                    return .workersDurableObjectTransferredExport(try Cloudflare.WorkersDurableObjectTransferredExport.coder.parse(json: json))
                }
                if json.isObject && json["state"] == .string("created") && json["type"] == .string("durable-object") {
                    return .workersDurableObjectExport(try Cloudflare.WorkersDurableObjectExport.coder.parse(json: json))
                }
                if json.isObject && json["state"] == .string("deleted") && json["type"] == .string("durable-object") {
                    return .workersDurableObjectDeletedExport(try Cloudflare.WorkersDurableObjectDeletedExport.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersDurableObjectExport(let value): try Cloudflare.WorkersDurableObjectExport.coder.json(value)
                case .workersDurableObjectDeletedExport(let value): try Cloudflare.WorkersDurableObjectDeletedExport.coder.json(value)
                case .workersDurableObjectRenamedExport(let value): try Cloudflare.WorkersDurableObjectRenamedExport.coder.json(value)
                case .workersDurableObjectTransferredExport(let value): try Cloudflare.WorkersDurableObjectTransferredExport.coder.json(value)
                case .workersDurableObjectExpectingTransferExport(let value): try Cloudflare.WorkersDurableObjectExpectingTransferExport.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelHostnameRouteResolution: Hashable, Sendable, JSON.Coded {
        public var coveringRoutes: [Cloudflare.TunnelHostnameRoute]
        public var effectiveRoute: Cloudflare.TunnelHostnameRouteResolution.EffectiveRoute
        public var hostname: String
        public var id: String

        public init(coveringRoutes: [Cloudflare.TunnelHostnameRoute], effectiveRoute: Cloudflare.TunnelHostnameRouteResolution.EffectiveRoute, hostname: String, id: String) {
            self.coveringRoutes = coveringRoutes
            self.effectiveRoute = effectiveRoute
            self.hostname = hostname
            self.id = id
        }
    }
}

extension Cloudflare.TunnelHostnameRouteResolution.EffectiveRoute {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tunnelHostnameRoute(try Cloudflare.TunnelHostnameRoute.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tunnelHostnameRoute(let value): try Cloudflare.TunnelHostnameRoute.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.TunnelHostnameRouteResolution {
    public enum EffectiveRoute: Hashable, Sendable, JSON.Coded {
        indirect case tunnelHostnameRoute(Cloudflare.TunnelHostnameRoute)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSubnet: Hashable, Sendable, JSON.Coded {
        public var capacity: Cloudflare.TunnelSubnetCapacity?
        public var comment: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isDefaultNetwork: Bool?
        public var name: String?
        public var network: String?
        public var subnetType: Cloudflare.TunnelSubnet.SubnetType?

        public init(
            capacity: Cloudflare.TunnelSubnetCapacity? = nil,
            comment: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isDefaultNetwork: Bool? = nil,
            name: String? = nil,
            network: String? = nil,
            subnetType: Cloudflare.TunnelSubnet.SubnetType? = nil
        ) {
            self.capacity = capacity
            self.comment = comment
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.id = id
            self.isDefaultNetwork = isDefaultNetwork
            self.name = name
            self.network = network
            self.subnetType = subnetType
        }
    }
}

extension Cloudflare.TunnelSubnet.SubnetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare_source": .cloudflareSource
            case "initial_resolved_ip": .initialResolvedIp
            case "warp": .warp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareSource: "cloudflare_source"
        case .initialResolvedIp: "initial_resolved_ip"
        case .warp: "warp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelSubnet {
    public enum SubnetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareSource
        case initialResolvedIp
        case warp
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiQueryResponse: Hashable, Sendable, JSON.Coded {
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var timeDelta: Int64?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(since: Cloudflare.ZoneAnalyticsApiSince? = nil, timeDelta: Int64? = nil, until: Cloudflare.ZoneAnalyticsApiUntil? = nil) {
            self.since = since
            self.timeDelta = timeDelta
            self.until = until
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicCustomTopics: Hashable, Sendable, JSON.Coded {
        public var topics: [Cloudflare.WadPublicCustomTopic]?

        public init(topics: [Cloudflare.WadPublicCustomTopic]? = nil) {
            self.topics = topics
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiTotalsByColo: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.ZoneAnalyticsApiBandwidthByColo?
        public var requests: Cloudflare.ZoneAnalyticsApiRequestsByColo?
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var threats: Cloudflare.ZoneAnalyticsApiThreats?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(
            bandwidth: Cloudflare.ZoneAnalyticsApiBandwidthByColo? = nil,
            requests: Cloudflare.ZoneAnalyticsApiRequestsByColo? = nil,
            since: Cloudflare.ZoneAnalyticsApiSince? = nil,
            threats: Cloudflare.ZoneAnalyticsApiThreats? = nil,
            until: Cloudflare.ZoneAnalyticsApiUntil? = nil
        ) {
            self.bandwidth = bandwidth
            self.requests = requests
            self.since = since
            self.threats = threats
            self.until = until
        }
    }
}

extension Cloudflare {
    public enum WafManagedRulesRule: Hashable, Sendable, JSON.Coded {
        indirect case wafManagedRulesAnomalyRule(Cloudflare.WafManagedRulesAnomalyRule)
        indirect case wafManagedRulesTraditionalDenyRule(Cloudflare.WafManagedRulesTraditionalDenyRule)
        indirect case wafManagedRulesTraditionalAllowRule(Cloudflare.WafManagedRulesTraditionalAllowRule)
        case other(JSON)
    }
}

extension Cloudflare.WafManagedRulesRule {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "default_mode", "mode", "group", "package_id"]) {
                    do throws(JSON.Error) {
                        return .wafManagedRulesTraditionalDenyRule(try Cloudflare.WafManagedRulesTraditionalDenyRule.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "default_mode", "mode", "group", "package_id"]) {
                    return .wafManagedRulesTraditionalAllowRule(try Cloudflare.WafManagedRulesTraditionalAllowRule.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id", "description", "priority", "allowed_modes", "mode", "group", "package_id"]) {
                    return .wafManagedRulesAnomalyRule(try Cloudflare.WafManagedRulesAnomalyRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .wafManagedRulesAnomalyRule(let value): try Cloudflare.WafManagedRulesAnomalyRule.coder.json(value)
                case .wafManagedRulesTraditionalDenyRule(let value): try Cloudflare.WafManagedRulesTraditionalDenyRule.coder.json(value)
                case .wafManagedRulesTraditionalAllowRule(let value): try Cloudflare.WafManagedRulesTraditionalAllowRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
