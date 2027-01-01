public import Cloudflare_Namespace
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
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
    public struct PostureAsset: Hashable, Sendable, JSON.Coded {
        public var category: Cloudflare.PostureAssetCategory
        public var externalId: String
        public var fields: [Cloudflare.PostureAssetField]
        public var name: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            category: Cloudflare.PostureAssetCategory,
            externalId: String,
            fields: [Cloudflare.PostureAssetField],
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.category = category
            self.externalId = externalId
            self.fields = fields
            self.name = name
            self.id = id
            self.link = link
            self.updated = updated
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneAuthConfig: Hashable, Sendable, JSON.Coded {
        public var featureOverrides: [Cloudflare.OneFeatureAuthOverride]
        public var requiresPkce: Bool
        public var scopes: [String]
        public var urlPlaceholders: [String]
        public var authorizationUrl: String?
        public var clientId: String?

        public init(featureOverrides: [Cloudflare.OneFeatureAuthOverride], requiresPkce: Bool, scopes: [String], urlPlaceholders: [String], authorizationUrl: String? = nil, clientId: String? = nil) {
            self.featureOverrides = featureOverrides
            self.requiresPkce = requiresPkce
            self.scopes = scopes
            self.urlPlaceholders = urlPlaceholders
            self.authorizationUrl = authorizationUrl
            self.clientId = clientId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneSetupFlowStep: Hashable, Sendable, JSON.Coded {
        public var isUsedInCreate: Bool
        public var isUsedInUpdate: Bool
        public var isUsedInUseCaseUpdate: Bool
        public var type: Cloudflare.OneSetupFlowStep.TypeValue
        public var componentId: String?
        public var description: String?
        public var dynamicContent: [Cloudflare.OneDynamicContent]?
        public var formFields: [Cloudflare.OneFormField]?
        public var isRequired: Bool?
        public var parameters: [String: String]?
        public var title: String?

        public init(
            isUsedInCreate: Bool,
            isUsedInUpdate: Bool,
            isUsedInUseCaseUpdate: Bool,
            type: Cloudflare.OneSetupFlowStep.TypeValue,
            componentId: String? = nil,
            description: String? = nil,
            dynamicContent: [Cloudflare.OneDynamicContent]? = nil,
            formFields: [Cloudflare.OneFormField]? = nil,
            isRequired: Bool? = nil,
            parameters: [String: String]? = nil,
            title: String? = nil
        ) {
            self.isUsedInCreate = isUsedInCreate
            self.isUsedInUpdate = isUsedInUpdate
            self.isUsedInUseCaseUpdate = isUsedInUseCaseUpdate
            self.type = type
            self.componentId = componentId
            self.description = description
            self.dynamicContent = dynamicContent
            self.formFields = formFields
            self.isRequired = isRequired
            self.parameters = parameters
            self.title = title
        }
    }
}

extension Cloudflare.OneSetupFlowStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "component": .component
            case "instruction": .instruction
            case "form_input": .formInput
            case "oauth_redirect": .oauthRedirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .component: "component"
        case .instruction: "instruction"
        case .formInput: "form_input"
        case .oauthRedirect: "oauth_redirect"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OneSetupFlowStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case component
        case instruction
        case formInput
        case oauthRedirect
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthUserPermission: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var resource: Cloudflare.Resource3?

        public init(id: String, name: String, resource: Cloudflare.Resource3? = nil) {
            self.id = id
            self.name = name
            self.resource = resource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthPermission: Hashable, Sendable, JSON.Coded {
        public var appliesToAllUsers: Bool
        public var id: String
        public var name: String
        public var type: String
        public var description: String?
        public var resource: Cloudflare.Resource3?
        public var userCount: Int64?

        public init(appliesToAllUsers: Bool, id: String, name: String, type: String, description: String? = nil, resource: Cloudflare.Resource3? = nil, userCount: Int64? = nil) {
            self.appliesToAllUsers = appliesToAllUsers
            self.id = id
            self.name = name
            self.type = type
            self.description = description
            self.resource = resource
            self.userCount = userCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorUsageStatsPublisher: Hashable, Sendable, JSON.Coded {
        public var prices: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsPublisherPrice]
        public var publisherId: String
        public var publisherName: String
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64

        public init(
            prices: [Cloudflare.PayPerCrawlPPUOperatorUsageStatsPublisherPrice],
            publisherId: String,
            publisherName: String,
            totalPriceUsdMicrocents: Int64,
            unitCount: Int64,
            usageCount: Int64
        ) {
            self.prices = prices
            self.publisherId = publisherId
            self.publisherName = publisherName
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PayPerCrawlEnabledPublisher: Hashable, Sendable, JSON.Coded {
        public var dealId: String
        public var domains: [String]
        public var licenseStatus: Cloudflare.PayPerCrawlEnabledPublisher.LicenseStatus
        public var prices: [Cloudflare.PayPerCrawlPPUEnabledAgreement]
        public var publisherId: String
        public var publisherName: String
        public var licenseExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            dealId: String,
            domains: [String],
            licenseStatus: Cloudflare.PayPerCrawlEnabledPublisher.LicenseStatus,
            prices: [Cloudflare.PayPerCrawlPPUEnabledAgreement],
            publisherId: String,
            publisherName: String,
            licenseExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.dealId = dealId
            self.domains = domains
            self.licenseStatus = licenseStatus
            self.prices = prices
            self.publisherId = publisherId
            self.publisherName = publisherName
            self.licenseExpiresAt = licenseExpiresAt
        }
    }
}

extension Cloudflare.PayPerCrawlEnabledPublisher.LicenseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PayPerCrawlEnabledPublisher {
    public enum LicenseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherUsageStatsBuyer: Hashable, Sendable, JSON.Coded {
        public var totalPriceUsdMicrocents: Int64
        public var unitCount: Int64
        public var usageCount: Int64
        public var buyerId: String
        public var buyerName: String
        public var prices: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsPrice]

        public init(totalPriceUsdMicrocents: Int64, unitCount: Int64, usageCount: Int64, buyerId: String, buyerName: String, prices: [Cloudflare.PayPerCrawlPPUPublisherUsageStatsPrice]) {
            self.totalPriceUsdMicrocents = totalPriceUsdMicrocents
            self.unitCount = unitCount
            self.usageCount = usageCount
            self.buyerId = buyerId
            self.buyerName = buyerName
            self.prices = prices
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectNamespaceWorker: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var navigation: Cloudflare.ResourceTaggingNamespaceWorkerNavigation?
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            navigation: Cloudflare.ResourceTaggingNamespaceWorkerNavigation? = nil,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.navigation = navigation
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .namespaceWorker
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            navigation: Cloudflare.ResourceTaggingNamespaceWorkerNavigation?,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.navigation = navigation
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectNamespaceWorker {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespaceWorker = "namespace_worker"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEventCluster: Hashable, Sendable, JSON.Coded {
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventCount: Int64
        public var events: [Cloudflare.RiskScoringRiskEvent]
        public var firstEventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var highestRiskLevel: Cloudflare.RiskScoringRiskEventCluster.HighestRiskLevel
        public var lastEventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var points: Int64
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventCount: Int64,
            events: [Cloudflare.RiskScoringRiskEvent],
            firstEventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            highestRiskLevel: Cloudflare.RiskScoringRiskEventCluster.HighestRiskLevel,
            lastEventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            points: Int64,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.endTime = endTime
            self.eventCount = eventCount
            self.events = events
            self.firstEventTime = firstEventTime
            self.highestRiskLevel = highestRiskLevel
            self.lastEventTime = lastEventTime
            self.points = points
            self.startTime = startTime
        }
    }
}

extension Cloudflare.RiskScoringRiskEventCluster.HighestRiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unset": .unset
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
        case .unset: "unset"
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringRiskEventCluster {
    public enum HighestRiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unset
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesEffectivePolicy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var manager: Cloudflare.OrganizationPoliciesManager
        public var readOnly: Bool
        public var state: Cloudflare.OrganizationPoliciesEffectivePolicy.State

        public init(enabled: Bool, manager: Cloudflare.OrganizationPoliciesManager, readOnly: Bool, state: Cloudflare.OrganizationPoliciesEffectivePolicy.State) {
            self.enabled = enabled
            self.manager = manager
            self.readOnly = readOnly
            self.state = state
        }
    }
}

extension Cloudflare.OrganizationPoliciesEffectivePolicy.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabling": .disabling
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabling: "disabling"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesEffectivePolicy {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabling
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OrganizationPoliciesPolicySummary: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public var effectiveManager: Cloudflare.OrganizationPoliciesManager
        public var id: Cloudflare.OrganizationPoliciesPolicySummary.Id
        public var inheritedState: Cloudflare.OrganizationPoliciesPolicySummary.InheritedState?
        public var localState: Cloudflare.OrganizationPoliciesPolicySummary.LocalState?

        public init(
            editable: Bool,
            effectiveManager: Cloudflare.OrganizationPoliciesManager,
            id: Cloudflare.OrganizationPoliciesPolicySummary.Id,
            inheritedState: Cloudflare.OrganizationPoliciesPolicySummary.InheritedState? = nil,
            localState: Cloudflare.OrganizationPoliciesPolicySummary.LocalState? = nil
        ) {
            self.editable = editable
            self.effectiveManager = effectiveManager
            self.id = id
            self.inheritedState = inheritedState
            self.localState = localState
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default-deny": .defaultDeny
            case "enforce-twofactor": .enforceTwofactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultDeny: "default-deny"
        case .enforceTwofactor: "enforce-twofactor"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary.InheritedState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabling": .disabling
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabling: "disabling"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary.LocalState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabling": .disabling
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabling: "disabling"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultDeny
        case enforceTwofactor
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary {
    public enum InheritedState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabling
        case disabled
        case other(String)
    }
}

extension Cloudflare.OrganizationPoliciesPolicySummary {
    public enum LocalState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabling
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsUserTenantAllocation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Cloudflare.OrganizationsUserTenantAllocationValue

        public init(type: String, value: Cloudflare.OrganizationsUserTenantAllocationValue) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotasPerPlan: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.ObservatoryPlanPropertiesInfo?

        public init(value: Cloudflare.ObservatoryPlanPropertiesInfo? = nil) {
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneFeatureScope: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var displayName: String
        public var id: String
        public var scopes: [Cloudflare.OnePermission]

        public init(description: String, displayName: String, id: String, scopes: [Cloudflare.OnePermission]) {
            self.description = description
            self.displayName = displayName
            self.id = id
            self.scopes = scopes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneSelectedGitLabIntegrationConfiguration: Hashable, Sendable, JSON.Coded {
        public var groups: [Cloudflare.OneSelectedGitLabResource]
        public var projects: [Cloudflare.OneSelectedGitLabResource]

        public init(groups: [Cloudflare.OneSelectedGitLabResource], projects: [Cloudflare.OneSelectedGitLabResource]) {
            self.groups = groups
            self.projects = projects
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReportDeviceUpdate: Hashable, Sendable, JSON.Coded {
        public var added: [Cloudflare.RealtimekitPeerReportDevice]?
        public var removed: [Cloudflare.RealtimekitPeerReportDevice]?
        public var timestamp: String?

        public init(added: [Cloudflare.RealtimekitPeerReportDevice]? = nil, removed: [Cloudflare.RealtimekitPeerReportDevice]? = nil, timestamp: String? = nil) {
            self.added = added
            self.removed = removed
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAudioConsumerStatsCumulative: Hashable, Sendable, JSON.Coded {
        public var jitterBufferDelay: Cloudflare.RealtimekitLatencyCumulative?
        public var packetLoss: Cloudflare.RealtimekitPacketLossCumulative?
        public var qualityMos: Cloudflare.RealtimekitPercentileStats?

        public init(
            jitterBufferDelay: Cloudflare.RealtimekitLatencyCumulative? = nil,
            packetLoss: Cloudflare.RealtimekitPacketLossCumulative? = nil,
            qualityMos: Cloudflare.RealtimekitPercentileStats? = nil
        ) {
            self.jitterBufferDelay = jitterBufferDelay
            self.packetLoss = packetLoss
            self.qualityMos = qualityMos
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAudioProducerStatsCumulative: Hashable, Sendable, JSON.Coded {
        public var packetLoss: Cloudflare.RealtimekitPacketLossCumulative?
        public var qualityMos: Cloudflare.RealtimekitPercentileStats?
        public var rtt: Cloudflare.RealtimekitLatencyCumulative?

        public init(packetLoss: Cloudflare.RealtimekitPacketLossCumulative? = nil, qualityMos: Cloudflare.RealtimekitPercentileStats? = nil, rtt: Cloudflare.RealtimekitLatencyCumulative? = nil) {
            self.packetLoss = packetLoss
            self.qualityMos = qualityMos
            self.rtt = rtt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitVideoConsumerStatsCumulative: Hashable, Sendable, JSON.Coded {
        public var framePerSecond: Cloudflare.RealtimekitPercentileStats?
        public var frameWidth: Cloudflare.RealtimekitPercentileStats?
        public var issues: Cloudflare.RealtimekitVideoConsumerStatsCumulative.Issues?
        public var jitterBufferDelay: Cloudflare.RealtimekitLatencyCumulative?
        public var keyFramesDecodedFraction: Double?
        public var packetLoss: Cloudflare.RealtimekitPacketLossCumulative?
        public var qualityMos: Cloudflare.RealtimekitPercentileStats?

        public init(
            framePerSecond: Cloudflare.RealtimekitPercentileStats? = nil,
            frameWidth: Cloudflare.RealtimekitPercentileStats? = nil,
            issues: Cloudflare.RealtimekitVideoConsumerStatsCumulative.Issues? = nil,
            jitterBufferDelay: Cloudflare.RealtimekitLatencyCumulative? = nil,
            keyFramesDecodedFraction: Double? = nil,
            packetLoss: Cloudflare.RealtimekitPacketLossCumulative? = nil,
            qualityMos: Cloudflare.RealtimekitPercentileStats? = nil
        ) {
            self.framePerSecond = framePerSecond
            self.frameWidth = frameWidth
            self.issues = issues
            self.jitterBufferDelay = jitterBufferDelay
            self.keyFramesDecodedFraction = keyFramesDecodedFraction
            self.packetLoss = packetLoss
            self.qualityMos = qualityMos
        }
    }
}

extension Cloudflare.RealtimekitVideoConsumerStatsCumulative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var lagFraction: Double?
        public var noVideoFraction: Double?
        public var poorResolutionFraction: Double?

        public init(lagFraction: Double? = nil, noVideoFraction: Double? = nil, poorResolutionFraction: Double? = nil) {
            self.lagFraction = lagFraction
            self.noVideoFraction = noVideoFraction
            self.poorResolutionFraction = poorResolutionFraction
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitVideoProducerStatsCumulative: Hashable, Sendable, JSON.Coded {
        public var framePerSecond: Cloudflare.RealtimekitPercentileStats?
        public var frameWidth: Cloudflare.RealtimekitPercentileStats?
        public var highNegativeFeedbackFraction: Double?
        public var issues: Cloudflare.RealtimekitVideoProducerStatsCumulative.Issues?
        public var keyFramesEncodedFraction: Double?
        public var packetLoss: Cloudflare.RealtimekitPacketLossCumulative?
        public var qualityMos: Cloudflare.RealtimekitPercentileStats?
        public var rtt: Cloudflare.RealtimekitLatencyCumulative?

        public init(
            framePerSecond: Cloudflare.RealtimekitPercentileStats? = nil,
            frameWidth: Cloudflare.RealtimekitPercentileStats? = nil,
            highNegativeFeedbackFraction: Double? = nil,
            issues: Cloudflare.RealtimekitVideoProducerStatsCumulative.Issues? = nil,
            keyFramesEncodedFraction: Double? = nil,
            packetLoss: Cloudflare.RealtimekitPacketLossCumulative? = nil,
            qualityMos: Cloudflare.RealtimekitPercentileStats? = nil,
            rtt: Cloudflare.RealtimekitLatencyCumulative? = nil
        ) {
            self.framePerSecond = framePerSecond
            self.frameWidth = frameWidth
            self.highNegativeFeedbackFraction = highNegativeFeedbackFraction
            self.issues = issues
            self.keyFramesEncodedFraction = keyFramesEncodedFraction
            self.packetLoss = packetLoss
            self.qualityMos = qualityMos
            self.rtt = rtt
        }
    }
}

extension Cloudflare.RealtimekitVideoProducerStatsCumulative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var bandwidthQualityLimitationFraction: Double?
        public var cpuQualityLimitationFraction: Double?
        public var noVideoFraction: Double?
        public var poorResolutionFraction: Double?
        public var qualityLimitationFraction: Double?

        public init(
            bandwidthQualityLimitationFraction: Double? = nil,
            cpuQualityLimitationFraction: Double? = nil,
            noVideoFraction: Double? = nil,
            poorResolutionFraction: Double? = nil,
            qualityLimitationFraction: Double? = nil
        ) {
            self.bandwidthQualityLimitationFraction = bandwidthQualityLimitationFraction
            self.cpuQualityLimitationFraction = cpuQualityLimitationFraction
            self.noVideoFraction = noVideoFraction
            self.poorResolutionFraction = poorResolutionFraction
            self.qualityLimitationFraction = qualityLimitationFraction
        }
    }
}
