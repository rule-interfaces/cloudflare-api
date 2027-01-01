public import Cloudflare_Namespace
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsTransformResponseHTMLRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsTransformResponseHTMLRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsTransformResponseHTMLRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsTransformResponseHTMLRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
        public var linkMaze: JSON

        public init(linkMaze: JSON) {
            self.linkMaze = linkMaze
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKey: Hashable, Sendable, JSON.Coded {
        public var cookie: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyCookie?
        public var header: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyHeader?
        public var host: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyHost?
        public var queryString: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString?
        public var user: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyUser?

        public init(
            cookie: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyCookie? = nil,
            header: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyHeader? = nil,
            host: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyHost? = nil,
            queryString: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString? = nil,
            user: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyUser? = nil
        ) {
            self.cookie = cookie
            self.header = header
            self.host = host
            self.queryString = queryString
            self.user = user
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumSite: Hashable, Sendable, JSON.Coded {
        public var autoInstall: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rules: [Cloudflare.RumRule]?
        public var ruleset: Cloudflare.RumRuleset?
        public var siteTag: String?
        public var siteToken: String?
        public var snippet: String?

        public init(
            autoInstall: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rules: [Cloudflare.RumRule]? = nil,
            ruleset: Cloudflare.RumRuleset? = nil,
            siteTag: String? = nil,
            siteToken: String? = nil,
            snippet: String? = nil
        ) {
            self.autoInstall = autoInstall
            self.created = created
            self.rules = rules
            self.ruleset = ruleset
            self.siteTag = siteTag
            self.siteToken = siteToken
            self.snippet = snippet
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsStoreSecretsUsageObject: Hashable, Sendable, JSON.Coded {
        public var secrets: Cloudflare.SecretsStoreUsageQuotaObject

        public init(secrets: Cloudflare.SecretsStoreUsageQuotaObject) {
            self.secrets = secrets
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareRecipientObject: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var associationStatus: Cloudflare.ResourceSharingShareRecipientObject.AssociationStatus
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resources: [Cloudflare.ResourceSharingShareRecipientResourceObject]?

        public init(
            accountId: String,
            associationStatus: Cloudflare.ResourceSharingShareRecipientObject.AssociationStatus,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resources: [Cloudflare.ResourceSharingShareRecipientResourceObject]? = nil
        ) {
            self.accountId = accountId
            self.associationStatus = associationStatus
            self.created = created
            self.id = id
            self.modified = modified
            self.resources = resources
        }
    }
}

extension Cloudflare.ResourceSharingShareRecipientObject.AssociationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "associating": .associating
            case "associated": .associated
            case "disassociating": .disassociating
            case "disassociated": .disassociated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .associating: "associating"
        case .associated: "associated"
        case .disassociating: "disassociating"
        case .disassociated: "disassociated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingShareRecipientObject {
    public enum AssociationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case associating
        case associated
        case disassociating
        case disassociated
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareObject: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var accountName: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var organizationId: String
        public var status: Cloudflare.ResourceSharingShareObject.Status
        public var targetType: Cloudflare.ResourceSharingShareObject.TargetType
        public var associatedRecipientCount: Int64?
        public var associatingRecipientCount: Int64?
        public var disassociatedRecipientCount: Int64?
        public var disassociatingRecipientCount: Int64?
        public var kind: Cloudflare.ResourceSharingShareObject.Kind?
        public var resources: [Cloudflare.ResourceSharingShareResourceObject]?
        public var tags: [String: String]?

        public init(
            accountId: String,
            accountName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            organizationId: String,
            status: Cloudflare.ResourceSharingShareObject.Status,
            targetType: Cloudflare.ResourceSharingShareObject.TargetType,
            associatedRecipientCount: Int64? = nil,
            associatingRecipientCount: Int64? = nil,
            disassociatedRecipientCount: Int64? = nil,
            disassociatingRecipientCount: Int64? = nil,
            kind: Cloudflare.ResourceSharingShareObject.Kind? = nil,
            resources: [Cloudflare.ResourceSharingShareResourceObject]? = nil,
            tags: [String: String]? = nil
        ) {
            self.accountId = accountId
            self.accountName = accountName
            self.created = created
            self.id = id
            self.modified = modified
            self.name = name
            self.organizationId = organizationId
            self.status = status
            self.targetType = targetType
            self.associatedRecipientCount = associatedRecipientCount
            self.associatingRecipientCount = associatingRecipientCount
            self.disassociatedRecipientCount = disassociatedRecipientCount
            self.disassociatingRecipientCount = disassociatingRecipientCount
            self.kind = kind
            self.resources = resources
            self.tags = tags
        }
    }
}

extension Cloudflare.ResourceSharingShareObject.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sent": .sent
            case "received": .received
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sent: "sent"
        case .received: "received"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingShareObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleting": .deleting
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleting: "deleting"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingShareObject.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingShareObject {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sent
        case received
        case other(String)
    }
}

extension Cloudflare.ResourceSharingShareObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleting
        case deleted
        case other(String)
    }
}

extension Cloudflare.ResourceSharingShareObject {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case organization
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperS3SourceSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: Cloudflare.R2SlurperS3LikeCredsSchema
        public let vendor: Cloudflare.R2SlurperS3SourceSchema.Vendor
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?
        public var region: String?

        public init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            keys: [String]? = nil,
            pathPrefix: String? = nil,
            region: String? = nil
        ) {
            self.bucket = bucket
            self.secret = secret
            self.endpoint = endpoint
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.region = region
            self.vendor = .s3
        }

        private init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            vendor: Cloudflare.R2SlurperS3SourceSchema.Vendor,
            endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            keys: [String]?,
            pathPrefix: String?,
            region: String?
        ) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.endpoint = endpoint
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.region = region
        }
    }
}

extension Cloudflare.R2SlurperS3SourceSchema.Vendor {
    public var description: String { rawValue }
}

extension Cloudflare.R2SlurperS3SourceSchema {
    public enum Vendor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperGCSSourceSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: Cloudflare.R2SlurperGCSLikeCredsSchema
        public let vendor: Cloudflare.R2SlurperGCSSourceSchema.Vendor
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?

        public init(bucket: String, secret: Cloudflare.R2SlurperGCSLikeCredsSchema, keys: [String]? = nil, pathPrefix: String? = nil) {
            self.bucket = bucket
            self.secret = secret
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.vendor = .gcs
        }

        private init(bucket: String, secret: Cloudflare.R2SlurperGCSLikeCredsSchema, vendor: Cloudflare.R2SlurperGCSSourceSchema.Vendor, keys: [String]?, pathPrefix: String?) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.keys = keys
            self.pathPrefix = pathPrefix
        }
    }
}

extension Cloudflare.R2SlurperGCSSourceSchema.Vendor {
    public var description: String { rawValue }
}

extension Cloudflare.R2SlurperGCSSourceSchema {
    public enum Vendor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcs
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperR2SourceSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: Cloudflare.R2SlurperS3LikeCredsSchema
        public let vendor: Cloudflare.R2SlurperR2SourceSchema.Vendor
        public var jurisdiction: Cloudflare.R2SlurperR2SourceSchema.Jurisdiction?
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?

        public init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            jurisdiction: Cloudflare.R2SlurperR2SourceSchema.Jurisdiction? = nil,
            keys: [String]? = nil,
            pathPrefix: String? = nil
        ) {
            self.bucket = bucket
            self.secret = secret
            self.jurisdiction = jurisdiction
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.vendor = .r2
        }

        private init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            vendor: Cloudflare.R2SlurperR2SourceSchema.Vendor,
            jurisdiction: Cloudflare.R2SlurperR2SourceSchema.Jurisdiction?,
            keys: [String]?,
            pathPrefix: String?
        ) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.jurisdiction = jurisdiction
            self.keys = keys
            self.pathPrefix = pathPrefix
        }
    }
}

extension Cloudflare.R2SlurperR2SourceSchema.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperR2SourceSchema.Vendor {
    public var description: String { rawValue }
}

extension Cloudflare.R2SlurperR2SourceSchema {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension Cloudflare.R2SlurperR2SourceSchema {
    public enum Vendor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringHighDlpBehavior: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.RiskScoringDlpBehaviorConfig
        public var description: String
        public var enabled: Bool
        public var name: String
        public var points: Int64
        public var riskLevel: Cloudflare.RiskScoringHighDlpBehavior.RiskLevel

        public init(config: Cloudflare.RiskScoringDlpBehaviorConfig, description: String, enabled: Bool, name: String, points: Int64, riskLevel: Cloudflare.RiskScoringHighDlpBehavior.RiskLevel) {
            self.config = config
            self.description = description
            self.enabled = enabled
            self.name = name
            self.points = points
            self.riskLevel = riskLevel
        }
    }
}

extension Cloudflare.RiskScoringHighDlpBehavior.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringHighDlpBehavior {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringBehaviors: Hashable, Sendable, JSON.Coded {
        public var behaviors: [String: Cloudflare.RiskScoringBehavior]

        public init(behaviors: [String: Cloudflare.RiskScoringBehavior]) {
            self.behaviors = behaviors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskSummary: Hashable, Sendable, JSON.Coded {
        public var users: [Cloudflare.RiskScoringUserRiskInfo]

        public init(users: [Cloudflare.RiskScoringUserRiskInfo]) {
            self.users = users
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEvents: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var events: [Cloudflare.RiskScoringRiskEvent]
        public var name: String
        public var lastResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var riskLevel: Cloudflare.RiskScoringRiskEvents.RiskLevel?

        public init(
            email: String,
            events: [Cloudflare.RiskScoringRiskEvent],
            name: String,
            lastResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            riskLevel: Cloudflare.RiskScoringRiskEvents.RiskLevel? = nil
        ) {
            self.email = email
            self.events = events
            self.name = name
            self.lastResetTime = lastResetTime
            self.riskLevel = riskLevel
        }
    }
}

extension Cloudflare.RiskScoringRiskEvents.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringRiskEvents {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OrganizationsTenantUnit: Hashable, Sendable, JSON.Coded {
        public var unitMetadata: JSON
        public var unitName: String
        public var unitStatus: String
        public var unitTag: String
        public var unitMemberships: [Cloudflare.OrganizationsTenantUnitMembership]?

        public init(unitMetadata: JSON, unitName: String, unitStatus: String, unitTag: String, unitMemberships: [Cloudflare.OrganizationsTenantUnitMembership]? = nil) {
            self.unitMetadata = unitMetadata
            self.unitName = unitName
            self.unitStatus = unitStatus
            self.unitTag = unitTag
            self.unitMemberships = unitMemberships
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesClientCertificate: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificateAuthority4?
        public var commonName: String?
        public var country: String?
        public var csr: String?
        public var expiresOn: String?
        public var fingerprintSha256: String?
        public var id: String?
        public var issuedOn: String?
        public var location: String?
        public var organization: String?
        public var organizationalUnit: String?
        public var serialNumber: String?
        public var signature: String?
        public var ski: String?
        public var state: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesClientCertificate.Status?
        public var validityDays: Int64?

        public init(
            certificate: String? = nil,
            certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificateAuthority4? = nil,
            commonName: String? = nil,
            country: String? = nil,
            csr: String? = nil,
            expiresOn: String? = nil,
            fingerprintSha256: String? = nil,
            id: String? = nil,
            issuedOn: String? = nil,
            location: String? = nil,
            organization: String? = nil,
            organizationalUnit: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            ski: String? = nil,
            state: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesClientCertificate.Status? = nil,
            validityDays: Int64? = nil
        ) {
            self.certificate = certificate
            self.certificateAuthority = certificateAuthority
            self.commonName = commonName
            self.country = country
            self.csr = csr
            self.expiresOn = expiresOn
            self.fingerprintSha256 = fingerprintSha256
            self.id = id
            self.issuedOn = issuedOn
            self.location = location
            self.organization = organization
            self.organizationalUnit = organizationalUnit
            self.serialNumber = serialNumber
            self.signature = signature
            self.ski = ski
            self.state = state
            self.status = status
            self.validityDays = validityDays
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending_reactivation": .pendingReactivation
            case "pending_revocation": .pendingRevocation
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pendingReactivation: "pending_reactivation"
        case .pendingRevocation: "pending_revocation"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesClientCertificate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pendingReactivation
        case pendingRevocation
        case revoked
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomHostname: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var id: String
        public var ssl: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customMetadata: [String: String]?
        public var customOriginServer: String?
        public var customOriginSni: String?
        public var ownershipVerification: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.OwnershipVerification?
        public var ownershipVerificationHttp: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.OwnershipVerificationHttp?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Status?
        public var verificationErrors: [String]?

        public init(
            hostname: String,
            id: String,
            ssl: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customMetadata: [String: String]? = nil,
            customOriginServer: String? = nil,
            customOriginSni: String? = nil,
            ownershipVerification: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.OwnershipVerification? = nil,
            ownershipVerificationHttp: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.OwnershipVerificationHttp? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Status? = nil,
            verificationErrors: [String]? = nil
        ) {
            self.hostname = hostname
            self.id = id
            self.ssl = ssl
            self.createdAt = createdAt
            self.customMetadata = customMetadata
            self.customOriginServer = customOriginServer
            self.customOriginSni = customOriginSni
            self.ownershipVerification = ownershipVerification
            self.ownershipVerificationHttp = ownershipVerificationHttp
            self.status = status
            self.verificationErrors = verificationErrors
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.BundleMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ubiquitous": .ubiquitous
            case "optimal": .optimal
            case "force": .force
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ubiquitous: "ubiquitous"
        case .optimal: "optimal"
        case .force: "force"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digicert": .digicert
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digicert: "digicert"
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_validation": .pendingValidation
            case "deleted": .deleted
            case "pending_issuance": .pendingIssuance
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "pending_expiration": .pendingExpiration
            case "expired": .expired
            case "active": .active
            case "initializing_timed_out": .initializingTimedOut
            case "validation_timed_out": .validationTimedOut
            case "issuance_timed_out": .issuanceTimedOut
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            case "pending_cleanup": .pendingCleanup
            case "staging_deployment": .stagingDeployment
            case "staging_active": .stagingActive
            case "deactivating": .deactivating
            case "inactive": .inactive
            case "backup_issued": .backupIssued
            case "holding_deployment": .holdingDeployment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingValidation: "pending_validation"
        case .deleted: "deleted"
        case .pendingIssuance: "pending_issuance"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .pendingExpiration: "pending_expiration"
        case .expired: "expired"
        case .active: "active"
        case .initializingTimedOut: "initializing_timed_out"
        case .validationTimedOut: "validation_timed_out"
        case .issuanceTimedOut: "issuance_timed_out"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .pendingCleanup: "pending_cleanup"
        case .stagingDeployment: "staging_deployment"
        case .stagingActive: "staging_active"
        case .deactivating: "deactivating"
        case .inactive: "inactive"
        case .backupIssued: "backup_issued"
        case .holdingDeployment: "holding_deployment"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digicert
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case txt
        case email
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingValidation
        case deleted
        case pendingIssuance
        case pendingDeployment
        case pendingDeletion
        case pendingExpiration
        case expired
        case active
        case initializingTimedOut
        case validationTimedOut
        case issuanceTimedOut
        case deploymentTimedOut
        case deletionTimedOut
        case pendingCleanup
        case stagingDeployment
        case stagingActive
        case deactivating
        case inactive
        case backupIssued
        case holdingDeployment
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "active_redeploying": .activeRedeploying
            case "moved": .moved
            case "pending_deletion": .pendingDeletion
            case "deleted": .deleted
            case "pending_blocked": .pendingBlocked
            case "pending_migration": .pendingMigration
            case "pending_provisioned": .pendingProvisioned
            case "test_pending": .testPending
            case "test_active": .testActive
            case "test_active_apex": .testActiveApex
            case "test_blocked": .testBlocked
            case "test_failed": .testFailed
            case "provisioned": .provisioned
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .activeRedeploying: "active_redeploying"
        case .moved: "moved"
        case .pendingDeletion: "pending_deletion"
        case .deleted: "deleted"
        case .pendingBlocked: "pending_blocked"
        case .pendingMigration: "pending_migration"
        case .pendingProvisioned: "pending_provisioned"
        case .testPending: "test_pending"
        case .testActive: "test_active"
        case .testActiveApex: "test_active_apex"
        case .testBlocked: "test_blocked"
        case .testFailed: "test_failed"
        case .provisioned: "provisioned"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssl: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.BundleMethod?
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.CertificateAuthority?
        public var customCsrId: String?
        public var dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hosts: [String]?
        public var id: String?
        public var issuer: String?
        public var method: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Method?
        public var serialNumber: String?
        public var settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Status?
        public var type: String?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validationErrors: [Cloudflare.ValidationErrors]?
        public var validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var wildcard: Bool?

        public init(
            bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.BundleMethod? = nil,
            certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.CertificateAuthority? = nil,
            customCsrId: String? = nil,
            dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hosts: [String]? = nil,
            id: String? = nil,
            issuer: String? = nil,
            method: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Method? = nil,
            serialNumber: String? = nil,
            settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomHostname.Ssl.Status? = nil,
            type: String? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validationErrors: [Cloudflare.ValidationErrors]? = nil,
            validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            wildcard: Bool? = nil
        ) {
            self.bundleMethod = bundleMethod
            self.certificateAuthority = certificateAuthority
            self.customCsrId = customCsrId
            self.dcvDelegationRecords = dcvDelegationRecords
            self.expiresOn = expiresOn
            self.hosts = hosts
            self.id = id
            self.issuer = issuer
            self.method = method
            self.serialNumber = serialNumber
            self.settings = settings
            self.signature = signature
            self.status = status
            self.type = type
            self.uploadedOn = uploadedOn
            self.validationErrors = validationErrors
            self.validationRecords = validationRecords
            self.wildcard = wildcard
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var value: String?

        public init(name: String? = nil, type: String? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerificationHttp: Hashable, Sendable, JSON.Coded {
        public var httpBody: String?
        public var httpUrl: String?

        public init(httpBody: String? = nil, httpUrl: String? = nil) {
            self.httpBody = httpBody
            self.httpUrl = httpUrl
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostname {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case activeRedeploying
        case moved
        case pendingDeletion
        case deleted
        case pendingBlocked
        case pendingMigration
        case pendingProvisioned
        case testPending
        case testActive
        case testActiveApex
        case testBlocked
        case testFailed
        case provisioned
        case blocked
        case other(String)
    }
}
