public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Domain
import Form_IETF_RFC_3339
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
    public struct ManagedTransformsMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?
        public var source: Cloudflare.Source5?

        public init(message: String, code: Int64? = nil, source: Cloudflare.Source5? = nil) {
            self.message = message
            self.code = code
            self.source = source
        }
    }
}

extension Cloudflare {
    public enum MonetizationMonetizationRuleInput: Hashable, Sendable, JSON.Coded {
        indirect case monetizationMonetizationRuleInputFixedPrice(Cloudflare.MonetizationMonetizationRuleInputFixedPrice)
        indirect case monetizationMonetizationRuleInputOriginControlled(Cloudflare.MonetizationMonetizationRuleInputOriginControlled)
        case other(JSON)
    }
}

extension Cloudflare.MonetizationMonetizationRuleInput {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("origin_controlled") {
                    return .monetizationMonetizationRuleInputOriginControlled(try Cloudflare.MonetizationMonetizationRuleInputOriginControlled.coder.parse(json: json))
                }
                if json.isObject && (json["scheme"] == .string("exact") || json["scheme"] == .string("upto")) {
                    return .monetizationMonetizationRuleInputFixedPrice(try Cloudflare.MonetizationMonetizationRuleInputFixedPrice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monetizationMonetizationRuleInputFixedPrice(let value): try Cloudflare.MonetizationMonetizationRuleInputFixedPrice.coder.json(value)
                case .monetizationMonetizationRuleInputOriginControlled(let value): try Cloudflare.MonetizationMonetizationRuleInputOriginControlled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversCustomNS: Hashable, Sendable, JSON.Coded {
        public var dnsRecords: [Cloudflare.DnsRecords]
        public var nsName: Coder::Coder.Text<Domain::Domain>
        public var status: Cloudflare.DnsCustomNameserversCustomNS.Status
        public var zoneTag: String
        public var nsSet: Int64?

        public init(dnsRecords: [Cloudflare.DnsRecords], nsName: Coder::Coder.Text<Domain::Domain>, status: Cloudflare.DnsCustomNameserversCustomNS.Status, zoneTag: String, nsSet: Int64? = nil) {
            self.dnsRecords = dnsRecords
            self.nsName = nsName
            self.status = status
            self.zoneTag = zoneTag
            self.nsSet = nsSet
        }
    }
}

extension Cloudflare.DnsCustomNameserversCustomNS.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "moved": .moved
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .moved: "moved"
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsCustomNameserversCustomNS {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case moved
        case pending
        case verified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewCustomEntry: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var pattern: Cloudflare.DlpPattern
        public var description: String?

        public init(enabled: Bool, name: String, pattern: Cloudflare.DlpPattern, description: String? = nil) {
            self.enabled = enabled
            self.name = name
            self.pattern = pattern
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpNewCustomEntryWithId: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var pattern: Cloudflare.DlpPattern
        public var entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?

        public init(enabled: Bool, name: String, pattern: Cloudflare.DlpPattern, entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, description: String? = nil) {
            self.enabled = enabled
            self.name = name
            self.pattern = pattern
            self.entryId = entryId
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpReferencedIntegrationEntry: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var referencedByDataClasses: [Cloudflare.DlpDataClassRef]
        public var referencedByProfiles: [Cloudflare.DlpEntryProfile]

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, referencedByDataClasses: [Cloudflare.DlpDataClassRef], referencedByProfiles: [Cloudflare.DlpEntryProfile]) {
            self.id = id
            self.name = name
            self.referencedByDataClasses = referencedByDataClasses
            self.referencedByProfiles = referencedByProfiles
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsFirewallDnsFirewallClusterResponse: Hashable, Sendable, JSON.Coded {
        public var deprecateAnyRequests: Bool
        public var ecsFallback: Bool
        public var maximumCacheTtl: Int64
        public var minimumCacheTtl: Int64
        public var name: String
        public var retries: Int64
        public var upstreamIps: [Cloudflare.DnsFirewallDnsFirewallClusterResponse.UpstreamIps]
        public var dnsFirewallIps: [Cloudflare.DnsFirewallDnsFirewallClusterResponse.DnsFirewallIps]
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var attackMitigation: Cloudflare.DnsFirewallAttackMitigation?
        public var negativeCacheTtl: Int64?
        public var ratelimit: Int64?

        public init(
            deprecateAnyRequests: Bool,
            ecsFallback: Bool,
            maximumCacheTtl: Int64,
            minimumCacheTtl: Int64,
            name: String,
            retries: Int64,
            upstreamIps: [Cloudflare.DnsFirewallDnsFirewallClusterResponse.UpstreamIps],
            dnsFirewallIps: [Cloudflare.DnsFirewallDnsFirewallClusterResponse.DnsFirewallIps],
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attackMitigation: Cloudflare.DnsFirewallAttackMitigation? = nil,
            negativeCacheTtl: Int64? = nil,
            ratelimit: Int64? = nil
        ) {
            self.deprecateAnyRequests = deprecateAnyRequests
            self.ecsFallback = ecsFallback
            self.maximumCacheTtl = maximumCacheTtl
            self.minimumCacheTtl = minimumCacheTtl
            self.name = name
            self.retries = retries
            self.upstreamIps = upstreamIps
            self.dnsFirewallIps = dnsFirewallIps
            self.id = id
            self.modifiedOn = modifiedOn
            self.attackMitigation = attackMitigation
            self.negativeCacheTtl = negativeCacheTtl
            self.ratelimit = ratelimit
        }
    }
}

extension Cloudflare.DnsFirewallDnsFirewallClusterResponse.UpstreamIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsFirewallDnsFirewallClusterResponse.DnsFirewallIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsFirewallDnsFirewallClusterResponse {
    public enum UpstreamIps: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension Cloudflare.DnsFirewallDnsFirewallClusterResponse {
    public enum DnsFirewallIps: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inbound: Hashable, Sendable, JSON.Coded {
        public var lines: [Cloudflare.EmailSecurityTraceLine]?
        public var pending: Bool?

        public init(lines: [Cloudflare.EmailSecurityTraceLine]? = nil, pending: Bool? = nil) {
            self.lines = lines
            self.pending = pending
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanCatchAllRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleCatchallAction]
        public var matchers: [Cloudflare.EmailRuleCatchallMatcher]
        public var enabled: Bool?

        public init(actions: [Cloudflare.EmailRuleCatchallAction], matchers: [Cloudflare.EmailRuleCatchallMatcher], enabled: Bool? = nil) {
            self.actions = actions
            self.matchers = matchers
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]?
        public var enabled: Bool?
        public var id: String?
        public var matchers: [Cloudflare.EmailRuleMatcher]?
        public var name: String?
        public var priority: Int64?
        public var source: Cloudflare.EmailAccountRule.Source?
        public var tag: String?
        public var zone: Cloudflare.EmailAccountRule.Zone?

        public init(
            actions: [Cloudflare.EmailRuleAction]? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            matchers: [Cloudflare.EmailRuleMatcher]? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            source: Cloudflare.EmailAccountRule.Source? = nil,
            tag: String? = nil,
            zone: Cloudflare.EmailAccountRule.Zone? = nil
        ) {
            self.actions = actions
            self.enabled = enabled
            self.id = id
            self.matchers = matchers
            self.name = name
            self.priority = priority
            self.source = source
            self.tag = tag
            self.zone = zone
        }
    }
}

extension Cloudflare.EmailAccountRule.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAccountRule {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension Cloudflare.EmailAccountRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zone: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var tag: String?

        public init(name: String? = nil, tag: String? = nil) {
            self.name = name
            self.tag = tag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsEntitlement: Hashable, Sendable, JSON.Coded {
        public var allocation: Cloudflare.EntitlementsAllocation
        public var createdDate: String
        public var deletedDate: String
        public var editedDate: String
        public var feature: Cloudflare.EntitlementsFeature
        public var id: String

        public init(allocation: Cloudflare.EntitlementsAllocation, createdDate: String, deletedDate: String, editedDate: String, feature: Cloudflare.EntitlementsFeature, id: String) {
            self.allocation = allocation
            self.createdDate = createdDate
            self.deletedDate = deletedDate
            self.editedDate = editedDate
            self.feature = feature
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsApiError: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String
        public var source: Cloudflare.Source4?

        public init(code: Double, message: String, source: Cloudflare.Source4? = nil) {
            self.code = code
            self.message = message
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScope: Hashable, Sendable, JSON.Coded {
        public var key: JSON
        public var objects: [Cloudflare.IamScopeObject]

        public init(key: JSON, objects: [Cloudflare.IamScopeObject]) {
            self.key = key
            self.objects = objects
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageKeysResponse: Hashable, Sendable, JSON.Coded {
        public var keys: [Cloudflare.ImagesImageKeys]?

        public init(keys: [Cloudflare.ImagesImageKeys]? = nil) {
            self.keys = keys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesStats: Hashable, Sendable, JSON.Coded {
        public var count: Cloudflare.ImagesImagesStatsCount?

        public init(count: Cloudflare.ImagesImagesStatsCount? = nil) {
            self.count = count
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantDefinition: Hashable, Sendable, JSON.Coded {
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
    public struct IntelDomain: Hashable, Sendable, JSON.Coded {
        public var additionalInformation: Cloudflare.IntelAdditionalInformation?
        public var application: Cloudflare.IntelApplication?
        public var contentCategories: [Cloudflare.IntelDomain.ContentCategories]?
        public var domain: String?
        public var inheritedContentCategories: [Cloudflare.IntelCategoryWithSuperCategoryId]?
        public var inheritedFrom: String?
        public var inheritedRiskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]?
        public var popularityRank: Int64?
        public var resolvesToRefs: [Cloudflare.IntelResolvesToRef]?
        public var riskScore: Double?
        public var riskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]?

        public init(
            additionalInformation: Cloudflare.IntelAdditionalInformation? = nil,
            application: Cloudflare.IntelApplication? = nil,
            contentCategories: [Cloudflare.IntelDomain.ContentCategories]? = nil,
            domain: String? = nil,
            inheritedContentCategories: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil,
            inheritedFrom: String? = nil,
            inheritedRiskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil,
            popularityRank: Int64? = nil,
            resolvesToRefs: [Cloudflare.IntelResolvesToRef]? = nil,
            riskScore: Double? = nil,
            riskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil
        ) {
            self.additionalInformation = additionalInformation
            self.application = application
            self.contentCategories = contentCategories
            self.domain = domain
            self.inheritedContentCategories = inheritedContentCategories
            self.inheritedFrom = inheritedFrom
            self.inheritedRiskTypes = inheritedRiskTypes
            self.popularityRank = popularityRank
            self.resolvesToRefs = resolvesToRefs
            self.riskScore = riskScore
            self.riskTypes = riskTypes
        }
    }
}

extension Cloudflare.IntelDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentCategories: Hashable, Sendable, JSON.Coded {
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
    public struct IntelSchemasIp: Hashable, Sendable, JSON.Coded {
        public var belongsToRef: Cloudflare.IntelSchemasIp.BelongsToRef?
        public var ip: Cloudflare.IntelIp?
        public var riskTypes: [Cloudflare.IntelSchemasIp.RiskTypes]?

        public init(belongsToRef: Cloudflare.IntelSchemasIp.BelongsToRef? = nil, ip: Cloudflare.IntelIp? = nil, riskTypes: [Cloudflare.IntelSchemasIp.RiskTypes]? = nil) {
            self.belongsToRef = belongsToRef
            self.ip = ip
            self.riskTypes = riskTypes
        }
    }
}

extension Cloudflare.IntelSchemasIp.BelongsToRef.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hosting_provider": .hostingProvider
            case "isp": .isp
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostingProvider: "hosting_provider"
        case .isp: "isp"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IntelSchemasIp.BelongsToRef {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostingProvider
        case isp
        case organization
        case other(String)
    }
}

extension Cloudflare.IntelSchemasIp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BelongsToRef: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var description: String?
        public var id: String?
        public var type: Cloudflare.IntelSchemasIp.BelongsToRef.TypeValue?
        public var value: String?

        public init(country: String? = nil, description: String? = nil, id: String? = nil, type: Cloudflare.IntelSchemasIp.BelongsToRef.TypeValue? = nil, value: String? = nil) {
            self.country = country
            self.description = description
            self.id = id
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.IntelSchemasIp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskTypes: Hashable, Sendable, JSON.Coded {
        public var id: Double?
        public var name: String?
        public var superCategoryId: Double?

        public init(id: Double? = nil, name: String? = nil, superCategoryId: Double? = nil) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelUrlIntelligence: Hashable, Sendable, JSON.Coded {
        public var contentCategories: [Cloudflare.IntelUrlIntelligenceCategoryWithSource]
        public var fullUrl: String
        public var hostname: String
        public var riskType: [Cloudflare.IntelUrlIntelligenceCategoryWithSource]
        public var urlPath: String

        public init(
            contentCategories: [Cloudflare.IntelUrlIntelligenceCategoryWithSource],
            fullUrl: String,
            hostname: String,
            riskType: [Cloudflare.IntelUrlIntelligenceCategoryWithSource],
            urlPath: String
        ) {
            self.contentCategories = contentCategories
            self.fullUrl = fullUrl
            self.hostname = hostname
            self.riskType = riskType
            self.urlPath = urlPath
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorGroup: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var members: [Cloudflare.LoadBalancingMonitorGroupMember]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: String,
            members: [Cloudflare.LoadBalancingMonitorGroupMember],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.members = members
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMatch: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var topology: Cloudflare.LoadBalancingTopologyMatch?

        public init(default: Bool? = nil, topology: Cloudflare.LoadBalancingTopologyMatch? = nil) {
            self.`default` = `default`
            self.topology = topology
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformer: Hashable, Sendable, JSON.Coded {
        public var associatedJobs: [Cloudflare.LogpushTransformerJobRef]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dataset: String?
        public var description: String?
        public var id: Int64?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            associatedJobs: [Cloudflare.LogpushTransformerJobRef]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataset: String? = nil,
            description: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.associatedJobs = associatedJobs
            self.createdAt = createdAt
            self.dataset = dataset
            self.description = description
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexDatasetResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataset: String
        public var datasetId: String
        public var deletionProtection: Bool
        public var enabled: Bool
        public var objectId: String
        public var objectType: Cloudflare.LexDatasetResponse.ObjectType
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: [Cloudflare.LexLogField]
        public var filter: String?
        public var filterAttackTraffic: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataset: String,
            datasetId: String,
            deletionProtection: Bool,
            enabled: Bool,
            objectId: String,
            objectType: Cloudflare.LexDatasetResponse.ObjectType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fields: [Cloudflare.LexLogField],
            filter: String? = nil,
            filterAttackTraffic: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.dataset = dataset
            self.datasetId = datasetId
            self.deletionProtection = deletionProtection
            self.enabled = enabled
            self.objectId = objectId
            self.objectType = objectType
            self.updatedAt = updatedAt
            self.fields = fields
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
        }
    }
}

extension Cloudflare.LexDatasetResponse.ObjectType {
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

extension Cloudflare.LexDatasetResponse {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case zone
        case other(String)
    }
}

extension Cloudflare {
    public enum MagicApp: Hashable, Sendable, JSON.Coded {
        indirect case magicAccountApp(Cloudflare.MagicAccountApp)
        indirect case magicManagedApp(Cloudflare.MagicManagedApp)
        case other(JSON)
    }
}

extension Cloudflare.MagicApp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["account_app_id"]) { return .magicAccountApp(try Cloudflare.MagicAccountApp.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["managed_app_id"]) { return .magicManagedApp(try Cloudflare.MagicManagedApp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicAccountApp(let value): try Cloudflare.MagicAccountApp.coder.json(value)
                case .magicManagedApp(let value): try Cloudflare.MagicManagedApp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicBgpSettings: Hashable, Sendable, JSON.Coded {
        public var cloudflareAsn: UInt32
        public var redistribute: Cloudflare.MagicBgpRedistributeSources
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(cloudflareAsn: UInt32, redistribute: Cloudflare.MagicBgpRedistributeSources, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.cloudflareAsn = cloudflareAsn
            self.redistribute = redistribute
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteRamp: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: Cloudflare.MagicCf1SiteRamp.TypeValue
        public var description: String?
        public var gre: Cloudflare.MagicCf1SiteManagedRamp?
        public var greInterconnect: Cloudflare.MagicCf1SiteManagedRamp?
        public var ipsec: Cloudflare.MagicCf1SiteManagedRamp?
        public var mconn: Cloudflare.MagicCf1SiteManagedRamp?
        public var mplsInterconnect: Cloudflare.MagicCf1SiteManagedRamp?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: Cloudflare.MagicCf1SiteRamp.TypeValue,
            description: String? = nil,
            gre: Cloudflare.MagicCf1SiteManagedRamp? = nil,
            greInterconnect: Cloudflare.MagicCf1SiteManagedRamp? = nil,
            ipsec: Cloudflare.MagicCf1SiteManagedRamp? = nil,
            mconn: Cloudflare.MagicCf1SiteManagedRamp? = nil,
            mplsInterconnect: Cloudflare.MagicCf1SiteManagedRamp? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.type = type
            self.description = description
            self.gre = gre
            self.greInterconnect = greInterconnect
            self.ipsec = ipsec
            self.mconn = mconn
            self.mplsInterconnect = mplsInterconnect
        }
    }
}

extension Cloudflare.MagicCf1SiteRamp.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gre": .gre
            case "gre_interconnect": .greInterconnect
            case "mpls_interconnect": .mplsInterconnect
            case "mconn": .mconn
            case "ipsec": .ipsec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gre: "gre"
        case .greInterconnect: "gre_interconnect"
        case .mplsInterconnect: "mpls_interconnect"
        case .mconn: "mconn"
        case .ipsec: "ipsec"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicCf1SiteRamp {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gre
        case greInterconnect
        case mplsInterconnect
        case mconn
        case ipsec
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnConnectorInterruptsResult: Hashable, Sendable, JSON.Coded {
        public var submittedAt: String
        public var reboot: Cloudflare.Reboot?
        public var restart: Cloudflare.Reboot?
        public var shutdown: Cloudflare.Reboot?
        public var triggeredAt: String?

        public init(submittedAt: String, reboot: Cloudflare.Reboot? = nil, restart: Cloudflare.Reboot? = nil, shutdown: Cloudflare.Reboot? = nil, triggeredAt: String? = nil) {
            self.submittedAt = submittedAt
            self.reboot = reboot
            self.restart = restart
            self.shutdown = shutdown
            self.triggeredAt = triggeredAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerEventsListResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var items: [Cloudflare.MconnTelemetryEventMetadata]
        public var cursor: String?

        public init(count: Int64, items: [Cloudflare.MconnTelemetryEventMetadata], cursor: String? = nil) {
            self.count = count
            self.items = items
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryRecordedEvent: Hashable, Sendable, JSON.Coded {
        public var e: Cloudflare.MconnTelemetryEvent
        public var n: Double
        public var t: Double
        public var v: String?

        public init(e: Cloudflare.MconnTelemetryEvent, n: Double, t: Double, v: String? = nil) {
            self.e = e
            self.n = n
            self.t = t
            self.v = v
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerSnapshotsListResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var items: [Cloudflare.MconnTelemetrySnapshotMetadata]
        public var cursor: String?

        public init(count: Int64, items: [Cloudflare.MconnTelemetrySnapshotMetadata], cursor: String? = nil) {
            self.count = count
            self.items = items
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnector: Hashable, Sendable, JSON.Coded {
        public var activated: Bool
        public var id: String
        public var interruptWindowDaysOfWeek: [Cloudflare.MconnCustomerConnector.InterruptWindowDaysOfWeek]
        public var interruptWindowDurationHours: Double
        public var interruptWindowEmbargoDates: [String]
        public var interruptWindowHourOfDay: Double
        public var lastUpdated: String
        public var notes: String
        public var timezone: String
        public var device: Cloudflare.MconnCustomerDevice?
        public var lastHeartbeat: String?
        public var lastSeenVersion: String?
        public var licenseKey: String?

        public init(
            activated: Bool,
            id: String,
            interruptWindowDaysOfWeek: [Cloudflare.MconnCustomerConnector.InterruptWindowDaysOfWeek],
            interruptWindowDurationHours: Double,
            interruptWindowEmbargoDates: [String],
            interruptWindowHourOfDay: Double,
            lastUpdated: String,
            notes: String,
            timezone: String,
            device: Cloudflare.MconnCustomerDevice? = nil,
            lastHeartbeat: String? = nil,
            lastSeenVersion: String? = nil,
            licenseKey: String? = nil
        ) {
            self.activated = activated
            self.id = id
            self.interruptWindowDaysOfWeek = interruptWindowDaysOfWeek
            self.interruptWindowDurationHours = interruptWindowDurationHours
            self.interruptWindowEmbargoDates = interruptWindowEmbargoDates
            self.interruptWindowHourOfDay = interruptWindowHourOfDay
            self.lastUpdated = lastUpdated
            self.notes = notes
            self.timezone = timezone
            self.device = device
            self.lastHeartbeat = lastHeartbeat
            self.lastSeenVersion = lastSeenVersion
            self.licenseKey = licenseKey
        }
    }
}

extension Cloudflare.MconnCustomerConnector.InterruptWindowDaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sunday": .sunday
            case "Monday": .monday
            case "Tuesday": .tuesday
            case "Wednesday": .wednesday
            case "Thursday": .thursday
            case "Friday": .friday
            case "Saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "Sunday"
        case .monday: "Monday"
        case .tuesday: "Tuesday"
        case .wednesday: "Wednesday"
        case .thursday: "Thursday"
        case .friday: "Friday"
        case .saturday: "Saturday"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MconnCustomerConnector {
    public enum InterruptWindowDaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}
