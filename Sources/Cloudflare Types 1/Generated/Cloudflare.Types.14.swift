public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Architectures: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prevalence: String?

        public init(name: String, prevalence: String? = nil) {
            self.name = name
            self.prevalence = prevalence
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2ConsumedRecord: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes
        public var timestampMs: Int64
        public var headers: [String: String]?

        public init(content: IETF.RFC.`4648`.Base64.Bytes, timestampMs: Int64, headers: [String: String]? = nil) {
            self.content = content
            self.timestampMs = timestampMs
            self.headers = headers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCa2: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var id: String?
        public var publicKey: String?

        public init(aud: String? = nil, id: String? = nil, publicKey: String? = nil) {
            self.aud = aud
            self.id = id
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCertificates3: Hashable, Sendable, JSON.Coded {
        public var associatedHostnames: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fingerprint: String?
        public var id: String?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            associatedHostnames: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fingerprint: String? = nil,
            id: String? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.associatedHostnames = associatedHostnames
            self.createdAt = createdAt
            self.expiresOn = expiresOn
            self.fingerprint = fingerprint
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessServiceTokens2: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReporter: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReporter: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.leakReportUrl = leakReportUrl
            self.leakReportedAt = leakReportedAt
            self.leakReporter = leakReporter
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldTrafficStats: Hashable, Sendable, JSON.Coded {
        public var trafficStats: Cloudflare.ApiShieldTrafficStats.TrafficStats?

        public init(trafficStats: Cloudflare.ApiShieldTrafficStats.TrafficStats? = nil) {
            self.trafficStats = trafficStats
        }
    }
}

extension Cloudflare.ApiShieldTrafficStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficStats: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var periodSeconds: Int64
        public var requests: Double

        public init(lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, periodSeconds: Int64, requests: Double) {
            self.lastUpdated = lastUpdated
            self.periodSeconds = periodSeconds
            self.requests = requests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArgoConfigResultObject: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public var id: String
        public var value: Cloudflare.ArgoConfigResultObject.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, id: String, value: Cloudflare.ArgoConfigResultObject.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ArgoConfigResultObject.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ArgoConfigResultObject {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionBatchItemResult: Hashable, Sendable, JSON.Coded {
        @Named("origin-ip")
        public var originIp: String
        public var error: String?
        public var region: String?
        public var vendor: String?

        public init(originIp: String, error: String? = nil, region: String? = nil, vendor: String? = nil) {
            self.originIp = originIp
            self.error = error
            self.region = region
            self.vendor = vendor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsSupportedCloudRegion: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var upperTierColos: [String]

        public init(name: String, upperTierColos: [String]) {
            self.name = name
            self.upperTierColos = upperTierColos
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionEntry: Hashable, Sendable, JSON.Coded {
        @Named("origin-ip")
        public var originIp: String
        public var region: String
        public var vendor: Cloudflare.CacheSettingsOriginCloudRegionEntry.Vendor
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(originIp: String, region: String, vendor: Cloudflare.CacheSettingsOriginCloudRegionEntry.Vendor, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.originIp = originIp
            self.region = region
            self.vendor = vendor
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionEntry.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionEntry {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionV2BatchItemResult: Hashable, Sendable, JSON.Coded {
        public var originIp: String
        public var error: String?
        public var region: String?
        public var vendor: String?

        public init(originIp: String, error: String? = nil, region: String? = nil, vendor: String? = nil) {
            self.originIp = originIp
            self.error = error
            self.region = region
            self.vendor = vendor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityConnection: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var host: String
        public var id: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var urlContainsCdnCgiPath: Bool
        public var domainReportedMalicious: Bool?
        public var firstPageUrl: String?
        public var maliciousDomainCategories: [String]?
        public var maliciousUrlCategories: [String]?
        public var pageUrls: [String]?
        public var urlReportedMalicious: Bool?

        public init(
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            host: String,
            id: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            urlContainsCdnCgiPath: Bool,
            domainReportedMalicious: Bool? = nil,
            firstPageUrl: String? = nil,
            maliciousDomainCategories: [String]? = nil,
            maliciousUrlCategories: [String]? = nil,
            pageUrls: [String]? = nil,
            urlReportedMalicious: Bool? = nil
        ) {
            self.addedAt = addedAt
            self.firstSeenAt = firstSeenAt
            self.host = host
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.url = url
            self.urlContainsCdnCgiPath = urlContainsCdnCgiPath
            self.domainReportedMalicious = domainReportedMalicious
            self.firstPageUrl = firstPageUrl
            self.maliciousDomainCategories = maliciousDomainCategories
            self.maliciousUrlCategories = maliciousUrlCategories
            self.pageUrls = pageUrls
            self.urlReportedMalicious = urlReportedMalicious
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityCookie: Hashable, Sendable, JSON.Coded {
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var host: String
        public var id: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: Cloudflare.ClientSideSecurityCookie.TypeValue
        public var domainAttribute: String?
        public var expiresAttribute: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var httpOnlyAttribute: Bool?
        public var maxAgeAttribute: Int64?
        public var pageUrls: [String]?
        public var pathAttribute: String?
        public var sameSiteAttribute: Cloudflare.ClientSideSecurityCookie.SameSiteAttribute?
        public var secureAttribute: Bool?

        public init(
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            host: String,
            id: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: Cloudflare.ClientSideSecurityCookie.TypeValue,
            domainAttribute: String? = nil,
            expiresAttribute: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            httpOnlyAttribute: Bool? = nil,
            maxAgeAttribute: Int64? = nil,
            pageUrls: [String]? = nil,
            pathAttribute: String? = nil,
            sameSiteAttribute: Cloudflare.ClientSideSecurityCookie.SameSiteAttribute? = nil,
            secureAttribute: Bool? = nil
        ) {
            self.firstSeenAt = firstSeenAt
            self.host = host
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.name = name
            self.type = type
            self.domainAttribute = domainAttribute
            self.expiresAttribute = expiresAttribute
            self.httpOnlyAttribute = httpOnlyAttribute
            self.maxAgeAttribute = maxAgeAttribute
            self.pageUrls = pageUrls
            self.pathAttribute = pathAttribute
            self.sameSiteAttribute = sameSiteAttribute
            self.secureAttribute = secureAttribute
        }
    }
}

extension Cloudflare.ClientSideSecurityCookie.SameSiteAttribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lax": .lax
            case "strict": .strict
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lax: "lax"
        case .strict: "strict"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ClientSideSecurityCookie.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_party": .firstParty
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstParty: "first_party"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ClientSideSecurityCookie {
    public enum SameSiteAttribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lax
        case strict
        case none
        case other(String)
    }
}

extension Cloudflare.ClientSideSecurityCookie {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstParty
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityPolicyWithId: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ClientSideSecurityPolicyWithId.Action
        public var description: String
        public var enabled: Bool
        public var expression: String
        public var value: String
        public var id: String

        public init(action: Cloudflare.ClientSideSecurityPolicyWithId.Action, description: String, enabled: Bool, expression: String, value: String, id: String) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.value = value
            self.id = id
        }
    }
}

extension Cloudflare.ClientSideSecurityPolicyWithId.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "log": .log
            case "add_reporting_directives": .addReportingDirectives
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .log: "log"
        case .addReportingDirectives: "add_reporting_directives"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ClientSideSecurityPolicyWithId {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case log
        case addReportingDirectives
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityScript: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var host: String
        public var id: String
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var urlContainsCdnCgiPath: Bool
        public var cryptominingScore: Int64?
        public var dataflowScore: Int64?
        public var domainReportedMalicious: Bool?
        public var fetchedAt: String?
        public var firstPageUrl: String?
        public var hash: String?
        public var jsIntegrityScore: Int64?
        public var magecartScore: Int64?
        public var maliciousDomainCategories: [String]?
        public var maliciousUrlCategories: [String]?
        public var malwareScore: Int64?
        public var obfuscationScore: Int64?
        public var pageUrls: [String]?
        public var urlReportedMalicious: Bool?

        public init(
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            host: String,
            id: String,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            urlContainsCdnCgiPath: Bool,
            cryptominingScore: Int64? = nil,
            dataflowScore: Int64? = nil,
            domainReportedMalicious: Bool? = nil,
            fetchedAt: String? = nil,
            firstPageUrl: String? = nil,
            hash: String? = nil,
            jsIntegrityScore: Int64? = nil,
            magecartScore: Int64? = nil,
            maliciousDomainCategories: [String]? = nil,
            maliciousUrlCategories: [String]? = nil,
            malwareScore: Int64? = nil,
            obfuscationScore: Int64? = nil,
            pageUrls: [String]? = nil,
            urlReportedMalicious: Bool? = nil
        ) {
            self.addedAt = addedAt
            self.firstSeenAt = firstSeenAt
            self.host = host
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.url = url
            self.urlContainsCdnCgiPath = urlContainsCdnCgiPath
            self.cryptominingScore = cryptominingScore
            self.dataflowScore = dataflowScore
            self.domainReportedMalicious = domainReportedMalicious
            self.fetchedAt = fetchedAt
            self.firstPageUrl = firstPageUrl
            self.hash = hash
            self.jsIntegrityScore = jsIntegrityScore
            self.magecartScore = magecartScore
            self.maliciousDomainCategories = maliciousDomainCategories
            self.maliciousUrlCategories = maliciousUrlCategories
            self.malwareScore = malwareScore
            self.obfuscationScore = obfuscationScore
            self.pageUrls = pageUrls
            self.urlReportedMalicious = urlReportedMalicious
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityVersion: Hashable, Sendable, JSON.Coded {
        public var cryptominingScore: Int64?
        public var dataflowScore: Int64?
        public var fetchedAt: String?
        public var hash: String?
        public var jsIntegrityScore: Int64?
        public var magecartScore: Int64?
        public var malwareScore: Int64?
        public var obfuscationScore: Int64?

        public init(
            cryptominingScore: Int64? = nil,
            dataflowScore: Int64? = nil,
            fetchedAt: String? = nil,
            hash: String? = nil,
            jsIntegrityScore: Int64? = nil,
            magecartScore: Int64? = nil,
            malwareScore: Int64? = nil,
            obfuscationScore: Int64? = nil
        ) {
            self.cryptominingScore = cryptominingScore
            self.dataflowScore = dataflowScore
            self.fetchedAt = fetchedAt
            self.hash = hash
            self.jsIntegrityScore = jsIntegrityScore
            self.magecartScore = magecartScore
            self.malwareScore = malwareScore
            self.obfuscationScore = obfuscationScore
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSessionIdentifierNamedField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.ApiShieldSessionIdentifierNamedField.TypeValue

        public init(name: String, type: Cloudflare.ApiShieldSessionIdentifierNamedField.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.ApiShieldSessionIdentifierNamedField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldSessionIdentifierNamedField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheAutoOriginTlsKexResult: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(enabled: Bool, id: String, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.enabled = enabled
            self.id = id
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginH2MaxStreams: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.CacheSettingsOriginH2MaxStreams.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Int64?

        public init(modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Int64? = nil) {
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .originH2MaxStreams
        }

        private init(id: Cloudflare.CacheSettingsOriginH2MaxStreams.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?, value: Int64?) {
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.CacheSettingsOriginH2MaxStreams.Id {
    public var description: String { rawValue }
}

extension Cloudflare.CacheSettingsOriginH2MaxStreams {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originH2MaxStreams = "origin_h2_max_streams"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheResult: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var value: Cloudflare.CacheResult.Value
        public var nextScheduledScan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            editable: Bool,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            value: Cloudflare.CacheResult.Value,
            nextScheduledScan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
            self.nextScheduledScan = nextScheduledScan
        }
    }
}

extension Cloudflare.CacheResult.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheResult {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        @Named("actionType")
        public var actionType: String
        @Named("blockingTriggers")
        public var blockingTriggers: [String]
        public var data: JSON
        @Named("firingTriggers")
        public var firingTriggers: [String]

        public init(actionType: String, blockingTriggers: [String], data: JSON, firingTriggers: [String]) {
            self.actionType = actionType
            self.blockingTriggers = blockingTriggers
            self.data = data
            self.firingTriggers = firingTriggers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheReserve: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var value: Cloudflare.CacheReserve.Value?

        public init(editable: Bool? = nil, id: String? = nil, value: Cloudflare.CacheReserve.Value? = nil) {
            self.editable = editable
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.CacheReserve.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheReserve {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyRSA: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: Cloudflare.ApiShieldCredentialsJWTKeyRSA.Alg
        public var e: String
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyRSA.Kty
        public var n: String

        public init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyRSA.Alg, e: String, n: String) {
            self.kid = kid
            self.alg = alg
            self.e = e
            self.n = n
            self.kty = .rsa
        }

        private init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyRSA.Alg, e: String, kty: Cloudflare.ApiShieldCredentialsJWTKeyRSA.Kty, n: String) {
            self.kid = kid
            self.alg = alg
            self.e = e
            self.kty = kty
            self.n = n
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyRSA.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyRSA.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyRSA {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case rs512
        case ps256
        case ps384
        case ps512
        case other(String)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyRSA {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsa = "RSA"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyECES256: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Kty
        public var x: String
        public var y: String
        public let alg: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Alg
        public let crv: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Crv

        public init(kid: String, x: String, y: String) {
            self.kid = kid
            self.x = x
            self.y = y
            self.kty = .ec
            self.alg = .es256
            self.crv = .p256
        }

        private init(
            kid: String,
            kty: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Kty,
            x: String,
            y: String,
            alg: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Alg,
            crv: Cloudflare.ApiShieldCredentialsJWTKeyECES256.Crv
        ) {
            self.kid = kid
            self.kty = kty
            self.x = x
            self.y = y
            self.alg = alg
            self.crv = crv
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256.Alg {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256.Crv {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256 {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ec = "EC"
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256 {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case es256 = "ES256"
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES256 {
    public enum Crv: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case p256 = "P-256"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyECES384: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Kty
        public var x: String
        public var y: String
        public let alg: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Alg
        public let crv: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Crv

        public init(kid: String, x: String, y: String) {
            self.kid = kid
            self.x = x
            self.y = y
            self.kty = .ec
            self.alg = .es384
            self.crv = .p384
        }

        private init(
            kid: String,
            kty: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Kty,
            x: String,
            y: String,
            alg: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Alg,
            crv: Cloudflare.ApiShieldCredentialsJWTKeyECES384.Crv
        ) {
            self.kid = kid
            self.kty = kty
            self.x = x
            self.y = y
            self.alg = alg
            self.crv = crv
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384.Alg {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384.Crv {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384 {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ec = "EC"
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384 {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case es384 = "ES384"
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyECES384 {
    public enum Crv: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case p384 = "P-384"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyOctRequest: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Alg
        public var k: String
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Kty

        public init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Alg, k: String) {
            self.kid = kid
            self.alg = alg
            self.k = k
            self.kty = .oct
        }

        private init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Alg, k: String, kty: Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Kty) {
            self.kid = kid
            self.alg = alg
            self.k = k
            self.kty = kty
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctRequest.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctRequest {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case other(String)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctRequest {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oct
    }
}
