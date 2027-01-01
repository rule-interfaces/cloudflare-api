public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_4648
public import IETF_RFC_791
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_791
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdrivePlanetScaleIntegration: Hashable, Sendable, JSON.Coded {
        public var databaseBranchName: String
        public var databaseName: String
        public var organizationName: String
        public let provider: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Provider
        public var scheme: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Scheme
        public var customDatabaseName: String?

        public init(
            databaseBranchName: String,
            databaseName: String,
            organizationName: String,
            scheme: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Scheme,
            customDatabaseName: String? = nil
        ) {
            self.databaseBranchName = databaseBranchName
            self.databaseName = databaseName
            self.organizationName = organizationName
            self.scheme = scheme
            self.customDatabaseName = customDatabaseName
            self.provider = .planetscale
        }

        private init(
            databaseBranchName: String,
            databaseName: String,
            organizationName: String,
            provider: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Provider,
            scheme: Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Scheme,
            customDatabaseName: String?
        ) {
            self.databaseBranchName = databaseBranchName
            self.databaseName = databaseName
            self.organizationName = organizationName
            self.provider = provider
            self.scheme = scheme
            self.customDatabaseName = customDatabaseName
        }
    }
}

extension Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgres": .postgres
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgres: "postgres"
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case planetscale
    }
}

extension Cloudflare.HyperdriveHyperdrivePlanetScaleIntegration {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgres
        case postgresql
        case mysql
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsLastUploadSummary: Hashable, Sendable, JSON.Coded {
        public var persisted: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Persisted?
        public var skipped: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Skipped?
        public var uploaded: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Uploaded?

        public init(
            persisted: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Persisted? = nil,
            skipped: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Skipped? = nil,
            uploaded: Cloudflare.CustomIndicatorFeedsLastUploadSummary.Uploaded? = nil
        ) {
            self.persisted = persisted
            self.skipped = skipped
            self.uploaded = uploaded
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsLastUploadSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Persisted: Hashable, Sendable, JSON.Coded {
        public var domainsAdded: Int64?
        public var domainsRemoved: Int64?
        public var ipsAdded: Int64?
        public var ipsRemoved: Int64?
        public var urlsAdded: Int64?
        public var urlsRemoved: Int64?

        public init(domainsAdded: Int64? = nil, domainsRemoved: Int64? = nil, ipsAdded: Int64? = nil, ipsRemoved: Int64? = nil, urlsAdded: Int64? = nil, urlsRemoved: Int64? = nil) {
            self.domainsAdded = domainsAdded
            self.domainsRemoved = domainsRemoved
            self.ipsAdded = ipsAdded
            self.ipsRemoved = ipsRemoved
            self.urlsAdded = urlsAdded
            self.urlsRemoved = urlsRemoved
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsLastUploadSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var allowlistedDomains: Int64?
        public var expiredIndicators: Int64?
        public var invalidIndicators: Int64?

        public init(allowlistedDomains: Int64? = nil, expiredIndicators: Int64? = nil, invalidIndicators: Int64? = nil) {
            self.allowlistedDomains = allowlistedDomains
            self.expiredIndicators = expiredIndicators
            self.invalidIndicators = invalidIndicators
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsLastUploadSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uploaded: Hashable, Sendable, JSON.Coded {
        public var domains: Int64?
        public var ips: Int64?
        public var urls: Int64?

        public init(domains: Int64? = nil, ips: Int64? = nil, urls: Int64? = nil) {
            self.domains = domains
            self.ips = ips
            self.urls = urls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamMemberPermissionGroup: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamMemberResourceGroup: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamGrants: Hashable, Sendable, JSON.Coded {
        public var read: Bool?
        public var write: Bool?

        public init(read: Bool? = nil, write: Bool? = nil) {
            self.read = read
            self.write = write
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOauthClientUriVerification: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.IamOauthClientUriVerification.Status?
        public var text: String?

        public init(status: Cloudflare.IamOauthClientUriVerification.Status? = nil, text: String? = nil) {
            self.status = status
            self.text = text
        }
    }
}

extension Cloudflare.IamOauthClientUriVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "verified": .verified
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .verified: "verified"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClientUriVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case verified
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DurableObjectNamespaces: Hashable, Sendable, JSON.Coded {
        public var namespaceId: String

        public init(namespaceId: String) {
            self.namespaceId = namespaceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1Databases: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DurableObjectNamespaces2: Hashable, Sendable, JSON.Coded {
        public var namespaceId: String

        public init(namespaceId: String) {
            self.namespaceId = namespaceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryNameAncestor: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String

        public init(kind: String, name: String) {
            self.kind = kind
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryNameVariant: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var key: String
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, key: String, parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
            self.key = key
            self.parentId = parentId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsFilterField: Hashable, Sendable, JSON.Coded {
        public var deprecated: Bool
        public var fieldType: String
        public var map: Bool
        public var splat: Bool
        public var uiString: String
        public var wfString: String
        public var falseLabel: String?
        public var operators: [String]?
        public var trueLabel: String?
        public var values: [String]?

        public init(
            deprecated: Bool,
            fieldType: String,
            map: Bool,
            splat: Bool,
            uiString: String,
            wfString: String,
            falseLabel: String? = nil,
            operators: [String]? = nil,
            trueLabel: String? = nil,
            values: [String]? = nil
        ) {
            self.deprecated = deprecated
            self.fieldType = fieldType
            self.map = map
            self.splat = splat
            self.uiString = uiString
            self.wfString = wfString
            self.falseLabel = falseLabel
            self.operators = operators
            self.trueLabel = trueLabel
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpsCustomerPreference: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(subscribed: Bool, createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.subscribed = subscribed
            self.createdOn = createdOn
            self.updatedOn = updatedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsInternalDnsResponse: Hashable, Sendable, JSON.Coded {
        public var referenceZoneId: String

        public init(referenceZoneId: String) {
            self.referenceZoneId = referenceZoneId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct DnsSettingsSoaResponse: Hashable, Sendable, JSON.Coded {
        public var expire: Int64
        public var minTtl: Int64
        public var refresh: Int64
        public var retry: Int64
        public var rname: String
        public var ttl: Int64
        public var mname: String?

        public init(expire: Int64, minTtl: Int64, refresh: Int64, retry: Int64, rname: String, ttl: Int64, mname: String? = nil) {
            self.expire = expire
            self.minTtl = minTtl
            self.refresh = refresh
            self.retry = retry
            self.rname = rname
            self.ttl = ttl
            self.mname = mname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnskeySigningKey: Hashable, Sendable, JSON.Coded {
        public var kek: String?
        public var privkey: IETF.RFC.`4648`.Base64.Bytes?
        public var pubkey: String?

        public init(kek: String? = nil, privkey: IETF.RFC.`4648`.Base64.Bytes? = nil, pubkey: String? = nil) {
            self.kek = kek
            self.privkey = privkey
            self.pubkey = pubkey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthDnsRecordInfo: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var id: String?
        public var name: String?
        public var resolved: [String]?
        public var ttl: Int64?
        public var type: String?

        public init(content: String? = nil, id: String? = nil, name: String? = nil, resolved: [String]? = nil, ttl: Int64? = nil, type: String? = nil) {
            self.content = content
            self.id = id
            self.name = name
            self.resolved = resolved
            self.ttl = ttl
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthResolvedDmarcRecord: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var name: String?

        public init(content: String? = nil, name: String? = nil) {
            self.content = content
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallDeletedFilter: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallSchemasConfiguration: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var value: String?

        public init(target: String? = nil, value: String? = nil) {
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallPackageDefinition: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var detectionMode: Cloudflare.FirewallPackageDefinition.DetectionMode
        public var id: String
        public var name: String
        @Absent(Cloudflare.FirewallPackageDefinition.Status.active)
        public let status: Cloudflare.FirewallPackageDefinition.Status
        public var zoneId: String

        public init(description: String, detectionMode: Cloudflare.FirewallPackageDefinition.DetectionMode, id: String, name: String, zoneId: String) {
            self.description = description
            self.detectionMode = detectionMode
            self.id = id
            self.name = name
            self.zoneId = zoneId
            self.status = .active
        }

        private init(
            description: String,
            detectionMode: Cloudflare.FirewallPackageDefinition.DetectionMode,
            id: String,
            name: String,
            status: Cloudflare.FirewallPackageDefinition.Status,
            zoneId: String
        ) {
            self.description = description
            self.detectionMode = detectionMode
            self.id = id
            self.name = name
            self.status = status
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare.FirewallPackageDefinition.DetectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anomaly": .anomaly
            case "traditional": .traditional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anomaly: "anomaly"
        case .traditional: "traditional"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallPackageDefinition.Status {
    public var description: String { rawValue }
}

extension Cloudflare.FirewallPackageDefinition {
    public enum DetectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anomaly
        case traditional
        case other(String)
    }
}

extension Cloudflare.FirewallPackageDefinition {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsamConfigServiceCsamScannerValue: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var emailState: Cloudflare.CsamConfigServiceCsamScannerValue.EmailState?
        public var enabled: Bool?
        public var sources: [String: Bool]?
        public var zonePlan: String?

        public init(email: String? = nil, emailState: Cloudflare.CsamConfigServiceCsamScannerValue.EmailState? = nil, enabled: Bool? = nil, sources: [String: Bool]? = nil, zonePlan: String? = nil) {
            self.email = email
            self.emailState = emailState
            self.enabled = enabled
            self.sources = sources
            self.zonePlan = zonePlan
        }
    }
}

extension Cloudflare.CsamConfigServiceCsamScannerValue.EmailState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "pending": .pending
            case "unverified": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .pending: "pending"
        case .unverified: "unverified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CsamConfigServiceCsamScannerValue {
    public enum EmailState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case pending
        case unverified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var sampling: Cloudflare.Events.Sampling

        public init(sampling: Cloudflare.Events.Sampling) {
            self.sampling = sampling
        }
    }
}

extension Cloudflare.Events.Sampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unsampled": .unsampled
            case "adaptive": .adaptive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unsampled: "unsampled"
        case .adaptive: "adaptive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Events {
    public enum Sampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unsampled
        case adaptive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsResourceReference: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var resourceType: Cloudflare.CwsResourceReference.ResourceType

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, resourceType: Cloudflare.CwsResourceReference.ResourceType) {
            self.id = id
            self.name = name
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare.CwsResourceReference.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployment": .deployment
            case "policy_set": .policySet
            case "policy": .policy
            case "rego_module": .regoModule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deployment: "deployment"
        case .policySet: "policy_set"
        case .policy: "policy"
        case .regoModule: "rego_module"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsResourceReference {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployment
        case policySet
        case policy
        case regoModule
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringRttStats: Hashable, Sendable, JSON.Coded {
        @Named("minRttUs")
        public var minRttUs: Cloudflare.DigitalExperienceMonitoringRttStats.MinRttUs?
        @Named("rttUs")
        public var rttUs: Cloudflare.DigitalExperienceMonitoringRttStats.RttUs?
        @Named("rttVarUs")
        public var rttVarUs: Cloudflare.DigitalExperienceMonitoringRttStats.RttVarUs?

        public init(
            minRttUs: Cloudflare.DigitalExperienceMonitoringRttStats.MinRttUs? = nil,
            rttUs: Cloudflare.DigitalExperienceMonitoringRttStats.RttUs? = nil,
            rttVarUs: Cloudflare.DigitalExperienceMonitoringRttStats.RttVarUs? = nil
        ) {
            self.minRttUs = minRttUs
            self.rttUs = rttUs
            self.rttVarUs = rttVarUs
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringRttStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinRttUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringRttStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RttUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringRttStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RttVarUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTunnelStats: Hashable, Sendable, JSON.Coded {
        @Named("bytesLost")
        public var bytesLost: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesLost?
        @Named("bytesReceived")
        public var bytesReceived: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesReceived?
        @Named("bytesRetransmitted")
        public var bytesRetransmitted: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesRetransmitted?
        @Named("bytesSent")
        public var bytesSent: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesSent?
        @Named("packetsLost")
        public var packetsLost: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsLost?
        @Named("packetsReceived")
        public var packetsReceived: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsReceived?
        @Named("packetsRetransmitted")
        public var packetsRetransmitted: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsRetransmitted?
        @Named("packetsSent")
        public var packetsSent: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsSent?
        @Named("statsWindowMs")
        public var statsWindowMs: Int64?

        public init(
            bytesLost: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesLost? = nil,
            bytesReceived: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesReceived? = nil,
            bytesRetransmitted: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesRetransmitted? = nil,
            bytesSent: Cloudflare.DigitalExperienceMonitoringTunnelStats.BytesSent? = nil,
            packetsLost: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsLost? = nil,
            packetsReceived: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsReceived? = nil,
            packetsRetransmitted: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsRetransmitted? = nil,
            packetsSent: Cloudflare.DigitalExperienceMonitoringTunnelStats.PacketsSent? = nil,
            statsWindowMs: Int64? = nil
        ) {
            self.bytesLost = bytesLost
            self.bytesReceived = bytesReceived
            self.bytesRetransmitted = bytesRetransmitted
            self.bytesSent = bytesSent
            self.packetsLost = packetsLost
            self.packetsReceived = packetsReceived
            self.packetsRetransmitted = packetsRetransmitted
            self.packetsSent = packetsSent
            self.statsWindowMs = statsWindowMs
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesLost: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesReceived: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesRetransmitted: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesSent: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsLost: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsReceived: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsRetransmitted: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsSent: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringIpLocation: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetResponseMember: Hashable, Sendable, JSON.Coded {
        public var ipv4: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]
        public var ipv6: [Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>]
        public var name: String

        public init(ipv4: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>], ipv6: [Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>], name: String) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetAdvancedResponseMember: Hashable, Sendable, JSON.Coded {
        public var ipv4: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]
        public var ipv4Groups: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv4Groups]
        public var ipv6: [Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>]
        public var ipv6Groups: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv6Groups]
        public var name: String

        public init(
            ipv4: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>],
            ipv4Groups: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv4Groups],
            ipv6: [Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>],
            ipv6Groups: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv6Groups],
            name: String
        ) {
            self.ipv4 = ipv4
            self.ipv4Groups = ipv4Groups
            self.ipv6 = ipv6
            self.ipv6Groups = ipv6Groups
            self.name = name
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv4Groups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "a": .a
            case "b": .b
            case "c": .c
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "a"
        case .b: "b"
        case .c: "c"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember.Ipv6Groups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "a": .a
            case "b": .b
            case "c": .c
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "a"
        case .b: "b"
        case .c: "c"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember {
    public enum Ipv4Groups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case other(String)
    }
}

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember {
    public enum Ipv6Groups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailReputationThreshold: Hashable, Sendable, JSON.Coded {
        public var atRiskAt: Double
        public var minimumDenominator: Int64
        public var warningAt: Double

        public init(atRiskAt: Double, minimumDenominator: Int64, warningAt: Double) {
            self.atRiskAt = atRiskAt
            self.minimumDenominator = minimumDenominator
            self.warningAt = warningAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsFieldOutput: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String

        public init(expression: String, name: String) {
            self.expression = expression
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveCachingCreateDisabled: Hashable, Sendable, JSON.Coded {
        public let disabled: Cloudflare.HyperdriveHyperdriveCachingCreateDisabled.Disabled
        public var maxAge: Int64?
        public var staleWhileRevalidate: Int64?

        public init(maxAge: Int64? = nil, staleWhileRevalidate: Int64? = nil) {
            self.maxAge = maxAge
            self.staleWhileRevalidate = staleWhileRevalidate
            self.disabled = .`true`
        }

        private init(disabled: Cloudflare.HyperdriveHyperdriveCachingCreateDisabled.Disabled, maxAge: Int64?, staleWhileRevalidate: Int64?) {
            self.disabled = disabled
            self.maxAge = maxAge
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension Cloudflare.HyperdriveHyperdriveCachingCreateDisabled.Disabled {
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

extension Cloudflare.HyperdriveHyperdriveCachingCreateDisabled {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HyperdriveHyperdriveCachingCreateEnabled: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var maxAge: Int64?
        public var staleWhileRevalidate: Int64?

        public init(disabled: Bool? = nil, maxAge: Int64? = nil, staleWhileRevalidate: Int64? = nil) {
            self.disabled = disabled
            self.maxAge = maxAge
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Cloudflare.Groups.Value

        public init(key: String, value: Cloudflare.Groups.Value) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare.Groups.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Groups {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnskeyRecordHeader: Hashable, Sendable, JSON.Coded {
        @Named("Class")
        public var `class`: Int64?
        @Named("Name")
        public var name: String?
        @Named("Rdlength")
        public var rdlength: Int64?
        @Named("Rrtype")
        public var rrtype: Int64?
        @Named("Ttl")
        public var ttl: Int64?

        public init(class: Int64? = nil, name: String? = nil, rdlength: Int64? = nil, rrtype: Int64? = nil, ttl: Int64? = nil) {
            self.`class` = `class`
            self.name = name
            self.rdlength = rdlength
            self.rrtype = rrtype
            self.ttl = ttl
        }
    }
}
