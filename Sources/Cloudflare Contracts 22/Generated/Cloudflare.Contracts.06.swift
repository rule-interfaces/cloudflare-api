public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts22.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoadBalancers: LoadBalancers.Interface, Sendable {
        public protocol Interface {
            var monitorGroups: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups { get }
            var monitors: CloudflareContracts22.Accounts.LoadBalancers.Monitors { get }
            var pools: CloudflareContracts22.Accounts.LoadBalancers.Pools { get }
            var preview: CloudflareContracts22.Accounts.LoadBalancers.Preview { get }
            var regions: CloudflareContracts22.Accounts.LoadBalancers.Regions { get }
            var search: CloudflareContracts22.Accounts.LoadBalancers.Search { get }
            var usage: CloudflareContracts22.Accounts.LoadBalancers.Usage { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse
            func get(accountId: String, loadBalancerId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse
            func replace(
                accountId: String,
                loadBalancerId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse
            func update(
                accountId: String,
                loadBalancerId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse
            func delete(accountId: String, loadBalancerId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasIdResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/load_balancers/monitor_groups",
            "client/v4/accounts/{}/load_balancers/monitors",
            "client/v4/accounts/{}/load_balancers/pools",
            "client/v4/accounts/{}/load_balancers/regions",
            "client/v4/accounts/{}/load_balancers/search",
            "client/v4/accounts/{}/load_balancers/usage"
        )
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        \.loadBalancerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        \.loadBalancerId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/load_balancers/pools")
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        \.loadBalancerId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "load_balancers"
        \.loadBalancerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingComponentsSchemasIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingComponentsSchemasIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultPools: [String]
        public var fallbackPool: String
        public var name: String
        public var adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting?
        public var countryPools: [String: [String]]?
        public var description: String?
        public var enabled: Bool?
        public var locationStrategy: Cloudflare.LoadBalancingLocationStrategy?
        public var networks: [String]?
        public var poolSets: [Cloudflare.LoadBalancingPoolSet]?
        public var popPools: [String: [String]]?
        public var proxied: Bool?
        public var randomSteering: Cloudflare.LoadBalancingRandomSteering?
        public var regionPools: [String: [String]]?
        public var rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Create.Rules]?
        public var sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SessionAffinity?
        public var sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes?
        public var sessionAffinityTtl: Int64?
        public var steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SteeringPolicy?
        public var ttl: Int64?

        public init(
            defaultPools: [String],
            fallbackPool: String,
            name: String,
            adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
            countryPools: [String: [String]]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
            networks: [String]? = nil,
            poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
            popPools: [String: [String]]? = nil,
            proxied: Bool? = nil,
            randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
            regionPools: [String: [String]]? = nil,
            rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Create.Rules]? = nil,
            sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SessionAffinity? = nil,
            sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
            sessionAffinityTtl: Int64? = nil,
            steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SteeringPolicy? = nil,
            ttl: Int64? = nil
        ) {
            self.defaultPools = defaultPools
            self.fallbackPool = fallbackPool
            self.name = name
            self.adaptiveRouting = adaptiveRouting
            self.countryPools = countryPools
            self.description = description
            self.enabled = enabled
            self.locationStrategy = locationStrategy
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
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultPools: [String]
        public var fallbackPool: String
        public var name: String
        public var adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting?
        public var countryPools: [String: [String]]?
        public var description: String?
        public var enabled: Bool?
        public var locationStrategy: Cloudflare.LoadBalancingLocationStrategy?
        public var networks: [String]?
        public var poolSets: [Cloudflare.LoadBalancingPoolSet]?
        public var popPools: [String: [String]]?
        public var proxied: Bool?
        public var randomSteering: Cloudflare.LoadBalancingRandomSteering?
        public var regionPools: [String: [String]]?
        public var rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.Rules]?
        public var sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SessionAffinity?
        public var sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes?
        public var sessionAffinityTtl: Int64?
        public var steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SteeringPolicy?
        public var ttl: Int64?

        public init(
            defaultPools: [String],
            fallbackPool: String,
            name: String,
            adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
            countryPools: [String: [String]]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
            networks: [String]? = nil,
            poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
            popPools: [String: [String]]? = nil,
            proxied: Bool? = nil,
            randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
            regionPools: [String: [String]]? = nil,
            rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.Rules]? = nil,
            sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SessionAffinity? = nil,
            sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
            sessionAffinityTtl: Int64? = nil,
            steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SteeringPolicy? = nil,
            ttl: Int64? = nil
        ) {
            self.defaultPools = defaultPools
            self.fallbackPool = fallbackPool
            self.name = name
            self.adaptiveRouting = adaptiveRouting
            self.countryPools = countryPools
            self.description = description
            self.enabled = enabled
            self.locationStrategy = locationStrategy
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
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting?
        public var countryPools: [String: [String]]?
        public var defaultPools: [String]?
        public var description: String?
        public var enabled: Bool?
        public var fallbackPool: String?
        public var locationStrategy: Cloudflare.LoadBalancingLocationStrategy?
        public var name: String?
        public var networks: [String]?
        public var poolSets: [Cloudflare.LoadBalancingPoolSet]?
        public var popPools: [String: [String]]?
        public var proxied: Bool?
        public var randomSteering: Cloudflare.LoadBalancingRandomSteering?
        public var regionPools: [String: [String]]?
        public var rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Update.Rules]?
        public var sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SessionAffinity?
        public var sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes?
        public var sessionAffinityTtl: Int64?
        public var steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SteeringPolicy?
        public var ttl: Int64?

        public init(
            adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
            countryPools: [String: [String]]? = nil,
            defaultPools: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            fallbackPool: String? = nil,
            locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
            name: String? = nil,
            networks: [String]? = nil,
            poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
            popPools: [String: [String]]? = nil,
            proxied: Bool? = nil,
            randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
            regionPools: [String: [String]]? = nil,
            rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Update.Rules]? = nil,
            sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SessionAffinity? = nil,
            sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
            sessionAffinityTtl: Int64? = nil,
            steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SteeringPolicy? = nil,
            ttl: Int64? = nil
        ) {
            self.adaptiveRouting = adaptiveRouting
            self.countryPools = countryPools
            self.defaultPools = defaultPools
            self.description = description
            self.enabled = enabled
            self.fallbackPool = fallbackPool
            self.locationStrategy = locationStrategy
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
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SessionAffinity {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SteeringPolicy {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Create {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Create {
    public enum SessionAffinity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cookie
        case ipCookie
        case header
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Create {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SessionAffinity {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SteeringPolicy {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Replace {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Replace {
    public enum SessionAffinity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cookie
        case ipCookie
        case header
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Replace {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SessionAffinity {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SteeringPolicy {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Update {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Update {
    public enum SessionAffinity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cookie
        case ipCookie
        case header
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Request.Update {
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
