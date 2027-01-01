public import Cloudflare_Namespace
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
    public struct MagicVisibilityMnmMnmRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var prefixes: [String]
        public var type: Cloudflare.MagicVisibilityMnmMnmRule.TypeValue
        public var automaticAdvertisement: Bool?
        public var bandwidthThreshold: Double?
        public var duration: Cloudflare.MagicVisibilityMnmMnmRule.Duration?
        public var packetThreshold: Double?
        public var prefixMatch: Cloudflare.MagicVisibilityMnmMnmRule.PrefixMatch?
        public var zscoreSensitivity: Cloudflare.MagicVisibilityMnmMnmRule.ZscoreSensitivity?
        public var zscoreTarget: Cloudflare.MagicVisibilityMnmMnmRule.ZscoreTarget?

        public init(
            id: String,
            name: String,
            prefixes: [String],
            type: Cloudflare.MagicVisibilityMnmMnmRule.TypeValue,
            automaticAdvertisement: Bool? = nil,
            bandwidthThreshold: Double? = nil,
            duration: Cloudflare.MagicVisibilityMnmMnmRule.Duration? = nil,
            packetThreshold: Double? = nil,
            prefixMatch: Cloudflare.MagicVisibilityMnmMnmRule.PrefixMatch? = nil,
            zscoreSensitivity: Cloudflare.MagicVisibilityMnmMnmRule.ZscoreSensitivity? = nil,
            zscoreTarget: Cloudflare.MagicVisibilityMnmMnmRule.ZscoreTarget? = nil
        ) {
            self.id = id
            self.name = name
            self.prefixes = prefixes
            self.type = type
            self.automaticAdvertisement = automaticAdvertisement
            self.bandwidthThreshold = bandwidthThreshold
            self.duration = duration
            self.packetThreshold = packetThreshold
            self.prefixMatch = prefixMatch
            self.zscoreSensitivity = zscoreSensitivity
            self.zscoreTarget = zscoreTarget
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "20m": ._20M
            case "30m": ._30M
            case "45m": ._45M
            case "60m": ._60M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._20M: "20m"
        case ._30M: "30m"
        case ._45M: "45m"
        case ._60M: "60m"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule.PrefixMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "subnet": .subnet
            case "supernet": .supernet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .subnet: "subnet"
        case .supernet: "supernet"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "zscore": .zscore
            case "advanced_ddos": .advancedDdos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .zscore: "zscore"
        case .advancedDdos: "advanced_ddos"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule.ZscoreSensitivity {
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

extension Cloudflare.MagicVisibilityMnmMnmRule.ZscoreTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits": .bits
            case "packets": .packets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits: "bits"
        case .packets: "packets"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _20M
        case _30M
        case _45M
        case _60M
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule {
    public enum PrefixMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case subnet
        case supernet
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case zscore
        case advancedDdos
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule {
    public enum ZscoreSensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRule {
    public enum ZscoreTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits
        case packets
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmResultInfo: Hashable, Sendable, JSON.Coded {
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
    @Coded(keys: .snake)
    public struct MagicVisibilityMnmMnmRuleAdvertisableResponse: Hashable, Sendable, JSON.Coded {
        public var automaticAdvertisement: Bool?

        public init(automaticAdvertisement: Bool? = nil) {
            self.automaticAdvertisement = automaticAdvertisement
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationResponseInfo: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var message: String?

        public init(code: Int64? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationEligibilityResult: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.MonetizationMonetizationEligibilityResult.Status
        public var reasons: [String]?

        public init(status: Cloudflare.MonetizationMonetizationEligibilityResult.Status, reasons: [String]? = nil) {
            self.status = status
            self.reasons = reasons
        }
    }
}

extension Cloudflare.MonetizationMonetizationEligibilityResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MonetizationMonetizationEligibilityResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqUpstream: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkqualitySettingsResult: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(enabled: Bool, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkqualityTokenResult: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension Cloudflare.NetworkqualityTokenResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preview: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var slug: String?

        public init(id: String? = nil, name: String? = nil, slug: String? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsOrganizationFlags: Hashable, Sendable, JSON.Coded {
        public var accountCreation: String
        public var accountCreationAppliesTenantDefaults: String
        public var accountDeletion: String
        public var accountMigration: String
        public var accountMobility: String
        public var enterpriseAccountCreation: String
        public var enterpriseCapability: String
        public var memberManagement: String
        public var subOrgCreation: String

        public init(
            accountCreation: String,
            accountCreationAppliesTenantDefaults: String,
            accountDeletion: String,
            accountMigration: String,
            accountMobility: String,
            enterpriseAccountCreation: String,
            enterpriseCapability: String,
            memberManagement: String,
            subOrgCreation: String
        ) {
            self.accountCreation = accountCreation
            self.accountCreationAppliesTenantDefaults = accountCreationAppliesTenantDefaults
            self.accountDeletion = accountDeletion
            self.accountMigration = accountMigration
            self.accountMobility = accountMobility
            self.enterpriseAccountCreation = enterpriseAccountCreation
            self.enterpriseCapability = enterpriseCapability
            self.memberManagement = memberManagement
            self.subOrgCreation = subOrgCreation
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesBuildConfig: Hashable, Sendable, JSON.Coded {
        public var buildCaching: Bool?
        public var buildCommand: String?
        public var destinationDir: String?
        public var rootDir: String?
        public var webAnalyticsTag: String?
        public var webAnalyticsToken: String?

        public init(buildCaching: Bool? = nil, buildCommand: String? = nil, destinationDir: String? = nil, rootDir: String? = nil, webAnalyticsTag: String? = nil, webAnalyticsToken: String? = nil) {
            self.buildCaching = buildCaching
            self.buildCommand = buildCommand
            self.destinationDir = destinationDir
            self.rootDir = rootDir
            self.webAnalyticsTag = webAnalyticsTag
            self.webAnalyticsToken = webAnalyticsToken
        }
    }
}

extension Cloudflare.PagesBuildConfig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "buildCaching": buildCaching as Any,
                "buildCommand": buildCommand as Any,
                "destinationDir": destinationDir as Any,
                "rootDir": rootDir as Any,
                "webAnalyticsTag": webAnalyticsTag as Any,
                "webAnalyticsToken": webAnalyticsToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesPlainTextEnvVar: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.PagesPlainTextEnvVar.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .plainText
        }

        private init(type: Cloudflare.PagesPlainTextEnvVar.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.PagesPlainTextEnvVar.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.PagesPlainTextEnvVar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plainText = "plain_text"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesSecretTextEnvVar: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.PagesSecretTextEnvVar.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .secretText
        }

        private init(type: Cloudflare.PagesSecretTextEnvVar.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.PagesSecretTextEnvVar.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.PagesSecretTextEnvVar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretText = "secret_text"
    }
}

extension Cloudflare.PagesSecretTextEnvVar: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PagesStage: Hashable, Sendable, JSON.Coded {
        public var name: Cloudflare.PagesStage.Name
        public var status: Cloudflare.PagesStage.Status
        public var endedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: Cloudflare.PagesStage.Name,
            status: Cloudflare.PagesStage.Status,
            endedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.status = status
            self.endedOn = endedOn
            self.startedOn = startedOn
        }
    }
}

extension Cloudflare.PagesStage.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "initialize": .initialize
            case "clone_repo": .cloneRepo
            case "build": .build
            case "deploy": .deploy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .initialize: "initialize"
        case .cloneRepo: "clone_repo"
        case .build: "build"
        case .deploy: "deploy"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesStage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "idle": .idle
            case "active": .active
            case "failure": .failure
            case "canceled": .canceled
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .idle: "idle"
        case .active: "active"
        case .failure: "failure"
        case .canceled: "canceled"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesStage {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case initialize
        case cloneRepo
        case build
        case deploy
        case other(String)
    }
}

extension Cloudflare.PagesStage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case idle
        case active
        case failure
        case canceled
        case skipped
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlStripeConnection: Hashable, Sendable, JSON.Coded {
        public var connectStatus: String?
        public var stripeAccountId: String?

        public init(connectStatus: String? = nil, stripeAccountId: String? = nil) {
            self.connectStatus = connectStatus
            self.stripeAccountId = stripeAccountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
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
    public struct PayPerCrawlStripeConnectResp: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlCrawlerEntry: Hashable, Sendable, JSON.Coded {
        public var botManagement: Bool?
        public var category: String?
        public var categoryId: Int64?
        public var heuristicId: Int64?
        public var infoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var managed: Bool?
        public var name: String?
        public var onboarded: Bool?
        public var `operator`: String?
        public var slug: String?
        public var testingId: String?
        public var userAgent: String?
        public var verifiedId: Int64?
        public var visible: Bool?
        public var wbaId: String?

        public init(
            botManagement: Bool? = nil,
            category: String? = nil,
            categoryId: Int64? = nil,
            heuristicId: Int64? = nil,
            infoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            managed: Bool? = nil,
            name: String? = nil,
            onboarded: Bool? = nil,
            operator: String? = nil,
            slug: String? = nil,
            testingId: String? = nil,
            userAgent: String? = nil,
            verifiedId: Int64? = nil,
            visible: Bool? = nil,
            wbaId: String? = nil
        ) {
            self.botManagement = botManagement
            self.category = category
            self.categoryId = categoryId
            self.heuristicId = heuristicId
            self.infoUrl = infoUrl
            self.managed = managed
            self.name = name
            self.onboarded = onboarded
            self.`operator` = `operator`
            self.slug = slug
            self.testingId = testingId
            self.userAgent = userAgent
            self.verifiedId = verifiedId
            self.visible = visible
            self.wbaId = wbaId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlSignatureLinkResponse: Hashable, Sendable, JSON.Coded {
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.link = link
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlIronCladContract: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var id: String?

        public init(body: String? = nil, id: String? = nil) {
            self.body = body
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorConfigurationResult: Hashable, Sendable, JSON.Coded {
        public var billingMethod: Cloudflare.PayPerCrawlPPUOperatorConfigurationResult.BillingMethod
        public var cfVerified: Bool
        public var enabled: Bool
        public var id: String
        public var name: String

        public init(billingMethod: Cloudflare.PayPerCrawlPPUOperatorConfigurationResult.BillingMethod, cfVerified: Bool, enabled: Bool, id: String, name: String) {
            self.billingMethod = billingMethod
            self.cfVerified = cfVerified
            self.enabled = enabled
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.PayPerCrawlPPUOperatorConfigurationResult.BillingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlPPUOperatorConfigurationResult {
    public enum BillingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case stripe
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorConfigurationStatus: Hashable, Sendable, JSON.Coded {
        public var cfVerified: Bool
        public var enabled: Bool
        public var name: String

        public init(cfVerified: Bool, enabled: Bool, name: String) {
            self.cfVerified = cfVerified
            self.enabled = enabled
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlUsageReportCreated: Hashable, Sendable, JSON.Coded {
        public var entryCount: Int64
        public var sha256: String
        public var submissionId: Int64

        public init(entryCount: Int64, sha256: String, submissionId: Int64) {
            self.entryCount = entryCount
            self.sha256 = sha256
            self.submissionId = submissionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsOwnershipResponse: Hashable, Sendable, JSON.Coded {
        public var destinationConf: String
        public var filename: String
        public var id: String
        public var status: Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse.Status
        public var submitted: String
        public var validated: String?

        public init(destinationConf: String, filename: String, id: String, status: Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse.Status, submitted: String, validated: String? = nil) {
            self.destinationConf = destinationConf
            self.filename = filename
            self.id = id
            self.status = status
            self.submitted = submitted
            self.validated = validated
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct Partitioning: Hashable, Sendable, JSON.Coded {
        public var timePattern: String?

        public init(timePattern: String? = nil) {
            self.timePattern = timePattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqWorkerProducer: Hashable, Sendable, JSON.Coded {
        public var script: String?
        public var type: String?

        public init(script: String? = nil, type: String? = nil) {
            self.script = script
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqR2Producer: Hashable, Sendable, JSON.Coded {
        public var bucketName: String?
        public var type: String?

        public init(bucketName: String? = nil, type: String? = nil) {
            self.bucketName = bucketName
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2StorageClassMigrationJob: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("jobType")
        public let jobType: Cloudflare.R2StorageClassMigrationJob.JobType
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Cloudflare.R2StorageClassMigrationJob.Status
        @Named("storageClassMigration")
        public var storageClassMigration: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.R2StorageClassMigrationJob.Status,
            storageClassMigration: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.startTime = startTime
            self.status = status
            self.storageClassMigration = storageClassMigration
            self.endTime = endTime
            self.jobType = .storageClassMigration
        }

        private init(
            id: String,
            jobType: Cloudflare.R2StorageClassMigrationJob.JobType,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.R2StorageClassMigrationJob.Status,
            storageClassMigration: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.jobType = jobType
            self.startTime = startTime
            self.status = status
            self.storageClassMigration = storageClassMigration
            self.endTime = endTime
        }
    }
}

extension Cloudflare.R2StorageClassMigrationJob.JobType {
    public var description: String { rawValue }
}

extension Cloudflare.R2StorageClassMigrationJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENQUEUED": .enqueued
            case "RUNNING": .running
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enqueued: "ENQUEUED"
        case .running: "RUNNING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.DestinationStorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "InfrequentAccess": .infrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .infrequentAccess: "InfrequentAccess"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.SourceStorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "InfrequentAccess": .infrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .infrequentAccess: "InfrequentAccess"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2StorageClassMigrationJob.StorageClassMigration {
    public enum DestinationStorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare.R2StorageClassMigrationJob.StorageClassMigration {
    public enum SourceStorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare.R2StorageClassMigrationJob {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storageClassMigration
    }
}

extension Cloudflare.R2StorageClassMigrationJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case running
        case completed
        case failed
        case cancelled
        case other(String)
    }
}

extension Cloudflare.R2StorageClassMigrationJob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageClassMigration: Hashable, Sendable, JSON.Coded {
        @Named("destinationStorageClass")
        public var destinationStorageClass: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.DestinationStorageClass
        @Named("migratedObjects")
        public var migratedObjects: Int64
        @Named("sourceStorageClass")
        public var sourceStorageClass: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.SourceStorageClass
        @Named("failedBytes")
        public var failedBytes: Int64?
        @Named("failedObjects")
        public var failedObjects: Int64?
        @Named("migratedBytes")
        public var migratedBytes: Int64?
        @Named("migratedMetadataBytes")
        public var migratedMetadataBytes: Int64?
        @Named("skippedBytes")
        public var skippedBytes: Int64?
        @Named("skippedObjects")
        public var skippedObjects: Int64?

        public init(
            destinationStorageClass: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.DestinationStorageClass,
            migratedObjects: Int64,
            sourceStorageClass: Cloudflare.R2StorageClassMigrationJob.StorageClassMigration.SourceStorageClass,
            failedBytes: Int64? = nil,
            failedObjects: Int64? = nil,
            migratedBytes: Int64? = nil,
            migratedMetadataBytes: Int64? = nil,
            skippedBytes: Int64? = nil,
            skippedObjects: Int64? = nil
        ) {
            self.destinationStorageClass = destinationStorageClass
            self.migratedObjects = migratedObjects
            self.sourceStorageClass = sourceStorageClass
            self.failedBytes = failedBytes
            self.failedObjects = failedObjects
            self.migratedBytes = migratedBytes
            self.migratedMetadataBytes = migratedMetadataBytes
            self.skippedBytes = skippedBytes
            self.skippedObjects = skippedObjects
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LifecycleAgeCondition: Hashable, Sendable, JSON.Coded {
        @Named("maxAge")
        public var maxAge: Int64
        public let type: Cloudflare.R2LifecycleAgeCondition.TypeValue

        public init(maxAge: Int64) {
            self.maxAge = maxAge
            self.type = .age
        }

        private init(maxAge: Int64, type: Cloudflare.R2LifecycleAgeCondition.TypeValue) {
            self.maxAge = maxAge
            self.type = type
        }
    }
}

extension Cloudflare.R2LifecycleAgeCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.R2LifecycleAgeCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case age = "Age"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LifecycleDateCondition: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Cloudflare.R2LifecycleDateCondition.TypeValue

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.date = date
            self.type = .date
        }

        private init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, type: Cloudflare.R2LifecycleDateCondition.TypeValue) {
            self.date = date
            self.type = type
        }
    }
}

extension Cloudflare.R2LifecycleDateCondition.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.R2LifecycleDateCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case date = "Date"
    }
}
