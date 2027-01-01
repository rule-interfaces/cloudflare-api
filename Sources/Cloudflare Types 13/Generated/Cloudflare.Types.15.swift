public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicLan: Hashable, Sendable, JSON.Coded {
        public var bondId: Int64?
        public var haLink: Bool?
        public var id: String?
        public var isBreakout: Bool?
        public var isPrioritized: Bool?
        public var name: String?
        public var nat: Cloudflare.MagicNat?
        public var physport: Int64?
        public var remoteSubnets: [Cloudflare.MagicRemoteSubnet]?
        public var routedSubnets: [Cloudflare.MagicRoutedSubnet]?
        public var siteId: String?
        public var staticAddressing: Cloudflare.MagicLanStaticAddressing?
        public var vlanTag: Int64?

        public init(
            bondId: Int64? = nil,
            haLink: Bool? = nil,
            id: String? = nil,
            isBreakout: Bool? = nil,
            isPrioritized: Bool? = nil,
            name: String? = nil,
            nat: Cloudflare.MagicNat? = nil,
            physport: Int64? = nil,
            remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
            routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
            siteId: String? = nil,
            staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
            vlanTag: Int64? = nil
        ) {
            self.bondId = bondId
            self.haLink = haLink
            self.id = id
            self.isBreakout = isBreakout
            self.isPrioritized = isPrioritized
            self.name = name
            self.nat = nat
            self.physport = physport
            self.remoteSubnets = remoteSubnets
            self.routedSubnets = routedSubnets
            self.siteId = siteId
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneApplicationDetail: Hashable, Sendable, JSON.Coded {
        public var authMethods: [Cloudflare.OneAuthMethod]
        public var category: String
        public var description: String
        public var displayName: String
        public var dlpEnabled: Bool
        public var id: Cloudflare.OneApplicationDetail.Id
        public var useCases: [Cloudflare.OneUseCaseDetail]
        public var instructions: String?
        public var logo: String?

        public init(
            authMethods: [Cloudflare.OneAuthMethod],
            category: String,
            description: String,
            displayName: String,
            dlpEnabled: Bool,
            id: Cloudflare.OneApplicationDetail.Id,
            useCases: [Cloudflare.OneUseCaseDetail],
            instructions: String? = nil,
            logo: String? = nil
        ) {
            self.authMethods = authMethods
            self.category = category
            self.description = description
            self.displayName = displayName
            self.dlpEnabled = dlpEnabled
            self.id = id
            self.useCases = useCases
            self.instructions = instructions
            self.logo = logo
        }
    }
}

extension Cloudflare.OneApplicationDetail.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC": .anthropic
            case "AWS": .aws
            case "BITBUCKET": .bitbucket
            case "BOX": .box
            case "CONFLUENCE": .confluence
            case "DROPBOX": .dropbox
            case "GITHUB": .github
            case "GOOGLE_CLOUD_PLATFORM": .googleCloudPlatform
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "JIRA": .jira
            case "MICROSOFT_INTERNAL": .microsoftInternal
            case "OPENAI": .openai
            case "SALESFORCE": .salesforce
            case "SERVICENOW": .servicenow
            case "SLACK": .slack
            case "ZOOM": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "ANTHROPIC"
        case .aws: "AWS"
        case .bitbucket: "BITBUCKET"
        case .box: "BOX"
        case .confluence: "CONFLUENCE"
        case .dropbox: "DROPBOX"
        case .github: "GITHUB"
        case .googleCloudPlatform: "GOOGLE_CLOUD_PLATFORM"
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .jira: "JIRA"
        case .microsoftInternal: "MICROSOFT_INTERNAL"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OneApplicationDetail {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case aws
        case bitbucket
        case box
        case confluence
        case dropbox
        case github
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoftInternal
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthAppUser: Hashable, Sendable, JSON.Coded {
        public var consentType: String
        public var grants: [Cloudflare.OneOAuthUserGrant]
        public var user: Cloudflare.OneOAuthUser
        public var grantedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var useCount: Int64?

        public init(
            consentType: String,
            grants: [Cloudflare.OneOAuthUserGrant],
            user: Cloudflare.OneOAuthUser,
            grantedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            useCount: Int64? = nil
        ) {
            self.consentType = consentType
            self.grants = grants
            self.user = user
            self.grantedAt = grantedAt
            self.lastUsedAt = lastUsedAt
            self.useCount = useCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneIntegrationV2ListItem: Hashable, Sendable, JSON.Coded {
        public var application: [String: String?]
        public var canRemediate: Bool
        public var config: Cloudflare.OneIntegrationConfig
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isPaused: Bool
        public var name: String
        public var status: String
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var useCases: [String]
        public var authMethod: Cloudflare.OneIntegrationV2ListItem.AuthMethod?

        public init(
            application: [String: String?],
            canRemediate: Bool,
            config: Cloudflare.OneIntegrationConfig,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isPaused: Bool,
            name: String,
            status: String,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            useCases: [String],
            authMethod: Cloudflare.OneIntegrationV2ListItem.AuthMethod? = nil
        ) {
            self.application = application
            self.canRemediate = canRemediate
            self.config = config
            self.created = created
            self.id = id
            self.isPaused = isPaused
            self.name = name
            self.status = status
            self.updated = updated
            self.useCases = useCases
            self.authMethod = authMethod
        }
    }
}

extension Cloudflare.OneIntegrationV2ListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthMethod: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String

        public init(displayName: String, id: String) {
            self.displayName = displayName
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneIntegrationV2Detail: Hashable, Sendable, JSON.Coded {
        public var application: [String: String?]
        public var canRemediate: Bool
        public var config: Cloudflare.OneIntegrationConfig
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var credentialsExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var healthDetails: [JSON]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isPaused: Bool
        public var lastHydrated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var status: String
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var useCases: [JSON]
        public var authMethod: [String: String]?
        public var authorizationLink: Cloudflare.OneIntegrationV2Detail.AuthorizationLink?

        public init(
            application: [String: String?],
            canRemediate: Bool,
            config: Cloudflare.OneIntegrationConfig,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialsExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            healthDetails: [JSON],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isPaused: Bool,
            lastHydrated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            status: String,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            useCases: [JSON],
            authMethod: [String: String]? = nil,
            authorizationLink: Cloudflare.OneIntegrationV2Detail.AuthorizationLink? = nil
        ) {
            self.application = application
            self.canRemediate = canRemediate
            self.config = config
            self.created = created
            self.credentialsExpiry = credentialsExpiry
            self.dlpProfiles = dlpProfiles
            self.healthDetails = healthDetails
            self.id = id
            self.isPaused = isPaused
            self.lastHydrated = lastHydrated
            self.name = name
            self.status = status
            self.updated = updated
            self.useCases = useCases
            self.authMethod = authMethod
            self.authorizationLink = authorizationLink
        }
    }
}

extension Cloudflare.OneIntegrationV2Detail {
    @Coded(keys: .snake)
    public struct AuthorizationLink: Hashable, Sendable, JSON.Coded {
        public var components: JSON?
        public var link: String?

        public init(components: JSON? = nil, link: String? = nil) {
            self.components = components
            self.link = link
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReport: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.RealtimekitPeerReportMetadata?
        public var quality: Cloudflare.RealtimekitPeerReportQuality?

        @inline(never)
        public init(metadata: Cloudflare.RealtimekitPeerReportMetadata? = nil, quality: Cloudflare.RealtimekitPeerReportQuality? = nil) {
            self.metadata = metadata
            self.quality = quality
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactsResult: Hashable, Sendable, JSON.Coded {
        public var contacts: Cloudflare.RegistrarSandboxRegistrationContactsResult.Contacts

        @inline(never)
        public init(contacts: Cloudflare.RegistrarSandboxRegistrationContactsResult.Contacts) {
            self.contacts = contacts
        }
    }
}

extension Cloudflare.RegistrarSandboxRegistrationContactsResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var registrant: Cloudflare.RegistrarSandboxRegistrationContact
        public var administrator: Cloudflare.RegistrarSandboxRegistrationContact?
        public var billing: Cloudflare.RegistrarSandboxRegistrationContact?
        public var technical: Cloudflare.RegistrarSandboxRegistrationContact?

        @inline(never)
        public init(
            registrant: Cloudflare.RegistrarSandboxRegistrationContact,
            administrator: Cloudflare.RegistrarSandboxRegistrationContact? = nil,
            billing: Cloudflare.RegistrarSandboxRegistrationContact? = nil,
            technical: Cloudflare.RegistrarSandboxRegistrationContact? = nil
        ) {
            self.registrant = registrant
            self.administrator = administrator
            self.billing = billing
            self.technical = technical
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactsResult: Hashable, Sendable, JSON.Coded {
        public var contacts: Cloudflare.RegistrarRegistrationContactsResult.Contacts

        @inline(never)
        public init(contacts: Cloudflare.RegistrarRegistrationContactsResult.Contacts) {
            self.contacts = contacts
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var registrant: Cloudflare.RegistrarRegistrationContact
        public var administrator: Cloudflare.RegistrarRegistrationContact?
        public var billing: Cloudflare.RegistrarRegistrationContact?
        public var technical: Cloudflare.RegistrarRegistrationContact?

        @inline(never)
        public init(
            registrant: Cloudflare.RegistrarRegistrationContact,
            administrator: Cloudflare.RegistrarRegistrationContact? = nil,
            billing: Cloudflare.RegistrarRegistrationContact? = nil,
            technical: Cloudflare.RegistrarRegistrationContact? = nil
        ) {
            self.registrant = registrant
            self.administrator = administrator
            self.billing = billing
            self.technical = technical
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsGetReportResponse: Hashable, Sendable, JSON.Coded {
        public var generationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyVersion: Int64
        public var report: Cloudflare.ReportsGetReportResponse.Report
        public var reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var reportStatus: Cloudflare.ReportsGetReportResponse.ReportStatus
        public var generatedOn: String?
        public var reason: Cloudflare.ReportsGetReportResponse.Reason?
        public var reportSettings: Cloudflare.ReportSettings?
        public var scheduledFor: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scheduledOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            generationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyVersion: Int64,
            report: Cloudflare.ReportsGetReportResponse.Report,
            reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            reportStatus: Cloudflare.ReportsGetReportResponse.ReportStatus,
            generatedOn: String? = nil,
            reason: Cloudflare.ReportsGetReportResponse.Reason? = nil,
            reportSettings: Cloudflare.ReportSettings? = nil,
            scheduledFor: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.generationId = generationId
            self.policyId = policyId
            self.policyVersion = policyVersion
            self.report = report
            self.reportId = reportId
            self.reportStatus = reportStatus
            self.generatedOn = generatedOn
            self.reason = reason
            self.reportSettings = reportSettings
            self.scheduledFor = scheduledFor
            self.scheduledOn = scheduledOn
        }
    }
}

extension Cloudflare.ReportsGetReportResponse.Reason {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unspecified")].contains(json) { return .unspecified(try String.coder.parse(json: json)) }
                if json.isString && [.string("invalid_entitlements")].contains(json) { return .invalidEntitlements(try String.coder.parse(json: json)) }
                if json.isString && [.string("policy_disabled")].contains(json) { return .policyDisabled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unspecified(let value): try String.coder.json(value)
                case .invalidEntitlements(let value): try String.coder.json(value)
                case .policyDisabled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ReportsGetReportResponse.Report.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ReportsGetReportResponse.Report {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationSecurityReportV1 = "application_security_report_v1"
    }
}

extension Cloudflare.ReportsGetReportResponse.ReportStatus {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unspecified")].contains(json) { return .unspecified(try String.coder.parse(json: json)) }
                if json.isString && [.string("scheduled")].contains(json) { return .scheduled(try String.coder.parse(json: json)) }
                if json.isString && [.string("generating")].contains(json) { return .generating(try String.coder.parse(json: json)) }
                if json.isString && [.string("finished")].contains(json) { return .finished(try String.coder.parse(json: json)) }
                if json.isString && [.string("cancelled")].contains(json) { return .cancelled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unspecified(let value): try String.coder.json(value)
                case .scheduled(let value): try String.coder.json(value)
                case .generating(let value): try String.coder.json(value)
                case .finished(let value): try String.coder.json(value)
                case .cancelled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ReportsGetReportResponse {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case unspecified(String)
        indirect case invalidEntitlements(String)
        indirect case policyDisabled(String)
        case other(JSON)
    }
}

extension Cloudflare.ReportsGetReportResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ReportsGetReportResponse.Report.TypeValue
        public var value: Cloudflare.ReportsApplicationSecurityReportV1

        public init(value: Cloudflare.ReportsApplicationSecurityReportV1) {
            self.value = value
            self.type = .applicationSecurityReportV1
        }

        private init(type: Cloudflare.ReportsGetReportResponse.Report.TypeValue, value: Cloudflare.ReportsApplicationSecurityReportV1) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.ReportsGetReportResponse {
    public enum ReportStatus: Hashable, Sendable, JSON.Coded {
        indirect case unspecified(String)
        indirect case scheduled(String)
        indirect case generating(String)
        indirect case finished(String)
        indirect case cancelled(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsSetCacheSettingsRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        @inline(never)
        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsSetCacheSettingsRule.ActionParameters? = nil,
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

extension Cloudflare.RulesetsSetCacheSettingsRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
        public var additionalCacheablePorts: [Int64]?
        public var browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL?
        public var cache: Bool?
        public var cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey?
        public var cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve?
        public var edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL?
        public var originCacheControl: Bool?
        public var originErrorPagePassthru: Bool?
        public var originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests?
        public var readTimeout: Int64?
        public var respectStrongEtags: Bool?
        public var serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale?
        public var sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary?
        public var stripEtags: Bool?
        public var stripLastModified: Bool?
        public var stripSetCookie: Bool?
        public var vary: Cloudflare.RulesetsSetCacheSettingsVary?

        public init(
            additionalCacheablePorts: [Int64]? = nil,
            browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL? = nil,
            cache: Bool? = nil,
            cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey? = nil,
            cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve? = nil,
            edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL? = nil,
            originCacheControl: Bool? = nil,
            originErrorPagePassthru: Bool? = nil,
            originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests? = nil,
            readTimeout: Int64? = nil,
            respectStrongEtags: Bool? = nil,
            serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale? = nil,
            sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary? = nil,
            stripEtags: Bool? = nil,
            stripLastModified: Bool? = nil,
            stripSetCookie: Bool? = nil,
            vary: Cloudflare.RulesetsSetCacheSettingsVary? = nil
        ) {
            self.additionalCacheablePorts = additionalCacheablePorts
            self.browserTtl = browserTtl
            self.cache = cache
            self.cacheKey = cacheKey
            self.cacheReserve = cacheReserve
            self.edgeTtl = edgeTtl
            self.originCacheControl = originCacheControl
            self.originErrorPagePassthru = originErrorPagePassthru
            self.originRangeRequests = originRangeRequests
            self.readTimeout = readTimeout
            self.respectStrongEtags = respectStrongEtags
            self.serveStale = serveStale
            self.sharedDictionary = sharedDictionary
            self.stripEtags = stripEtags
            self.stripLastModified = stripLastModified
            self.stripSetCookie = stripSetCookie
            self.vary = vary
        }
    }
}
