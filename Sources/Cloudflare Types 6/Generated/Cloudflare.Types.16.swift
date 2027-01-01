public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementBmSubscriptionConfig: Hashable, Sendable, JSON.Coded {
        public var aiAgents: Cloudflare.BotManagementAiAgents?
        public var aiBotsMigrationOptOut: Bool?
        public var aiBotsProtection: Cloudflare.BotManagementBmSubscriptionConfig.AiBotsProtection?
        public var aiSearch: Cloudflare.BotManagementBmSubscriptionConfig.AiSearch?
        public var aiTraining: Cloudflare.BotManagementBmSubscriptionConfig.AiTraining?
        public var aiUser: Cloudflare.BotManagementBmSubscriptionConfig.AiUser?
        public var botPreferenceSyncEnabled: Bool?
        public var cfRobotsVariant: Cloudflare.BotManagementBmSubscriptionConfig.CfRobotsVariant?
        public var contentBotsProtection: Cloudflare.BotManagementBmSubscriptionConfig.ContentBotsProtection?
        public var crawlerProtection: Cloudflare.BotManagementBmSubscriptionConfig.CrawlerProtection?
        public var enableJs: Bool?
        public var isRobotsTxtManaged: Bool?
        public var jsdApiResultsEnabled: Bool?
        public var usingLatestModel: Bool?
        public var autoUpdateModel: Bool?
        public var bmCookieEnabled: Bool?
        public var staleZoneConfiguration: Cloudflare.BotManagementBmSubscriptionConfig.StaleZoneConfiguration?
        public var suppressSessionScore: Bool?

        public init(
            aiAgents: Cloudflare.BotManagementAiAgents? = nil,
            aiBotsMigrationOptOut: Bool? = nil,
            aiBotsProtection: Cloudflare.BotManagementBmSubscriptionConfig.AiBotsProtection? = nil,
            aiSearch: Cloudflare.BotManagementBmSubscriptionConfig.AiSearch? = nil,
            aiTraining: Cloudflare.BotManagementBmSubscriptionConfig.AiTraining? = nil,
            aiUser: Cloudflare.BotManagementBmSubscriptionConfig.AiUser? = nil,
            botPreferenceSyncEnabled: Bool? = nil,
            cfRobotsVariant: Cloudflare.BotManagementBmSubscriptionConfig.CfRobotsVariant? = nil,
            contentBotsProtection: Cloudflare.BotManagementBmSubscriptionConfig.ContentBotsProtection? = nil,
            crawlerProtection: Cloudflare.BotManagementBmSubscriptionConfig.CrawlerProtection? = nil,
            enableJs: Bool? = nil,
            isRobotsTxtManaged: Bool? = nil,
            jsdApiResultsEnabled: Bool? = nil,
            usingLatestModel: Bool? = nil,
            autoUpdateModel: Bool? = nil,
            bmCookieEnabled: Bool? = nil,
            staleZoneConfiguration: Cloudflare.BotManagementBmSubscriptionConfig.StaleZoneConfiguration? = nil,
            suppressSessionScore: Bool? = nil
        ) {
            self.aiAgents = aiAgents
            self.aiBotsMigrationOptOut = aiBotsMigrationOptOut
            self.aiBotsProtection = aiBotsProtection
            self.aiSearch = aiSearch
            self.aiTraining = aiTraining
            self.aiUser = aiUser
            self.botPreferenceSyncEnabled = botPreferenceSyncEnabled
            self.cfRobotsVariant = cfRobotsVariant
            self.contentBotsProtection = contentBotsProtection
            self.crawlerProtection = crawlerProtection
            self.enableJs = enableJs
            self.isRobotsTxtManaged = isRobotsTxtManaged
            self.jsdApiResultsEnabled = jsdApiResultsEnabled
            self.usingLatestModel = usingLatestModel
            self.autoUpdateModel = autoUpdateModel
            self.bmCookieEnabled = bmCookieEnabled
            self.staleZoneConfiguration = staleZoneConfiguration
            self.suppressSessionScore = suppressSessionScore
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.AiBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.AiSearch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.AiTraining {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "disallow": .disallow
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .disallow: "disallow"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.AiUser {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.CfRobotsVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "policy_only": .policyOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .policyOnly: "policy_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.ContentBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig.CrawlerProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum AiBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum AiSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum AiTraining: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disallow
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum AiUser: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum CfRobotsVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case policyOnly
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum ContentBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    public enum CrawlerProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementBmSubscriptionConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaleZoneConfiguration: Hashable, Sendable, JSON.Coded {
        public var fightMode: Bool?
        public var optimizeWordpress: Bool?
        public var sbfmDefinitelyAutomated: String?
        public var sbfmLikelyAutomated: String?
        public var sbfmStaticResourceProtection: String?
        public var sbfmVerifiedBots: String?

        public init(
            fightMode: Bool? = nil,
            optimizeWordpress: Bool? = nil,
            sbfmDefinitelyAutomated: String? = nil,
            sbfmLikelyAutomated: String? = nil,
            sbfmStaticResourceProtection: String? = nil,
            sbfmVerifiedBots: String? = nil
        ) {
            self.fightMode = fightMode
            self.optimizeWordpress = optimizeWordpress
            self.sbfmDefinitelyAutomated = sbfmDefinitelyAutomated
            self.sbfmLikelyAutomated = sbfmLikelyAutomated
            self.sbfmStaticResourceProtection = sbfmStaticResourceProtection
            self.sbfmVerifiedBots = sbfmVerifiedBots
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSessionIdentifierClaimField: Hashable, Sendable, JSON.Coded {
        public var claim: String
        public var sources: [Cloudflare.ApiShieldSessionIdentifierSource]
        public let type: Cloudflare.ApiShieldSessionIdentifierClaimField.TypeValue

        public init(claim: String, sources: [Cloudflare.ApiShieldSessionIdentifierSource]) {
            self.claim = claim
            self.sources = sources
            self.type = .jwtClaim
        }

        private init(claim: String, sources: [Cloudflare.ApiShieldSessionIdentifierSource], type: Cloudflare.ApiShieldSessionIdentifierClaimField.TypeValue) {
            self.claim = claim
            self.sources = sources
            self.type = type
        }
    }
}

extension Cloudflare.ApiShieldSessionIdentifierClaimField.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldSessionIdentifierClaimField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtClaim = "jwt_claim"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsamConfigServiceCsamScannerSetting: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.CsamConfigServiceCsamScannerValue?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.CsamConfigServiceCsamScannerValue? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var app: Cloudflare.BillSubsSubscriptionResponse.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: Cloudflare.BillSubsSubscriptionResponse.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: Cloudflare.BillSubsSubscriptionResponse.State?
        public var zone: Cloudflare.BillSubsSubscriptionResponse.Zone?

        public init(
            app: Cloudflare.BillSubsSubscriptionResponse.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: Cloudflare.BillSubsSubscriptionResponse.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: Cloudflare.BillSubsSubscriptionResponse.State? = nil,
            zone: Cloudflare.BillSubsSubscriptionResponse.Zone? = nil
        ) {
            self.app = app
            self.componentValues = componentValues
            self.currency = currency
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.frequency = frequency
            self.id = id
            self.price = price
            self.ratePlan = ratePlan
            self.state = state
            self.zone = zone
        }
    }
}

extension Cloudflare.BillSubsSubscriptionResponse.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsSubscriptionResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Trial": .trial
            case "Provisioned": .provisioned
            case "Paid": .paid
            case "AwaitingPayment": .awaitingPayment
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "Expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trial: "Trial"
        case .provisioned: "Provisioned"
        case .paid: "Paid"
        case .awaitingPayment: "AwaitingPayment"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .expired: "Expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsSubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension Cloudflare.BillSubsSubscriptionResponse {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension Cloudflare.BillSubsSubscriptionResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trial
        case provisioned
        case paid
        case awaitingPayment
        case cancelled
        case failed
        case expired
        case other(String)
    }
}

extension Cloudflare.BillSubsSubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zone: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    public enum ApiShieldCredentialsJWTKeyResponse: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldCredentialsJwtKeyRsa(Cloudflare.ApiShieldCredentialsJWTKeyRSA)
        indirect case apiShieldCredentialsJwtKeyEcEs256(Cloudflare.ApiShieldCredentialsJWTKeyECES256)
        indirect case apiShieldCredentialsJwtKeyEcEs384(Cloudflare.ApiShieldCredentialsJWTKeyECES384)
        indirect case apiShieldCredentialsJwtKeyOctResponse(Cloudflare.ApiShieldCredentialsJWTKeyOctResponse)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES256") && json["crv"] == .string("P-256") {
                    return .apiShieldCredentialsJwtKeyEcEs256(try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("EC") && json["alg"] == .string("ES384") && json["crv"] == .string("P-384") {
                    return .apiShieldCredentialsJwtKeyEcEs384(try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.parse(json: json))
                }
                if json.isObject && json["kty"] == .string("RSA") { return .apiShieldCredentialsJwtKeyRsa(try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("oct") { return .apiShieldCredentialsJwtKeyOctResponse(try Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldCredentialsJwtKeyRsa(let value): try Cloudflare.ApiShieldCredentialsJWTKeyRSA.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs256(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES256.coder.json(value)
                case .apiShieldCredentialsJwtKeyEcEs384(let value): try Cloudflare.ApiShieldCredentialsJWTKeyECES384.coder.json(value)
                case .apiShieldCredentialsJwtKeyOctResponse(let value): try Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum AccessScimConfigSingleAuthentication: Hashable, Sendable, JSON.Coded {
        indirect case accessScimConfigAuthenticationHttpBasic(Cloudflare.AccessScimConfigAuthenticationHttpBasic)
        indirect case accessScimConfigAuthenticationOauthBearerToken(Cloudflare.AccessScimConfigAuthenticationOauthBearerToken)
        indirect case accessScimConfigAuthenticationOauth2(Cloudflare.AccessScimConfigAuthenticationOauth2)
        indirect case accessScimConfigAuthenticationAccessServiceToken(Cloudflare.AccessScimConfigAuthenticationAccessServiceToken)
        case other(JSON)
    }
}

extension Cloudflare.AccessScimConfigSingleAuthentication {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("oauth2") { return .accessScimConfigAuthenticationOauth2(try Cloudflare.AccessScimConfigAuthenticationOauth2.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("httpbasic") {
                    return .accessScimConfigAuthenticationHttpBasic(try Cloudflare.AccessScimConfigAuthenticationHttpBasic.coder.parse(json: json))
                }
                if json.isObject && json["scheme"] == .string("access_service_token") {
                    return .accessScimConfigAuthenticationAccessServiceToken(try Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.coder.parse(json: json))
                }
                if json.isObject && json["scheme"] == .string("oauthbearertoken") {
                    return .accessScimConfigAuthenticationOauthBearerToken(try Cloudflare.AccessScimConfigAuthenticationOauthBearerToken.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessScimConfigAuthenticationHttpBasic(let value): try Cloudflare.AccessScimConfigAuthenticationHttpBasic.coder.json(value)
                case .accessScimConfigAuthenticationOauthBearerToken(let value): try Cloudflare.AccessScimConfigAuthenticationOauthBearerToken.coder.json(value)
                case .accessScimConfigAuthenticationOauth2(let value): try Cloudflare.AccessScimConfigAuthenticationOauth2.coder.json(value)
                case .accessScimConfigAuthenticationAccessServiceToken(let value): try Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlIntrospectionDatasetKind: Hashable, Sendable, JSON.Coded {
        public var availability: [Cloudflare.AnalyticsSqlDatasetAvailability]?
        public var events: Cloudflare.Events?
        public var logs: Cloudflare.Events?
        public var states: Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States?

        public init(
            availability: [Cloudflare.AnalyticsSqlDatasetAvailability]? = nil,
            events: Cloudflare.Events? = nil,
            logs: Cloudflare.Events? = nil,
            states: Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States? = nil
        ) {
            self.availability = availability
            self.events = events
            self.logs = logs
            self.states = states
        }
    }
}

extension Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States.Sampling {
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

extension Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States {
    public enum Sampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unsampled
        case adaptive
        case other(String)
    }
}

extension Cloudflare.AnalyticsSqlIntrospectionDatasetKind {
    @Coded(keys: .snake, nulls: .omitted)
    public struct States: Hashable, Sendable, JSON.Coded {
        public var sampling: Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States.Sampling
        public var validAggregations: [String]

        public init(sampling: Cloudflare.AnalyticsSqlIntrospectionDatasetKind.States.Sampling, validAggregations: [String]) {
            self.sampling = sampling
            self.validAggregations = validAggregations
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectApplicationConfiguration: Hashable, Sendable, JSON.Coded {
        public var authorizedKeys: [Cloudflare.CcUserSSHPublicKey]?
        public var command: [String]?
        public var disk: Cloudflare.CcDurableObjectApplicationConfiguration.Disk?
        public var entrypoint: [String]?
        public var environmentVariables: [Cloudflare.CcEnvironmentVariable]?
        public var image: String?
        public var instanceType: Cloudflare.CcDurableObjectApplicationConfiguration.InstanceType?
        public var memoryMib: Int64?
        public var vcpu: Double?
        public var wranglerSsh: Cloudflare.CcWranglerSSHConfig?

        public init(
            authorizedKeys: [Cloudflare.CcUserSSHPublicKey]? = nil,
            command: [String]? = nil,
            disk: Cloudflare.CcDurableObjectApplicationConfiguration.Disk? = nil,
            entrypoint: [String]? = nil,
            environmentVariables: [Cloudflare.CcEnvironmentVariable]? = nil,
            image: String? = nil,
            instanceType: Cloudflare.CcDurableObjectApplicationConfiguration.InstanceType? = nil,
            memoryMib: Int64? = nil,
            vcpu: Double? = nil,
            wranglerSsh: Cloudflare.CcWranglerSSHConfig? = nil
        ) {
            self.authorizedKeys = authorizedKeys
            self.command = command
            self.disk = disk
            self.entrypoint = entrypoint
            self.environmentVariables = environmentVariables
            self.image = image
            self.instanceType = instanceType
            self.memoryMib = memoryMib
            self.vcpu = vcpu
            self.wranglerSsh = wranglerSsh
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationConfiguration.InstanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lite": .lite
            case "basic": .basic
            case "standard-1": .standard1
            case "standard-2": .standard2
            case "standard-3": .standard3
            case "standard-4": .standard4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lite: "lite"
        case .basic: "basic"
        case .standard1: "standard-1"
        case .standard2: "standard-2"
        case .standard3: "standard-3"
        case .standard4: "standard-4"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disk: Hashable, Sendable, JSON.Coded {
        public var sizeMb: Int64

        public init(sizeMb: Int64) {
            self.sizeMb = sizeMb
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationConfiguration {
    public enum InstanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lite
        case basic
        case standard1
        case standard2
        case standard3
        case standard4
        case other(String)
    }
}

extension Cloudflare {
    public enum CcDurableObjectsConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case ccDurableObjectsConfigurationNamespaceId(Cloudflare.CcDurableObjectsConfigurationNamespaceId)
        indirect case ccDurableObjectsConfigurationScriptAndClass(Cloudflare.CcDurableObjectsConfigurationScriptAndClass)
        case other(JSON)
    }
}

extension Cloudflare.CcDurableObjectsConfiguration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["script_name", "class_name"]) {
                    return .ccDurableObjectsConfigurationScriptAndClass(try Cloudflare.CcDurableObjectsConfigurationScriptAndClass.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["namespace_id"]) {
                    return .ccDurableObjectsConfigurationNamespaceId(try Cloudflare.CcDurableObjectsConfigurationNamespaceId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ccDurableObjectsConfigurationNamespaceId(let value): try Cloudflare.CcDurableObjectsConfigurationNamespaceId.coder.json(value)
                case .ccDurableObjectsConfigurationScriptAndClass(let value): try Cloudflare.CcDurableObjectsConfigurationScriptAndClass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationHealthError: Hashable, Sendable, JSON.Coded {
        public var event: Cloudflare.CcPlacementEvent
        public var instanceId: String

        public init(event: Cloudflare.CcPlacementEvent, instanceId: String) {
            self.event = event
            self.instanceId = instanceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsErrorDetails: Hashable, Sendable, JSON.Coded {
        public var references: [Cloudflare.CwsResourceReference]?

        public init(references: [Cloudflare.CwsResourceReference]? = nil) {
            self.references = references
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringAggregateStat: Hashable, Sendable, JSON.Coded {
        @Named("timePeriod")
        public var timePeriod: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod
        @Named("avgMs")
        public var avgMs: Int64?
        @Named("deltaPct")
        public var deltaPct: Double?

        public init(timePeriod: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod, avgMs: Int64? = nil, deltaPct: Double? = nil) {
            self.timePeriod = timePeriod
            self.avgMs = avgMs
            self.deltaPct = deltaPct
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Calculations2: Hashable, Sendable, JSON.Coded {
        public var aggregates: [Cloudflare.Calculations2.Aggregates]
        public var calculation: String
        public var series: [Cloudflare.Calculations2.Series]
        public var alias: String?

        public init(aggregates: [Cloudflare.Calculations2.Aggregates], calculation: String, series: [Cloudflare.Calculations2.Series], alias: String? = nil) {
            self.aggregates = aggregates
            self.calculation = calculation
            self.series = series
            self.alias = alias
        }
    }
}

extension Cloudflare.Calculations2.Series {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var interval: Double
        @Named("sampleInterval")
        public var sampleInterval: Double
        public var value: Double
        @Named("firstSeen")
        public var firstSeen: String?
        public var groups: [Cloudflare.Groups]?
        @Named("lastSeen")
        public var lastSeen: String?

        public init(count: Int64, interval: Double, sampleInterval: Double, value: Double, firstSeen: String? = nil, groups: [Cloudflare.Groups]? = nil, lastSeen: String? = nil) {
            self.count = count
            self.interval = interval
            self.sampleInterval = sampleInterval
            self.value = value
            self.firstSeen = firstSeen
            self.groups = groups
            self.lastSeen = lastSeen
        }
    }
}

extension Cloudflare.Calculations2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregates: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var interval: Double
        @Named("sampleInterval")
        public var sampleInterval: Double
        public var value: Double
        public var groups: [Cloudflare.Groups]?

        public init(count: Int64, interval: Double, sampleInterval: Double, value: Double, groups: [Cloudflare.Groups]? = nil) {
            self.count = count
            self.interval = interval
            self.sampleInterval = sampleInterval
            self.value = value
            self.groups = groups
        }
    }
}

extension Cloudflare.Calculations2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.Calculations2.Series.Data]
        public var time: String

        public init(data: [Cloudflare.Calculations2.Series.Data], time: String) {
            self.data = data
            self.time = time
        }
    }
}

extension Cloudflare {
    public enum AccessScimConfigSingleAuthentication2: Hashable, Sendable, JSON.Coded {
        indirect case accessScimConfigAuthenticationHttpBasic(Cloudflare.AccessScimConfigAuthenticationHttpBasic)
        indirect case accessScimConfigAuthenticationOauthBearerToken2(Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2)
        indirect case accessScimConfigAuthenticationOauth2(Cloudflare.AccessScimConfigAuthenticationOauth2)
        indirect case accessScimConfigAuthenticationAccessServiceToken(Cloudflare.AccessScimConfigAuthenticationAccessServiceToken)
        case other(JSON)
    }
}

extension Cloudflare.AccessScimConfigSingleAuthentication2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scheme"] == .string("oauth2") { return .accessScimConfigAuthenticationOauth2(try Cloudflare.AccessScimConfigAuthenticationOauth2.coder.parse(json: json)) }
                if json.isObject && json["scheme"] == .string("httpbasic") {
                    return .accessScimConfigAuthenticationHttpBasic(try Cloudflare.AccessScimConfigAuthenticationHttpBasic.coder.parse(json: json))
                }
                if json.isObject && json["scheme"] == .string("access_service_token") {
                    return .accessScimConfigAuthenticationAccessServiceToken(try Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.coder.parse(json: json))
                }
                if json.isObject && json["scheme"] == .string("oauthbearertoken") {
                    return .accessScimConfigAuthenticationOauthBearerToken2(try Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessScimConfigAuthenticationHttpBasic(let value): try Cloudflare.AccessScimConfigAuthenticationHttpBasic.coder.json(value)
                case .accessScimConfigAuthenticationOauthBearerToken2(let value): try Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2.coder.json(value)
                case .accessScimConfigAuthenticationOauth2(let value): try Cloudflare.AccessScimConfigAuthenticationOauth2.coder.json(value)
                case .accessScimConfigAuthenticationAccessServiceToken(let value): try Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationFeatureParameterSchemas: Hashable, Sendable, JSON.Coded {
        public var parameterSchemas: Cloudflare.ApiShieldOperationFeatureParameterSchemas.ParameterSchemas

        public init(parameterSchemas: Cloudflare.ApiShieldOperationFeatureParameterSchemas.ParameterSchemas) {
            self.parameterSchemas = parameterSchemas
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureParameterSchemas {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterSchemas: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parameterSchemas: Cloudflare.ApiShieldParameterSchemasDefinition?

        public init(lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, parameterSchemas: Cloudflare.ApiShieldParameterSchemasDefinition? = nil) {
            self.lastUpdated = lastUpdated
            self.parameterSchemas = parameterSchemas
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationFeatureConfidenceIntervals: Hashable, Sendable, JSON.Coded {
        public var confidenceIntervals: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals?

        public init(confidenceIntervals: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals? = nil) {
            self.confidenceIntervals = confidenceIntervals
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals.SuggestedThreshold {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceIntervals: Hashable, Sendable, JSON.Coded {
        public var p90: Cloudflare.ApiShieldConfidenceIntervalsBounds?
        public var p95: Cloudflare.ApiShieldConfidenceIntervalsBounds?
        public var p99: Cloudflare.ApiShieldConfidenceIntervalsBounds?

        public init(p90: Cloudflare.ApiShieldConfidenceIntervalsBounds? = nil, p95: Cloudflare.ApiShieldConfidenceIntervalsBounds? = nil, p99: Cloudflare.ApiShieldConfidenceIntervalsBounds? = nil) {
            self.p90 = p90
            self.p95 = p95
            self.p99 = p99
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestedThreshold: Hashable, Sendable, JSON.Coded {
        public var confidenceIntervals: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals.SuggestedThreshold.ConfidenceIntervals?
        public var mean: Double?

        public init(confidenceIntervals: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals.SuggestedThreshold.ConfidenceIntervals? = nil, mean: Double? = nil) {
            self.confidenceIntervals = confidenceIntervals
            self.mean = mean
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureConfidenceIntervals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceIntervals: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var suggestedThreshold: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals.SuggestedThreshold?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            suggestedThreshold: Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.ConfidenceIntervals.SuggestedThreshold? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.suggestedThreshold = suggestedThreshold
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessConnectionRulesSsh: Hashable, Sendable, JSON.Coded {
        public var usernames: [String]
        public var allowEmailAlias: Bool?
        public var capabilities: Cloudflare.AccessSshCapabilities?

        public init(usernames: [String], allowEmailAlias: Bool? = nil, capabilities: Cloudflare.AccessSshCapabilities? = nil) {
            self.usernames = usernames
            self.allowEmailAlias = allowEmailAlias
            self.capabilities = capabilities
        }
    }
}
