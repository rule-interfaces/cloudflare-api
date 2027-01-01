public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitSource: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var region: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var vendor: Cloudflare.ImagesSourcingkitSource.Vendor?

        public init(
            bucket: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            region: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vendor: Cloudflare.ImagesSourcingkitSource.Vendor? = nil
        ) {
            self.bucket = bucket
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.region = region
            self.updatedAt = updatedAt
            self.vendor = vendor
        }
    }
}

extension Cloudflare.ImagesSourcingkitSource.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s3": .s3
            case "r2": .r2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "s3"
        case .r2: "r2"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitSource {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case r2
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ipv4: Hashable, Sendable, JSON.Coded {
        public var ipAddr: String?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(ipAddr: String? = nil, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.ipAddr = ipAddr
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSchemasResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelPassiveDnsByIp: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var reverseRecords: [Cloudflare.IntelPassiveDnsByIp.ReverseRecords]?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, reverseRecords: [Cloudflare.IntelPassiveDnsByIp.ReverseRecords]? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.reverseRecords = reverseRecords
        }
    }
}

extension Cloudflare.IntelPassiveDnsByIp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReverseRecords: Hashable, Sendable, JSON.Coded {
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var hostname: String?
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, hostname: String? = nil, lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.firstSeen = firstSeen
            self.hostname = hostname
            self.lastSeen = lastSeen
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelAdditionalInformation: Hashable, Sendable, JSON.Coded {
        public var suspectedMalwareFamily: String?

        public init(suspectedMalwareFamily: String? = nil) {
            self.suspectedMalwareFamily = suspectedMalwareFamily
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelApplication: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelCategoryWithSuperCategoryId: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var superCategoryId: Int64?

        public init(id: Int64? = nil, name: String? = nil, superCategoryId: Int64? = nil) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelDomainHistory: Hashable, Sendable, JSON.Coded {
        public var categorizations: [Cloudflare.IntelDomainHistory.Categorizations]?
        public var domain: String?

        public init(categorizations: [Cloudflare.IntelDomainHistory.Categorizations]? = nil, domain: String? = nil) {
            self.categorizations = categorizations
            self.domain = domain
        }
    }
}

extension Cloudflare.IntelDomainHistory.Categorizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.IntelDomainHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categorizations: Hashable, Sendable, JSON.Coded {
        public var categories: [Cloudflare.IntelDomainHistory.Categorizations.Categories]?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            categories: [Cloudflare.IntelDomainHistory.Categorizations.Categories]? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.categories = categories
            self.end = end
            self.start = start
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelIpList: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var name: String?

        public init(description: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesIngressItem: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sinkholeId: String?
        public var zoneTag: String?

        public init(
            cidr: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinkholeId: String? = nil,
            zoneTag: String? = nil
        ) {
            self.cidr = cidr
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.sinkholeId = sinkholeId
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesSinkholeItem: Hashable, Sendable, JSON.Coded {
        public var accountTag: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var r2Bucket: String?
        public var r2Id: String?

        public init(
            accountTag: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            r2Bucket: String? = nil,
            r2Id: String? = nil
        ) {
            self.accountTag = accountTag
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.r2Bucket = r2Bucket
            self.r2Id = r2Id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitor: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        public var consecutiveDown: Int64?
        public var consecutiveUp: Int64?
        public var description: String?
        public var expectedBody: String?
        public var expectedCodes: String?
        public var followRedirects: Bool?
        public var header: [String: [String]]?
        public var interval: Int64?
        public var method: String?
        public var path: String?
        public var port: Int64?
        public var probeZone: String?
        public var retries: Int64?
        public var timeout: Int64?
        public var type: Cloudflare.LoadBalancingMonitor.TypeValue?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            allowInsecure: Bool? = nil,
            consecutiveDown: Int64? = nil,
            consecutiveUp: Int64? = nil,
            description: String? = nil,
            expectedBody: String? = nil,
            expectedCodes: String? = nil,
            followRedirects: Bool? = nil,
            header: [String: [String]]? = nil,
            interval: Int64? = nil,
            method: String? = nil,
            path: String? = nil,
            port: Int64? = nil,
            probeZone: String? = nil,
            retries: Int64? = nil,
            timeout: Int64? = nil,
            type: Cloudflare.LoadBalancingMonitor.TypeValue? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.consecutiveDown = consecutiveDown
            self.consecutiveUp = consecutiveUp
            self.description = description
            self.expectedBody = expectedBody
            self.expectedCodes = expectedCodes
            self.followRedirects = followRedirects
            self.header = header
            self.interval = interval
            self.method = method
            self.path = path
            self.port = port
            self.probeZone = probeZone
            self.retries = retries
            self.timeout = timeout
            self.type = type
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.LoadBalancingMonitor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            case "tcp": .tcp
            case "udp_icmp": .udpIcmp
            case "icmp_ping": .icmpPing
            case "smtp": .smtp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .tcp: "tcp"
        case .udpIcmp: "udp_icmp"
        case .icmpPing: "icmp_ping"
        case .smtp: "smtp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingMonitor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case tcp
        case udpIcmp
        case icmpPing
        case smtp
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingOriginHealth: Hashable, Sendable, JSON.Coded {
        public var ip: Cloudflare.LoadBalancingOriginHealth.Ip?

        public init(ip: Cloudflare.LoadBalancingOriginHealth.Ip? = nil) {
            self.ip = ip
        }
    }
}

extension Cloudflare.LoadBalancingOriginHealth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ip: Hashable, Sendable, JSON.Coded {
        public var failureReason: String?
        public var healthy: Bool?
        public var responseCode: Double?
        public var rtt: String?

        public init(failureReason: String? = nil, healthy: Bool? = nil, responseCode: Double? = nil, rtt: String? = nil) {
            self.failureReason = failureReason
            self.healthy = healthy
            self.responseCode = responseCode
            self.rtt = rtt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingFilterOptions: Hashable, Sendable, JSON.Coded {
        public var disable: Bool?
        public var healthy: Bool?

        public init(disable: Bool? = nil, healthy: Bool? = nil) {
            self.disable = disable
            self.healthy = healthy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSchemasHeader: Hashable, Sendable, JSON.Coded {
        @Named("Host")
        public var host: [String]?

        public init(host: [String]? = nil) {
            self.host = host
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingOriginHealthData: Hashable, Sendable, JSON.Coded {
        public var failureReason: String?
        public var healthy: Bool?
        public var responseCode: Double?
        public var rtt: String?

        public init(failureReason: String? = nil, healthy: Bool? = nil, responseCode: Double? = nil, rtt: String? = nil) {
            self.failureReason = failureReason
            self.healthy = healthy
            self.responseCode = responseCode
            self.rtt = rtt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingResourceReference: Hashable, Sendable, JSON.Coded {
        public var referenceType: Cloudflare.LoadBalancingResourceReference.ReferenceType?
        public var references: [JSON]?
        public var resourceId: String?
        public var resourceName: String?
        public var resourceType: Cloudflare.LoadBalancingResourceReference.ResourceType?

        public init(
            referenceType: Cloudflare.LoadBalancingResourceReference.ReferenceType? = nil,
            references: [JSON]? = nil,
            resourceId: String? = nil,
            resourceName: String? = nil,
            resourceType: Cloudflare.LoadBalancingResourceReference.ResourceType? = nil
        ) {
            self.referenceType = referenceType
            self.references = references
            self.resourceId = resourceId
            self.resourceName = resourceName
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare.LoadBalancingResourceReference.ReferenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "referral": .referral
            case "referrer": .referrer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .referral: "referral"
        case .referrer: "referrer"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingResourceReference.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "load_balancer": .loadBalancer
            case "monitor": .monitor
            case "pool": .pool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loadBalancer: "load_balancer"
        case .monitor: "monitor"
        case .pool: "pool"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LoadBalancingResourceReference {
    public enum ReferenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case referral
        case referrer
        case other(String)
    }
}

extension Cloudflare.LoadBalancingResourceReference {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loadBalancer
        case monitor
        case pool
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPoolSetOverrides: Hashable, Sendable, JSON.Coded {
        public var fallbackPool: String?
        public var poolDefaultWeight: Double?
        public var poolWeights: [String: Double]?
        public var pools: [String]?
        public var steeringPolicy: Cloudflare.LoadBalancingPoolSetOverrides.SteeringPolicy?

        public init(
            fallbackPool: String? = nil,
            poolDefaultWeight: Double? = nil,
            poolWeights: [String: Double]? = nil,
            pools: [String]? = nil,
            steeringPolicy: Cloudflare.LoadBalancingPoolSetOverrides.SteeringPolicy? = nil
        ) {
            self.fallbackPool = fallbackPool
            self.poolDefaultWeight = poolDefaultWeight
            self.poolWeights = poolWeights
            self.pools = pools
            self.steeringPolicy = steeringPolicy
        }
    }
}

extension Cloudflare.LoadBalancingPoolSetOverrides.SteeringPolicy {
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

extension Cloudflare.LoadBalancingPoolSetOverrides {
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
    public struct LogpushTransformerVersion: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Int64?
        public var version: Int64?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: Int64? = nil, version: Int64? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexV4Error2: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String

        public init(code: Int32, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexAvailableDestination: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var objectType: Cloudflare.LexAvailableDestination.ObjectType
        public var schema: Cloudflare.LexAvailableDestination.Schema
        public var timestampField: String

        public init(dataset: String, objectType: Cloudflare.LexAvailableDestination.ObjectType, schema: Cloudflare.LexAvailableDestination.Schema, timestampField: String) {
            self.dataset = dataset
            self.objectType = objectType
            self.schema = schema
            self.timestampField = timestampField
        }
    }
}

extension Cloudflare.LexAvailableDestination.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LexAvailableDestination {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case zone
        case other(String)
    }
}

extension Cloudflare.LexAvailableDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var properties: JSON?
        public var required: [String]?
        public var type: String?

        public init(properties: JSON? = nil, required: [String]? = nil, type: String? = nil) {
            self.properties = properties
            self.required = required
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexDatasetSummary: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataset: String
        public var datasetId: String
        public var deletionProtection: Bool
        public var enabled: Bool
        public var objectId: String
        public var objectType: Cloudflare.LexDatasetSummary.ObjectType
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataset: String,
            datasetId: String,
            deletionProtection: Bool,
            enabled: Bool,
            objectId: String,
            objectType: Cloudflare.LexDatasetSummary.ObjectType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdAt = createdAt
            self.dataset = dataset
            self.datasetId = datasetId
            self.deletionProtection = deletionProtection
            self.enabled = enabled
            self.objectId = objectId
            self.objectType = objectType
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.LexDatasetSummary.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LexDatasetSummary {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case zone
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexV4Error: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String

        public init(code: Int32, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexQueryResultInfo: Hashable, Sendable, JSON.Coded {
        public var dataset: String

        public init(dataset: String) {
            self.dataset = dataset
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAccountApp: Hashable, Sendable, JSON.Coded {
        public var accountAppId: String
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var name: String?
        public var sourceSubnets: [String]?
        public var type: String?

        public init(accountAppId: String, hostnames: [String]? = nil, ipSubnets: [String]? = nil, name: String? = nil, sourceSubnets: [String]? = nil, type: String? = nil) {
            self.accountAppId = accountAppId
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.name = name
            self.sourceSubnets = sourceSubnets
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicBgpFilterProfile: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var matchAction: Cloudflare.MagicBgpFilterProfile.MatchAction
        public var name: String
        public var targets: [String]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: String,
            matchAction: Cloudflare.MagicBgpFilterProfile.MatchAction,
            name: String,
            targets: [String],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.matchAction = matchAction
            self.name = name
            self.targets = targets
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.MagicBgpFilterProfile.MatchAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicBgpFilterProfile {
    public enum MatchAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicHealthCheckTarget: Hashable, Sendable, JSON.Coded {
        public var effective: String?
        public var saved: String?

        public init(effective: String? = nil, saved: String? = nil) {
            self.effective = effective
            self.saved = saved
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCodedMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCodedMessage: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String

        public init(code: Double, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicPskMetadata: Hashable, Sendable, JSON.Coded {
        public var lastGeneratedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastGeneratedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastGeneratedOn = lastGeneratedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyGroup: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
        }
    }
}

extension Cloudflare {
    public enum MagicAclSubnet: Hashable, Sendable, JSON.Coded {
        indirect case magicIpAddress(String)
        indirect case magicCidr(String)
        case other(JSON)
    }
}

extension Cloudflare.MagicAclSubnet {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .magicIpAddress(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .magicCidr(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicIpAddress(let value): try String.coder.json(value)
                case .magicCidr(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAppConfig: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var siteId: String
        public var breakout: Bool?
        public var preferredWans: [String]?
        public var priority: Int64?
        public var accountAppId: String?
        public var managedAppId: String?

        public init(id: String, siteId: String, breakout: Bool? = nil, preferredWans: [String]? = nil, priority: Int64? = nil, accountAppId: String? = nil, managedAppId: String? = nil) {
            self.id = id
            self.siteId = siteId
            self.breakout = breakout
            self.preferredWans = preferredWans
            self.priority = priority
            self.accountAppId = accountAppId
            self.managedAppId = managedAppId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicLanDhcpRelay: Hashable, Sendable, JSON.Coded {
        public var serverAddresses: [String]?

        public init(serverAddresses: [String]? = nil) {
            self.serverAddresses = serverAddresses
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicNetflowConfig: Hashable, Sendable, JSON.Coded {
        public var collectorIp: String
        public var activeTimeout: Int64?
        public var collectorPort: Int64?
        public var inactiveTimeout: Int64?
        public var samplingRate: Int64?

        public init(collectorIp: String, activeTimeout: Int64? = nil, collectorPort: Int64? = nil, inactiveTimeout: Int64? = nil, samplingRate: Int64? = nil) {
            self.collectorIp = collectorIp
            self.activeTimeout = activeTimeout
            self.collectorPort = collectorPort
            self.inactiveTimeout = inactiveTimeout
            self.samplingRate = samplingRate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String
        public var perPage: Int64

        public init(count: Int64, cursor: String, perPage: Int64) {
            self.count = count
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryUploadCredentials: Hashable, Sendable, JSON.Coded {
        public var expiresIn: Int64
        public var remote: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var token: String

        public init(expiresIn: Int64, remote: Coder::Coder.Text<IETF.RFC.`3986`.URI>, token: String) {
            self.expiresIn = expiresIn
            self.remote = remote
            self.token = token
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiresIn": expiresIn as Any,
                "remote": remote as Any,
                "token": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
