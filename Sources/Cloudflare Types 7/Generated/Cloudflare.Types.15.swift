public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_791
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetAdvancedResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var ipSet: Int64
        public var name: String
        public let advanced: Cloudflare.DnsSettingsNameserverSetAdvancedResponse.Advanced
        public var nameservers: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember]

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, ipSet: Int64, name: String, nameservers: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember]) {
            self.createdOn = createdOn
            self.id = id
            self.ipSet = ipSet
            self.name = name
            self.nameservers = nameservers
            self.advanced = .`true`
        }

        private init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            ipSet: Int64,
            name: String,
            advanced: Cloudflare.DnsSettingsNameserverSetAdvancedResponse.Advanced,
            nameservers: [Cloudflare.DnsSettingsNameserverSetAdvancedResponseMember]
        ) {
            self.createdOn = createdOn
            self.id = id
            self.ipSet = ipSet
            self.name = name
            self.advanced = advanced
            self.nameservers = nameservers
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponse.Advanced {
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

extension Cloudflare.DnsSettingsNameserverSetAdvancedResponse {
    public enum Advanced: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsSettingsAccountResponse: Hashable, Sendable, JSON.Coded {
        public var flattenAllCnames: Bool
        public var internalDns: Cloudflare.DnsSettingsInternalDnsResponse
        public var multiProvider: Bool
        public var nsTtl: Int64
        public var secondaryOverrides: Bool
        public var soa: Cloudflare.DnsSettingsSoaResponse
        public var zoneMode: Cloudflare.DnsSettingsDnsSettingsAccountResponse.ZoneMode
        public var nameservers: Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers

        public init(
            flattenAllCnames: Bool,
            internalDns: Cloudflare.DnsSettingsInternalDnsResponse,
            multiProvider: Bool,
            nsTtl: Int64,
            secondaryOverrides: Bool,
            soa: Cloudflare.DnsSettingsSoaResponse,
            zoneMode: Cloudflare.DnsSettingsDnsSettingsAccountResponse.ZoneMode,
            nameservers: Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers
        ) {
            self.flattenAllCnames = flattenAllCnames
            self.internalDns = internalDns
            self.multiProvider = multiProvider
            self.nsTtl = nsTtl
            self.secondaryOverrides = secondaryOverrides
            self.soa = soa
            self.zoneMode = zoneMode
            self.nameservers = nameservers
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountResponse.ZoneMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "cdn_only": .cdnOnly
            case "dns_only": .dnsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .cdnOnly: "cdn_only"
        case .dnsOnly: "dns_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare.standard": .cloudflareStandard
            case "cloudflare.advanced": .cloudflareAdvanced
            case "cloudflare.standard.random": .cloudflareStandardRandom
            case "custom.account": .customAccount
            case "custom.tenant": .customTenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareStandard: "cloudflare.standard"
        case .cloudflareAdvanced: "cloudflare.advanced"
        case .cloudflareStandardRandom: "cloudflare.standard.random"
        case .customAccount: "custom.account"
        case .customTenant: "custom.tenant"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareStandard
        case cloudflareAdvanced
        case cloudflareStandardRandom
        case customAccount
        case customTenant
        case other(String)
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountResponse {
    public enum ZoneMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case cdnOnly
        case dnsOnly
        case other(String)
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nameservers: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers.TypeValue

        public init(type: Cloudflare.DnsSettingsDnsSettingsAccountResponse.Nameservers.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailReputationPolicy: Hashable, Sendable, JSON.Coded {
        public var complaint: Cloudflare.EmailReputationThreshold
        public var customerBounce: Cloudflare.EmailReputationThreshold
        public var spamRejection: Cloudflare.EmailReputationThreshold
        public var suspensionAfterHours: Int64

        public init(
            complaint: Cloudflare.EmailReputationThreshold,
            customerBounce: Cloudflare.EmailReputationThreshold,
            spamRejection: Cloudflare.EmailReputationThreshold,
            suspensionAfterHours: Int64
        ) {
            self.complaint = complaint
            self.customerBounce = customerBounce
            self.spamRejection = spamRejection
            self.suspensionAfterHours = suspensionAfterHours
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsRuleOutput: Hashable, Sendable, JSON.Coded {
        public var fields: [Cloudflare.FieldExtractorsFieldOutput]
        public var ref: String
        public var description: String?

        public init(fields: [Cloudflare.FieldExtractorsFieldOutput], ref: String, description: String? = nil) {
            self.fields = fields
            self.ref = ref
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipBaseCondition: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var `operator`: Cloudflare.FlagshipBaseCondition.Operator
        public var value: Cloudflare.FlagshipJsonValue
        public var caseSensitive: Bool?

        public init(attribute: String, operator: Cloudflare.FlagshipBaseCondition.Operator, value: Cloudflare.FlagshipJsonValue, caseSensitive: Bool? = nil) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.value = value
            self.caseSensitive = caseSensitive
        }
    }
}

extension Cloudflare.FlagshipBaseCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not_equals": .notEquals
            case "greater_than": .greaterThan
            case "less_than": .lessThan
            case "greater_than_or_equals": .greaterThanOrEquals
            case "less_than_or_equals": .lessThanOrEquals
            case "contains": .contains
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "in": .`in`
            case "not_in": .notIn
            case "has": .has
            case "not_has": .notHas
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "not_equals"
        case .greaterThan: "greater_than"
        case .lessThan: "less_than"
        case .greaterThanOrEquals: "greater_than_or_equals"
        case .lessThanOrEquals: "less_than_or_equals"
        case .contains: "contains"
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .`in`: "in"
        case .notIn: "not_in"
        case .has: "has"
        case .notHas: "not_has"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipBaseCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case greaterThan
        case lessThan
        case greaterThanOrEquals
        case lessThanOrEquals
        case contains
        case startsWith
        case endsWith
        case `in`
        case notIn
        case has
        case notHas
        case other(String)
    }
}

extension Cloudflare {
    public enum HyperdriveHyperdriveCachingCreate: Hashable, Sendable, JSON.Coded {
        indirect case hyperdriveHyperdriveCachingCreateDisabled(Cloudflare.HyperdriveHyperdriveCachingCreateDisabled)
        indirect case hyperdriveHyperdriveCachingCreateEnabled(Cloudflare.HyperdriveHyperdriveCachingCreateEnabled)
        case other(JSON)
    }
}

extension Cloudflare.HyperdriveHyperdriveCachingCreate {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["disabled"] == .bool(true) {
                    return .hyperdriveHyperdriveCachingCreateDisabled(try Cloudflare.HyperdriveHyperdriveCachingCreateDisabled.coder.parse(json: json))
                }
                if json.isObject { return .hyperdriveHyperdriveCachingCreateEnabled(try Cloudflare.HyperdriveHyperdriveCachingCreateEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hyperdriveHyperdriveCachingCreateDisabled(let value): try Cloudflare.HyperdriveHyperdriveCachingCreateDisabled.coder.json(value)
                case .hyperdriveHyperdriveCachingCreateEnabled(let value): try Cloudflare.HyperdriveHyperdriveCachingCreateEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantPublicRequest: Hashable, Sendable, JSON.Coded {
        public var hero: Cloudflare.ImagesImageVariantPublicRequest.Hero?

        public init(hero: Cloudflare.ImagesImageVariantPublicRequest.Hero? = nil) {
            self.hero = hero
        }
    }
}

extension Cloudflare.ImagesImageVariantPublicRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hero: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var options: Cloudflare.ImagesImageVariantOptions
        @Named("neverRequireSignedURLs")
        public var neverRequireSignedUrls: Bool?

        public init(id: String, options: Cloudflare.ImagesImageVariantOptions, neverRequireSignedUrls: Bool? = nil) {
            self.id = id
            self.options = options
            self.neverRequireSignedUrls = neverRequireSignedUrls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotInterface: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var operstate: String
        public var healthReason: String?
        public var healthScore: Double?
        public var ipAddresses: [Cloudflare.MconnTelemetrySnapshotInterfaceAddress]?
        public var speed: Double?

        public init(
            name: String,
            operstate: String,
            healthReason: String? = nil,
            healthScore: Double? = nil,
            ipAddresses: [Cloudflare.MconnTelemetrySnapshotInterfaceAddress]? = nil,
            speed: Double? = nil
        ) {
            self.name = name
            self.operstate = operstate
            self.healthReason = healthReason
            self.healthScore = healthScore
            self.ipAddresses = ipAddresses
            self.speed = speed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryCreatedRepository: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var readiness: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Readiness
        public var source: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Source
        public var importError: Cloudflare.ImportError?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            readiness: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Readiness,
            source: Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Source,
            importError: Cloudflare.ImportError? = nil
        ) {
            self.id = id
            self.name = name
            self.readiness = readiness
            self.source = source
            self.importError = importError
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Readiness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_source": .awaitingSource
            case "processing": .processing
            case "ready": .ready
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingSource: "awaiting_source"
        case .processing: "processing"
        case .ready: "ready"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upload": .upload
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upload: "upload"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository {
    public enum Readiness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingSource
        case processing
        case ready
        case failed
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreatedRepository {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upload
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var timeRange: Cloudflare.TimeRange

        public init(timeRange: Cloudflare.TimeRange) {
            self.timeRange = timeRange
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemHostnameFull: Hashable, Sendable, JSON.Coded {
        public var hostname: Cloudflare.ListsItemHostname
        public var createdOn: String
        public var id: String
        public var modifiedOn: String
        public var comment: String?

        public init(hostname: Cloudflare.ListsItemHostname, createdOn: String, id: String, modifiedOn: String, comment: String? = nil) {
            self.hostname = hostname
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemRedirectFull: Hashable, Sendable, JSON.Coded {
        public var redirect: Cloudflare.ListsItemRedirect
        public var createdOn: String
        public var id: String
        public var modifiedOn: String
        public var comment: String?

        public init(redirect: Cloudflare.ListsItemRedirect, createdOn: String, id: String, modifiedOn: String, comment: String? = nil) {
            self.redirect = redirect
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamPermissions: Hashable, Sendable, JSON.Coded {
        public var analytics: Cloudflare.IamGrants?
        public var billing: Cloudflare.IamGrants?
        public var cachePurge: Cloudflare.IamGrants?
        public var dns: Cloudflare.IamGrants?
        public var dnsRecords: Cloudflare.IamGrants?
        public var lb: Cloudflare.IamGrants?
        public var logs: Cloudflare.IamGrants?
        public var organization: Cloudflare.IamGrants?
        public var ssl: Cloudflare.IamGrants?
        public var waf: Cloudflare.IamGrants?
        public var zoneSettings: Cloudflare.IamGrants?
        public var zones: Cloudflare.IamGrants?

        public init(
            analytics: Cloudflare.IamGrants? = nil,
            billing: Cloudflare.IamGrants? = nil,
            cachePurge: Cloudflare.IamGrants? = nil,
            dns: Cloudflare.IamGrants? = nil,
            dnsRecords: Cloudflare.IamGrants? = nil,
            lb: Cloudflare.IamGrants? = nil,
            logs: Cloudflare.IamGrants? = nil,
            organization: Cloudflare.IamGrants? = nil,
            ssl: Cloudflare.IamGrants? = nil,
            waf: Cloudflare.IamGrants? = nil,
            zoneSettings: Cloudflare.IamGrants? = nil,
            zones: Cloudflare.IamGrants? = nil
        ) {
            self.analytics = analytics
            self.billing = billing
            self.cachePurge = cachePurge
            self.dns = dns
            self.dnsRecords = dnsRecords
            self.lb = lb
            self.logs = logs
            self.organization = organization
            self.ssl = ssl
            self.waf = waf
            self.zoneSettings = zoneSettings
            self.zones = zones
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsARecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var privateRouting: Bool?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            privateRouting: Bool? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.privateRouting = privateRouting
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsAAAARecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>?
        public var privateRouting: Bool?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>? = nil,
            privateRouting: Bool? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.privateRouting = privateRouting
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsCNAMERecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsCNAMERecord.Settings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsCNAMERecord.Settings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsCNAMERecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var ipv4Only: Bool?
        public var ipv6Only: Bool?
        public var flattenCname: Bool?

        public init(ipv4Only: Bool? = nil, ipv6Only: Bool? = nil, flattenCname: Bool? = nil) {
            self.ipv4Only = ipv4Only
            self.ipv6Only = ipv6Only
            self.flattenCname = flattenCname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsMXRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: Coder::Coder.Text<Domain::Domain>?
        public var priority: Int64?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: Coder::Coder.Text<Domain::Domain>? = nil,
            priority: Int64? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.priority = priority
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsNSRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsOPENPGPKEYRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsPTRRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsTXTRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsCAARecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsCAARecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsCAARecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsCAARecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var flags: Int64?
        public var tag: String?
        public var value: String?

        public init(flags: Int64? = nil, tag: String? = nil, value: String? = nil) {
            self.flags = flags
            self.tag = tag
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsCERTRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsCERTRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsCERTRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsCERTRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var certificate: String?
        public var keyTag: Int64?
        public var type: Int64?

        public init(algorithm: Int64? = nil, certificate: String? = nil, keyTag: Int64? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.certificate = certificate
            self.keyTag = keyTag
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDNSKEYRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsDNSKEYRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsDNSKEYRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDNSKEYRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var flags: Int64?
        public var `protocol`: Int64?
        public var publicKey: String?

        public init(algorithm: Int64? = nil, flags: Int64? = nil, protocol: Int64? = nil, publicKey: String? = nil) {
            self.algorithm = algorithm
            self.flags = flags
            self.`protocol` = `protocol`
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDSRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsDSRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsDSRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDSRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var digest: String?
        public var digestType: Int64?
        public var keyTag: Int64?

        public init(algorithm: Int64? = nil, digest: String? = nil, digestType: Int64? = nil, keyTag: Int64? = nil) {
            self.algorithm = algorithm
            self.digest = digest
            self.digestType = digestType
            self.keyTag = keyTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsHTTPSRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}
