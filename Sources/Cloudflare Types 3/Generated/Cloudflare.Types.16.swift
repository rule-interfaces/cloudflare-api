public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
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
    public struct PostureRemediationJobAssetField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: Cloudflare.PostureRemediationJobAssetField.Value
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(name: String, value: Cloudflare.PostureRemediationJobAssetField.Value, link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.name = name
            self.value = value
            self.link = link
        }
    }
}

extension Cloudflare.PostureRemediationJobAssetField.Value {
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

extension Cloudflare.PostureRemediationJobAssetField {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureIntegrationPolicy: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var complianceLevel: String?
        public var dlpEnabled: Bool?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var permissions: [String]?

        public init(
            clientId: String? = nil,
            complianceLevel: String? = nil,
            dlpEnabled: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            permissions: [String]? = nil
        ) {
            self.clientId = clientId
            self.complianceLevel = complianceLevel
            self.dlpEnabled = dlpEnabled
            self.id = id
            self.link = link
            self.name = name
            self.permissions = permissions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureVendor: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var name: String
        public var staticLogo: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var ztEnrollments: [String]
        public var description: String?
        public var policies: [JSON]?

        public init(
            displayName: String,
            id: String,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            name: String,
            staticLogo: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            ztEnrollments: [String],
            description: String? = nil,
            policies: [JSON]? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.logo = logo
            self.name = name
            self.staticLogo = staticLogo
            self.ztEnrollments = ztEnrollments
            self.description = description
            self.policies = policies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureZeroTrustProduct: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var displayName: String?
        public var enabled: Bool?
        public var id: String?

        public init(description: String? = nil, displayName: String? = nil, enabled: Bool? = nil, id: String? = nil) {
            self.description = description
            self.displayName = displayName
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingRemediation: Hashable, Sendable, JSON.Coded {
        public var frameworks: [String]
        public var guide: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var impact: String
        public var locale: String
        public var threat: String

        public init(frameworks: [String], guide: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, impact: String, locale: String, threat: String) {
            self.frameworks = frameworks
            self.guide = guide
            self.id = id
            self.impact = impact
            self.locale = locale
            self.threat = threat
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetCategory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var vendor: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var service: String?

        public init(type: String, vendor: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, service: String? = nil) {
            self.type = type
            self.vendor = vendor
            self.id = id
            self.service = service
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(name: String, value: String, link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.name = name
            self.value = value
            self.link = link
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitColo: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var name: String?

        public init(city: String? = nil, name: String? = nil) {
            self.city = city
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotInterfaceAddress: Hashable, Sendable, JSON.Coded {
        public var interfaceName: String
        public var ipAddress: String

        public init(interfaceName: String, ipAddress: String) {
            self.interfaceName = interfaceName
            self.ipAddress = ipAddress
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportExternalLink: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(title: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.title = title
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneFeatureAuthOverride: Hashable, Sendable, JSON.Coded {
        public var feature: String
        public var authorizationUrl: String?
        public var clientId: String?

        public init(feature: String, authorizationUrl: String? = nil, clientId: String? = nil) {
            self.feature = feature
            self.authorizationUrl = authorizationUrl
            self.clientId = clientId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneDynamicContent: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var type: Cloudflare.OneDynamicContent.TypeValue
        public var urlTemplate: String?
        public var valueFrom: String?

        public init(label: String, type: Cloudflare.OneDynamicContent.TypeValue, urlTemplate: String? = nil, valueFrom: String? = nil) {
            self.label = label
            self.type = type
            self.urlTemplate = urlTemplate
            self.valueFrom = valueFrom
        }
    }
}

extension Cloudflare.OneDynamicContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "copy_block": .copyBlock
            case "external_link": .externalLink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copyBlock: "copy_block"
        case .externalLink: "external_link"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OneDynamicContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copyBlock
        case externalLink
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneFormField: Hashable, Sendable, JSON.Coded {
        public var isUsedInCreate: Bool
        public var isUsedInUpdate: Bool
        public var label: String
        public var name: String
        public var required: Bool
        public var type: Cloudflare.OneFormField.TypeValue
        public var defaultValue: String?
        public var description: String?
        public var placeholder: String?
        public var readonly: Bool?
        public var supportedFileTypes: [String]?

        public init(
            isUsedInCreate: Bool,
            isUsedInUpdate: Bool,
            label: String,
            name: String,
            required: Bool,
            type: Cloudflare.OneFormField.TypeValue,
            defaultValue: String? = nil,
            description: String? = nil,
            placeholder: String? = nil,
            readonly: Bool? = nil,
            supportedFileTypes: [String]? = nil
        ) {
            self.isUsedInCreate = isUsedInCreate
            self.isUsedInUpdate = isUsedInUpdate
            self.label = label
            self.name = name
            self.required = required
            self.type = type
            self.defaultValue = defaultValue
            self.description = description
            self.placeholder = placeholder
            self.readonly = readonly
            self.supportedFileTypes = supportedFileTypes
        }
    }
}

extension Cloudflare.OneFormField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "password": .password
            case "email": .email
            case "file_upload": .fileUpload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .password: "password"
        case .email: "email"
        case .fileUpload: "file_upload"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OneFormField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case password
        case email
        case fileUpload
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorUsageStatsPublisherPrice: Hashable, Sendable, JSON.Coded {
        public var agreementId: String
        public var dealId: String
        public var labels: [String]
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64

        public init(agreementId: String, dealId: String, labels: [String], totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64) {
            self.agreementId = agreementId
            self.dealId = dealId
            self.labels = labels
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlPPUEnabledAgreement: Hashable, Sendable, JSON.Coded {
        public var agreementId: String
        public var labels: [String]
        public var status: Cloudflare.PayPerCrawlPPUEnabledAgreement.Status
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priceUsdMicrocents: Int64?

        public init(
            agreementId: String,
            labels: [String],
            status: Cloudflare.PayPerCrawlPPUEnabledAgreement.Status,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priceUsdMicrocents: Int64? = nil
        ) {
            self.agreementId = agreementId
            self.labels = labels
            self.status = status
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.priceUsdMicrocents = priceUsdMicrocents
        }
    }
}

extension Cloudflare.PayPerCrawlPPUEnabledAgreement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proposed": .proposed
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proposed: "proposed"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUEnabledAgreement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proposed
        case accepted
        case rejected
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherUsageStatsPrice: Hashable, Sendable, JSON.Coded {
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64
        public var agreementId: String
        public var dealId: String
        public var labels: [String]

        public init(totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64, agreementId: String, dealId: String, labels: [String]) {
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
            self.agreementId = agreementId
            self.dealId = dealId
            self.labels = labels
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesManager: Hashable, Sendable, JSON.Coded {
        public var source: Cloudflare.OrganizationPoliciesManager.Source
        public var organization: Cloudflare.OrganizationPoliciesManager.Organization?

        public init(source: Cloudflare.OrganizationPoliciesManager.Source, organization: Cloudflare.OrganizationPoliciesManager.Organization? = nil) {
            self.source = source
            self.organization = organization
        }
    }
}

extension Cloudflare.OrganizationPoliciesManager.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "self": .`self`
            case "inherited": .inherited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .`self`: "self"
        case .inherited: "inherited"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.OrganizationPoliciesManager {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case `self`
        case inherited
        case other(String)
    }
}

extension Cloudflare {
    public enum OrganizationsUserTenantAllocationValue: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([Cloudflare.OrganizationsUserTenantAllocationValue])
        case other(JSON)
    }
}

extension Cloudflare.OrganizationsUserTenantAllocationValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.OrganizationsUserTenantAllocationValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.OrganizationsUserTenantAllocationValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryPlanPropertiesInfo: Hashable, Sendable, JSON.Coded {
        public var business: Int64?
        public var enterprise: Int64?
        public var free: Int64?
        public var pro: Int64?

        public init(business: Int64? = nil, enterprise: Int64? = nil, free: Int64? = nil, pro: Int64? = nil) {
            self.business = business
            self.enterprise = enterprise
            self.free = free
            self.pro = pro
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraNetwork: Hashable, Sendable, JSON.Coded {
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.tunnelId = tunnelId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraResolverNetwork: Hashable, Sendable, JSON.Coded {
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resolverIps: [String]?

        public init(tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, resolverIps: [String]? = nil) {
            self.tunnelId = tunnelId
            self.resolverIps = resolverIps
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitNodeResult: Hashable, Sendable, JSON.Coded {
        public var asn: String?
        public var ip: String?
        public var labels: [String]?
        public var maxRttMs: Double?
        public var meanRttMs: Double?
        public var minRttMs: Double?
        public var name: String?
        public var packetCount: Int64?
        public var stdDevRttMs: Double?

        public init(
            asn: String? = nil,
            ip: String? = nil,
            labels: [String]? = nil,
            maxRttMs: Double? = nil,
            meanRttMs: Double? = nil,
            minRttMs: Double? = nil,
            name: String? = nil,
            packetCount: Int64? = nil,
            stdDevRttMs: Double? = nil
        ) {
            self.asn = asn
            self.ip = ip
            self.labels = labels
            self.maxRttMs = maxRttMs
            self.meanRttMs = meanRttMs
            self.minRttMs = minRttMs
            self.name = name
            self.packetCount = packetCount
            self.stdDevRttMs = stdDevRttMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotQdiscCakeOptions: Hashable, Sendable, JSON.Coded {
        public var ackFilter: String
        public var bandwidth: Double
        public var diffserv: String
        public var flowmode: String
        public var fwmark: String
        public var ingress: Bool
        public var nat: Bool
        public var overhead: Double
        public var raw: Bool
        public var rtt: Double
        public var splitGso: Bool
        public var wash: Bool
        public var atm: String?
        public var autorate: String?
        public var memlimit: Double?
        public var mpu: Double?

        public init(
            ackFilter: String,
            bandwidth: Double,
            diffserv: String,
            flowmode: String,
            fwmark: String,
            ingress: Bool,
            nat: Bool,
            overhead: Double,
            raw: Bool,
            rtt: Double,
            splitGso: Bool,
            wash: Bool,
            atm: String? = nil,
            autorate: String? = nil,
            memlimit: Double? = nil,
            mpu: Double? = nil
        ) {
            self.ackFilter = ackFilter
            self.bandwidth = bandwidth
            self.diffserv = diffserv
            self.flowmode = flowmode
            self.fwmark = fwmark
            self.ingress = ingress
            self.nat = nat
            self.overhead = overhead
            self.raw = raw
            self.rtt = rtt
            self.splitGso = splitGso
            self.wash = wash
            self.atm = atm
            self.autorate = autorate
            self.memlimit = memlimit
            self.mpu = mpu
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotQdiscCakeTin: Hashable, Sendable, JSON.Coded {
        public var ackDrops: Double
        public var avgDelayUs: Double
        public var backlogBytes: Double
        public var baseDelayUs: Double
        public var bulkFlows: Double
        public var drops: Double
        public var ecnMark: Double
        public var flowQuantum: Double
        public var intervalUs: Double
        public var maxPktLen: Double
        public var peakDelayUs: Double
        public var sentBytes: Double
        public var sentPackets: Double
        public var sparseFlows: Double
        public var targetUs: Double
        public var thresholdRate: Double
        public var unresponsiveFlows: Double
        public var wayCollisions: Double
        public var wayIndirectHits: Double
        public var wayMisses: Double

        public init(
            ackDrops: Double,
            avgDelayUs: Double,
            backlogBytes: Double,
            baseDelayUs: Double,
            bulkFlows: Double,
            drops: Double,
            ecnMark: Double,
            flowQuantum: Double,
            intervalUs: Double,
            maxPktLen: Double,
            peakDelayUs: Double,
            sentBytes: Double,
            sentPackets: Double,
            sparseFlows: Double,
            targetUs: Double,
            thresholdRate: Double,
            unresponsiveFlows: Double,
            wayCollisions: Double,
            wayIndirectHits: Double,
            wayMisses: Double
        ) {
            self.ackDrops = ackDrops
            self.avgDelayUs = avgDelayUs
            self.backlogBytes = backlogBytes
            self.baseDelayUs = baseDelayUs
            self.bulkFlows = bulkFlows
            self.drops = drops
            self.ecnMark = ecnMark
            self.flowQuantum = flowQuantum
            self.intervalUs = intervalUs
            self.maxPktLen = maxPktLen
            self.peakDelayUs = peakDelayUs
            self.sentBytes = sentBytes
            self.sentPackets = sentPackets
            self.sparseFlows = sparseFlows
            self.targetUs = targetUs
            self.thresholdRate = thresholdRate
            self.unresponsiveFlows = unresponsiveFlows
            self.wayCollisions = wayCollisions
            self.wayIndirectHits = wayIndirectHits
            self.wayMisses = wayMisses
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportReachability: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var reachable: Bool
        public var via: String

        public init(consumer: String, reachable: Bool, via: String) {
            self.consumer = consumer
            self.reachable = reachable
            self.via = via
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportTraceStep: Hashable, Sendable, JSON.Coded {
        public var line: Int64
        public var path: String
        public var scope: String
        public var why: String
        public var repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(line: Int64, path: String, scope: String, why: String, repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.line = line
            self.path = path
            self.scope = scope
            self.why = why
            self.repo = repo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryReportWafRules: Hashable, Sendable, JSON.Coded {
        public var broad: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad?
        public var targeted: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted?

        public init(broad: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad? = nil, targeted: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted? = nil) {
            self.broad = broad
            self.targeted = targeted
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "managed_challenge": .managedChallenge
            case "js_challenge": .jsChallenge
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .managedChallenge: "managed_challenge"
        case .jsChallenge: "js_challenge"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Confidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case managedChallenge
        case jsChallenge
        case log
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "managed_challenge": .managedChallenge
            case "js_challenge": .jsChallenge
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .managedChallenge: "managed_challenge"
        case .jsChallenge: "js_challenge"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Confidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case managedChallenge
        case jsChallenge
        case log
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Broad: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Action
        public var confidence: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Confidence
        public var description: String
        public var expression: String
        public var falsePositiveRisk: String
        public var name: String
        public var rationale: String

        public init(
            action: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Action,
            confidence: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Broad.Confidence,
            description: String,
            expression: String,
            falsePositiveRisk: String,
            name: String,
            rationale: String
        ) {
            self.action = action
            self.confidence = confidence
            self.description = description
            self.expression = expression
            self.falsePositiveRisk = falsePositiveRisk
            self.name = name
            self.rationale = rationale
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targeted: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Action
        public var confidence: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Confidence
        public var description: String
        public var expression: String
        public var falsePositiveRisk: String
        public var name: String
        public var rationale: String

        public init(
            action: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Action,
            confidence: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules.Targeted.Confidence,
            description: String,
            expression: String,
            falsePositiveRisk: String,
            name: String,
            rationale: String
        ) {
            self.action = action
            self.confidence = confidence
            self.description = description
            self.expression = expression
            self.falsePositiveRisk = falsePositiveRisk
            self.name = name
            self.rationale = rationale
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportErrorPath: Hashable, Sendable, JSON.Coded {
        public var hits: Double
        public var host: String
        public var id: String
        public var path: String
        public var status: Int64

        public init(hits: Double, host: String, id: String, path: String, status: Int64) {
            self.hits = hits
            self.host = host
            self.id = id
            self.path = path
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportHotPath: Hashable, Sendable, JSON.Coded {
        public var hits: Double
        public var host: String
        public var id: String
        public var path: String
        public var topStatus: Int64

        public init(hits: Double, host: String, id: String, path: String, topStatus: Int64) {
            self.hits = hits
            self.host = host
            self.id = id
            self.path = path
            self.topStatus = topStatus
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPath: Hashable, Sendable, JSON.Coded {
        public var errorRate: Double
        public var estimatedRequests: Double
        public var host: String
        public var id: String
        public var path: String
        public var avgOriginLatencyMs: Double?

        public init(errorRate: Double, estimatedRequests: Double, host: String, id: String, path: String, avgOriginLatencyMs: Double? = nil) {
            self.errorRate = errorRate
            self.estimatedRequests = estimatedRequests
            self.host = host
            self.id = id
            self.path = path
            self.avgOriginLatencyMs = avgOriginLatencyMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneSelectedGitLabResource: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String
        public var path: String
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(displayName: String, id: String, path: String, uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.displayName = displayName
            self.id = id
            self.path = path
            self.uri = uri
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportObservedPath: Hashable, Sendable, JSON.Coded {
        public var hitVolume: Double
        public var host: String
        public var id: String
        public var path: String

        public init(hitVolume: Double, host: String, id: String, path: String) {
            self.hitVolume = hitVolume
            self.host = host
            self.id = id
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPerformance: Hashable, Sendable, JSON.Coded {
        public var errorRate: Double
        public var estimatedRequests: Double
        public var avgOriginLatencyMs: Double?

        public init(errorRate: Double, estimatedRequests: Double, avgOriginLatencyMs: Double? = nil) {
            self.errorRate = errorRate
            self.estimatedRequests = estimatedRequests
            self.avgOriginLatencyMs = avgOriginLatencyMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryReportWebAssetsRisk: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}
