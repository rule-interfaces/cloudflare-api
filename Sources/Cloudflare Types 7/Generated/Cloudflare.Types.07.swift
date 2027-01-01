public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingComponentsSchemasSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingComponentsSchemasSingleResponse.Success
        public var result: JSON

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingComponentsSchemasSingleResponse.Success, result: JSON) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingComponentsSchemasSingleResponse.Success {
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

extension Cloudflare.LoadBalancingComponentsSchemasSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSearch: Hashable, Sendable, JSON.Coded {
        public var resources: [Cloudflare.LoadBalancingResourceReference]?

        public init(resources: [Cloudflare.LoadBalancingResourceReference]? = nil) {
            self.resources = resources
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingLoadBalancerComponentsSchemasUsageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Success
        public var result: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Success,
            result: Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse.Success {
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

extension Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var loadBalancers: Int64
        public var maxOriginsPerPool: Int64
        public var minimumMonitorInterval: Int64
        public var monitors: Int64
        public var origins: Int64
        public var pools: Int64

        public init(loadBalancers: Int64, maxOriginsPerPool: Int64, minimumMonitorInterval: Int64, monitors: Int64, origins: Int64, pools: Int64) {
            self.loadBalancers = loadBalancers
            self.maxOriginsPerPool = maxOriginsPerPool
            self.minimumMonitorInterval = minimumMonitorInterval
            self.monitors = monitors
            self.origins = origins
            self.pools = pools
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingRuleOverrides: Hashable, Sendable, JSON.Coded {
        public var adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting?
        public var countryPools: [String: [String]]?
        public var defaultPools: [String]?
        public var fallbackPool: String?
        public var locationStrategy: Cloudflare.LoadBalancingLocationStrategy?
        public var poolDefaultWeight: Double?
        public var poolWeights: [String: Double]?
        public var pools: [String]?
        public var popPools: [String: [String]]?
        public var randomSteering: Cloudflare.LoadBalancingRuleOverrides.RandomSteering?
        public var regionPools: [String: [String]]?
        public var sessionAffinity: Cloudflare.LoadBalancingRuleOverrides.SessionAffinity?
        public var sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes?
        public var sessionAffinityTtl: Int64?
        public var steeringPolicy: Cloudflare.LoadBalancingRuleOverrides.SteeringPolicy?
        public var ttl: Int64?

        public init(
            adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
            countryPools: [String: [String]]? = nil,
            defaultPools: [String]? = nil,
            fallbackPool: String? = nil,
            locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
            poolDefaultWeight: Double? = nil,
            poolWeights: [String: Double]? = nil,
            pools: [String]? = nil,
            popPools: [String: [String]]? = nil,
            randomSteering: Cloudflare.LoadBalancingRuleOverrides.RandomSteering? = nil,
            regionPools: [String: [String]]? = nil,
            sessionAffinity: Cloudflare.LoadBalancingRuleOverrides.SessionAffinity? = nil,
            sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
            sessionAffinityTtl: Int64? = nil,
            steeringPolicy: Cloudflare.LoadBalancingRuleOverrides.SteeringPolicy? = nil,
            ttl: Int64? = nil
        ) {
            self.adaptiveRouting = adaptiveRouting
            self.countryPools = countryPools
            self.defaultPools = defaultPools
            self.fallbackPool = fallbackPool
            self.locationStrategy = locationStrategy
            self.poolDefaultWeight = poolDefaultWeight
            self.poolWeights = poolWeights
            self.pools = pools
            self.popPools = popPools
            self.randomSteering = randomSteering
            self.regionPools = regionPools
            self.sessionAffinity = sessionAffinity
            self.sessionAffinityAttributes = sessionAffinityAttributes
            self.sessionAffinityTtl = sessionAffinityTtl
            self.steeringPolicy = steeringPolicy
            self.ttl = ttl
        }
    }
}

extension Cloudflare.LoadBalancingRuleOverrides.SessionAffinity {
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

extension Cloudflare.LoadBalancingRuleOverrides.SteeringPolicy {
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

extension Cloudflare.LoadBalancingRuleOverrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RandomSteering: Hashable, Sendable, JSON.Coded {
        public var defaultWeight: Double?
        public var poolWeights: [String: Double]?

        public init(defaultWeight: Double? = nil, poolWeights: [String: Double]? = nil) {
            self.defaultWeight = defaultWeight
            self.poolWeights = poolWeights
        }
    }
}

extension Cloudflare.LoadBalancingRuleOverrides {
    public enum SessionAffinity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cookie
        case ipCookie
        case header
        case other(String)
    }
}

extension Cloudflare.LoadBalancingRuleOverrides {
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
    public struct LoadBalancingComponentsSchemasIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingComponentsSchemasIdResponse.Success
        public var result: Cloudflare.LoadBalancingComponentsSchemasIdResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingComponentsSchemasIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingComponentsSchemasIdResponse.Success,
            result: Cloudflare.LoadBalancingComponentsSchemasIdResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingComponentsSchemasIdResponse.Success {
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

extension Cloudflare.LoadBalancingComponentsSchemasIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingComponentsSchemasIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexAvailableDestinationListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.LexV4Error2]
        public var messages: [String]
        public var success: Bool
        public var result: [Cloudflare.LexAvailableDestination]?

        public init(errors: [Cloudflare.LexV4Error2], messages: [String], success: Bool, result: [Cloudflare.LexAvailableDestination]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexDatasetSummaryListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.LexV4Error2]
        public var messages: [String]
        public var success: Bool
        public var result: [Cloudflare.LexDatasetSummary]?

        public init(errors: [Cloudflare.LexV4Error2], messages: [String], success: Bool, result: [Cloudflare.LexDatasetSummary]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexQueryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.LexV4Error]
        public var messages: [String]
        public var resultInfo: Cloudflare.LexQueryResultInfo
        public var success: Bool
        public var result: [JSON]?

        public init(errors: [Cloudflare.LexV4Error], messages: [String], resultInfo: Cloudflare.LexQueryResultInfo, success: Bool, result: [JSON]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAppSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicAccountApp
        public let success: Cloudflare.MagicAppSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAccountApp) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAccountApp, success: Cloudflare.MagicAppSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAppSingleResponse.Success {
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

extension Cloudflare.MagicAppSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicMagicBgpFilterProfilesListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicBgpFilterProfile]
        public let success: Cloudflare.MagicMagicBgpFilterProfilesListResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicBgpFilterProfile]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicBgpFilterProfile],
            success: Cloudflare.MagicMagicBgpFilterProfilesListResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicMagicBgpFilterProfilesListResponse.Success {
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

extension Cloudflare.MagicMagicBgpFilterProfilesListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicMagicBgpFilterProfileResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicBgpFilterProfile
        public let success: Cloudflare.MagicMagicBgpFilterProfileResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicBgpFilterProfile) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicBgpFilterProfile, success: Cloudflare.MagicMagicBgpFilterProfileResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicMagicBgpFilterProfileResponse.Success {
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

extension Cloudflare.MagicMagicBgpFilterProfileResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1Site: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var location: Cloudflare.MagicCf1SiteLocation?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            location: Cloudflare.MagicCf1SiteLocation? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.location = location
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicInterconnectHealthCheck: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var rate: Cloudflare.MagicInterconnectHealthCheck.Rate?
        public var target: Cloudflare.MagicInterconnectHealthCheck.Target?
        public var type: Cloudflare.MagicInterconnectHealthCheck.TypeValue?
        public var direction: Cloudflare.MagicInterconnectHealthCheck.Direction?
        public var source: String?

        public init(
            enabled: Bool? = nil,
            rate: Cloudflare.MagicInterconnectHealthCheck.Rate? = nil,
            target: Cloudflare.MagicInterconnectHealthCheck.Target? = nil,
            type: Cloudflare.MagicInterconnectHealthCheck.TypeValue? = nil,
            direction: Cloudflare.MagicInterconnectHealthCheck.Direction? = nil,
            source: String? = nil
        ) {
            self.enabled = enabled
            self.rate = rate
            self.target = target
            self.type = type
            self.direction = direction
            self.source = source
        }
    }
}

extension Cloudflare.MagicInterconnectHealthCheck.Rate {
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

extension Cloudflare.MagicInterconnectHealthCheck.Target {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .magicHealthCheckTarget(try Cloudflare.MagicHealthCheckTarget.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicHealthCheckTarget(let value): try Cloudflare.MagicHealthCheckTarget.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.MagicInterconnectHealthCheck.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reply": .reply
            case "request": .request
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reply: "reply"
        case .request: "request"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicInterconnectHealthCheck.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unidirectional": .unidirectional
            case "bidirectional": .bidirectional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unidirectional: "unidirectional"
        case .bidirectional: "bidirectional"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicInterconnectHealthCheck {
    public enum Rate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension Cloudflare.MagicInterconnectHealthCheck {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case magicHealthCheckTarget(Cloudflare.MagicHealthCheckTarget)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.MagicInterconnectHealthCheck {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reply
        case request
        case other(String)
    }
}

extension Cloudflare.MagicInterconnectHealthCheck {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unidirectional
        case bidirectional
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTunnelHealthCheck: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var rate: Cloudflare.MagicTunnelHealthCheck.Rate?
        public var target: Cloudflare.MagicTunnelHealthCheck.Target?
        public var type: Cloudflare.MagicTunnelHealthCheck.TypeValue?
        public var direction: Cloudflare.MagicTunnelHealthCheck.Direction?

        public init(
            enabled: Bool? = nil,
            rate: Cloudflare.MagicTunnelHealthCheck.Rate? = nil,
            target: Cloudflare.MagicTunnelHealthCheck.Target? = nil,
            type: Cloudflare.MagicTunnelHealthCheck.TypeValue? = nil,
            direction: Cloudflare.MagicTunnelHealthCheck.Direction? = nil
        ) {
            self.enabled = enabled
            self.rate = rate
            self.target = target
            self.type = type
            self.direction = direction
        }
    }
}

extension Cloudflare.MagicTunnelHealthCheck.Rate {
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

extension Cloudflare.MagicTunnelHealthCheck.Target {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .magicHealthCheckTarget(try Cloudflare.MagicHealthCheckTarget.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicHealthCheckTarget(let value): try Cloudflare.MagicHealthCheckTarget.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.MagicTunnelHealthCheck.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reply": .reply
            case "request": .request
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reply: "reply"
        case .request: "request"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicTunnelHealthCheck.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unidirectional": .unidirectional
            case "bidirectional": .bidirectional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unidirectional: "unidirectional"
        case .bidirectional: "bidirectional"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicTunnelHealthCheck {
    public enum Rate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension Cloudflare.MagicTunnelHealthCheck {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case magicHealthCheckTarget(Cloudflare.MagicHealthCheckTarget)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.MagicTunnelHealthCheck {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reply
        case request
        case other(String)
    }
}

extension Cloudflare.MagicTunnelHealthCheck {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unidirectional
        case bidirectional
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicPskGenerationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicPskGenerationResponse.Result
        public let success: Cloudflare.MagicPskGenerationResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicPskGenerationResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicPskGenerationResponse.Result,
            success: Cloudflare.MagicPskGenerationResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicPskGenerationResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ipsecTunnelId": ipsecTunnelId as Any,
                "psk": psk.map { _ in "hidden" } as Any,
                "pskMetadata": pskMetadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.MagicPskGenerationResponse.Success {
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

extension Cloudflare.MagicPskGenerationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ipsecTunnelId: String?
        public var psk: String?
        public var pskMetadata: Cloudflare.MagicPskMetadata?

        public init(ipsecTunnelId: String? = nil, psk: String? = nil, pskMetadata: Cloudflare.MagicPskMetadata? = nil) {
            self.ipsecTunnelId = ipsecTunnelId
            self.psk = psk
            self.pskMetadata = pskMetadata
        }
    }
}

extension Cloudflare.MagicPskGenerationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyGroupSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRedundancyGroup
        public let success: Cloudflare.MagicRedundancyGroupSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRedundancyGroup) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRedundancyGroup, success: Cloudflare.MagicRedundancyGroupSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRedundancyGroupSingleResponse.Success {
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

extension Cloudflare.MagicRedundancyGroupSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicDeleteRedundancyGroupResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicDeleteRedundancyGroupResponse.Result
        public let success: Cloudflare.MagicDeleteRedundancyGroupResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicDeleteRedundancyGroupResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicDeleteRedundancyGroupResponse.Result,
            success: Cloudflare.MagicDeleteRedundancyGroupResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicDeleteRedundancyGroupResponse.Success {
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

extension Cloudflare.MagicDeleteRedundancyGroupResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool
        public var deletedRedundancyGroup: Cloudflare.MagicRedundancyGroup

        public init(deleted: Bool, deletedRedundancyGroup: Cloudflare.MagicRedundancyGroup) {
            self.deleted = deleted
            self.deletedRedundancyGroup = deletedRedundancyGroup
        }
    }
}

extension Cloudflare.MagicDeleteRedundancyGroupResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRouteUpdateSingleRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var nexthop: String
        public var prefix: String
        public var priority: Int64
        public var description: String?
        public var scope: Cloudflare.MagicScope?
        public var weight: Int64?

        public init(id: String, nexthop: String, prefix: String, priority: Int64, description: String? = nil, scope: Cloudflare.MagicScope? = nil, weight: Int64? = nil) {
            self.id = id
            self.nexthop = nexthop
            self.prefix = prefix
            self.priority = priority
            self.description = description
            self.scope = scope
            self.weight = weight
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicLanAclConfiguration: Hashable, Sendable, JSON.Coded {
        public var lanId: String
        public var lanName: String?
        public var portRanges: [String]?
        public var ports: [Int64]?
        public var subnets: [Cloudflare.MagicAclSubnet]?

        public init(lanId: String, lanName: String? = nil, portRanges: [String]? = nil, ports: [Int64]? = nil, subnets: [Cloudflare.MagicAclSubnet]? = nil) {
            self.lanId = lanId
            self.lanName = lanName
            self.portRanges = portRanges
            self.ports = ports
            self.subnets = subnets
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAppConfigsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicAppConfig]
        public let success: Cloudflare.MagicAppConfigsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicAppConfig]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicAppConfig], success: Cloudflare.MagicAppConfigsCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAppConfigsCollectionResponse.Success {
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

extension Cloudflare.MagicAppConfigsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
