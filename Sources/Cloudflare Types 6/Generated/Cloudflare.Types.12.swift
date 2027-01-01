public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventsTimeseriesResult: Hashable, Sendable, JSON.Coded {
        public var resolution: String
        public var slots: [Cloudflare.BrexExtensionEventsTimeseriesSlot]

        public init(resolution: String, slots: [Cloudflare.BrexExtensionEventsTimeseriesSlot]) {
            self.resolution = resolution
            self.slots = slots
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsSubscription: Hashable, Sendable, JSON.Coded {
        public var app: Cloudflare.BillSubsSubscription.App?
        public var componentValues: [Cloudflare.BillSubsComponentValue]?
        public var currency: String?
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var frequency: Cloudflare.BillSubsSubscription.Frequency?
        public var id: String?
        public var price: Double?
        public var ratePlan: Cloudflare.BillSubsRatePlan?
        public var state: Cloudflare.BillSubsSubscription.State?
        public var zone: Cloudflare.BillSubsSubscription.Zone?

        public init(
            app: Cloudflare.BillSubsSubscription.App? = nil,
            componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
            currency: String? = nil,
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            frequency: Cloudflare.BillSubsSubscription.Frequency? = nil,
            id: String? = nil,
            price: Double? = nil,
            ratePlan: Cloudflare.BillSubsRatePlan? = nil,
            state: Cloudflare.BillSubsSubscription.State? = nil,
            zone: Cloudflare.BillSubsSubscription.Zone? = nil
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

extension Cloudflare.BillSubsSubscription.Frequency {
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

extension Cloudflare.BillSubsSubscription.State {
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

extension Cloudflare.BillSubsSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var installId: String?

        public init(installId: String? = nil) {
            self.installId = installId
        }
    }
}

extension Cloudflare.BillSubsSubscription {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension Cloudflare.BillSubsSubscription {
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

extension Cloudflare.BillSubsSubscription {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRuleSearchResult: Hashable, Sendable, JSON.Coded {
        public var createdAt: Double
        public var createdBy: String
        public var description: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isPublic: Bool
        public var name: String
        public var namespaces: [String]
        public var path: String
        public var updatedAt: Double
        public var updatedBy: String
        public var content: String?
        public var meta: [Cloudflare.CloudforceOneRuleMetaEntry]?
        public var pendingApprovalId: Double?
        public var pendingChange: Cloudflare.CloudforceOnePendingRuleChange?
        public var structuredSource: String?
        public var score: Double?
        public var scoringDetails: Cloudflare.CloudforceOneRuleSearchResult.ScoringDetails?

        public init(
            createdAt: Double,
            createdBy: String,
            description: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isPublic: Bool,
            name: String,
            namespaces: [String],
            path: String,
            updatedAt: Double,
            updatedBy: String,
            content: String? = nil,
            meta: [Cloudflare.CloudforceOneRuleMetaEntry]? = nil,
            pendingApprovalId: Double? = nil,
            pendingChange: Cloudflare.CloudforceOnePendingRuleChange? = nil,
            structuredSource: String? = nil,
            score: Double? = nil,
            scoringDetails: Cloudflare.CloudforceOneRuleSearchResult.ScoringDetails? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.enabled = enabled
            self.id = id
            self.isPublic = isPublic
            self.name = name
            self.namespaces = namespaces
            self.path = path
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.content = content
            self.meta = meta
            self.pendingApprovalId = pendingApprovalId
            self.pendingChange = pendingChange
            self.structuredSource = structuredSource
            self.score = score
            self.scoringDetails = scoringDetails
        }
    }
}

extension Cloudflare.CloudforceOneRuleSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoringDetails: Hashable, Sendable, JSON.Coded {
        public var fusionMethod: String?
        public var keywordRank: Double?
        public var keywordScore: Double?
        public var rerankingScore: Double?
        public var vectorRank: Double?
        public var vectorScore: Double?

        public init(fusionMethod: String? = nil, keywordRank: Double? = nil, keywordScore: Double? = nil, rerankingScore: Double? = nil, vectorRank: Double? = nil, vectorScore: Double? = nil) {
            self.fusionMethod = fusionMethod
            self.keywordRank = keywordRank
            self.keywordScore = keywordScore
            self.rerankingScore = rerankingScore
            self.vectorRank = vectorRank
            self.vectorScore = vectorScore
        }
    }
}

extension Cloudflare {
    public enum CloudforceOneEmailRuleCondition: Hashable, Sendable, JSON.Coded {
        indirect case cloudforceOneEmailRuleScalarCondition(Cloudflare.CloudforceOneEmailRuleScalarCondition)
        indirect case cloudforceOneEmailRuleArrayCondition(Cloudflare.CloudforceOneEmailRuleArrayCondition)
        indirect case cloudforceOneEmailRuleHeaderCondition(Cloudflare.CloudforceOneEmailRuleHeaderCondition)
        indirect case cloudforceOneEmailRuleConditionGroup(Cloudflare.CloudforceOneEmailRuleConditionGroup)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEmailRuleCondition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("header") { return .cloudforceOneEmailRuleHeaderCondition(try Cloudflare.CloudforceOneEmailRuleHeaderCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scalar") { return .cloudforceOneEmailRuleScalarCondition(try Cloudflare.CloudforceOneEmailRuleScalarCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array") { return .cloudforceOneEmailRuleArrayCondition(try Cloudflare.CloudforceOneEmailRuleArrayCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("group") { return .cloudforceOneEmailRuleConditionGroup(try Cloudflare.CloudforceOneEmailRuleConditionGroup.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudforceOneEmailRuleScalarCondition(let value): try Cloudflare.CloudforceOneEmailRuleScalarCondition.coder.json(value)
                case .cloudforceOneEmailRuleArrayCondition(let value): try Cloudflare.CloudforceOneEmailRuleArrayCondition.coder.json(value)
                case .cloudforceOneEmailRuleHeaderCondition(let value): try Cloudflare.CloudforceOneEmailRuleHeaderCondition.coder.json(value)
                case .cloudforceOneEmailRuleConditionGroup(let value): try Cloudflare.CloudforceOneEmailRuleConditionGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDeploymentObservability: Hashable, Sendable, JSON.Coded {
        public var logs: Cloudflare.CcObservabilityLogs?

        public init(logs: Cloudflare.CcObservabilityLogs? = nil) {
            self.logs = logs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcRolloutStep: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64
        public var status: Cloudflare.CcRolloutStep.Status
        public var stepSize: Cloudflare.StepSize
        public var completedAt: String?
        public var reason: String?
        public var startedAt: String?

        public init(
            description: String,
            id: Int64,
            status: Cloudflare.CcRolloutStep.Status,
            stepSize: Cloudflare.StepSize,
            completedAt: String? = nil,
            reason: String? = nil,
            startedAt: String? = nil
        ) {
            self.description = description
            self.id = id
            self.status = status
            self.stepSize = stepSize
            self.completedAt = completedAt
            self.reason = reason
            self.startedAt = startedAt
        }
    }
}

extension Cloudflare.CcRolloutStep.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "progressing": .progressing
            case "reverting": .reverting
            case "completed": .completed
            case "reverted": .reverted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .progressing: "progressing"
        case .reverting: "reverting"
        case .completed: "completed"
        case .reverted: "reverted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcRolloutStep {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case progressing
        case reverting
        case completed
        case reverted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsDomainACL: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var defaultAction: Cloudflare.CwsDomainACL.DefaultAction
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entries: [Cloudflare.CwsDomainACLEntry]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            defaultAction: Cloudflare.CwsDomainACL.DefaultAction,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entries: [Cloudflare.CwsDomainACLEntry]? = nil
        ) {
            self.createdAt = createdAt
            self.defaultAction = defaultAction
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.entries = entries
        }
    }
}

extension Cloudflare.CwsDomainACL.DefaultAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsDomainACL {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsPolicySet: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var tags: [String: String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var policies: [Cloudflare.CwsPolicySetPolicy]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            tags: [String: String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            policies: [Cloudflare.CwsPolicySetPolicy]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.description = description
            self.excludeWorkloadIds = excludeWorkloadIds
            self.includeWorkloadIds = includeWorkloadIds
            self.policies = policies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsRegoMetadata: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Cloudflare.CwsRegoMetadata.Data
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var importPath: String
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Cloudflare.CwsRegoMetadata.Data,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            importPath: String,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdAt = createdAt
            self.data = data
            self.id = id
            self.importPath = importPath
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.CwsRegoMetadata.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.CwsJSONValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CwsRegoMetadata {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.CwsJSONValue])
        indirect case list([Cloudflare.CwsJSONValue])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantNodeBatchResult: Hashable, Sendable, JSON.Coded {
        public var created: [Cloudflare.CwsTenantStructureNode]
        public var deleted: [Cloudflare.CwsDeletedResult]
        public var updated: [Cloudflare.CwsTenantStructureNode]

        public init(created: [Cloudflare.CwsTenantStructureNode], deleted: [Cloudflare.CwsDeletedResult], updated: [Cloudflare.CwsTenantStructureNode]) {
            self.created = created
            self.deleted = deleted
            self.updated = updated
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceDexTestSchemasHttp: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData
        public var enabled: Bool
        public var interval: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]?
        public var targeted: Bool?
        public var testId: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasData,
            enabled: Bool,
            interval: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            targetPolicies: [Cloudflare.DigitalExperienceMonitoringDexTargetPolicy]? = nil,
            targeted: Bool? = nil,
            testId: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.enabled = enabled
            self.interval = interval
            self.name = name
            self.created = created
            self.description = description
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.testId = testId
            self.updated = updated
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsIndicatorFeedMetadata: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: Int64?
        public var isAttributable: Bool?
        public var isDownloadable: Bool?
        public var isPublic: Bool?
        public var lastUploadSummary: Cloudflare.CustomIndicatorFeedsLastUploadSummary?
        public var latestUploadError: String?
        public var latestUploadStatus: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata.LatestUploadStatus?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var providerId: Int64?
        public var providerName: String?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: Int64? = nil,
            isAttributable: Bool? = nil,
            isDownloadable: Bool? = nil,
            isPublic: Bool? = nil,
            lastUploadSummary: Cloudflare.CustomIndicatorFeedsLastUploadSummary? = nil,
            latestUploadError: String? = nil,
            latestUploadStatus: Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata.LatestUploadStatus? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            providerId: Int64? = nil,
            providerName: String? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.isAttributable = isAttributable
            self.isDownloadable = isDownloadable
            self.isPublic = isPublic
            self.lastUploadSummary = lastUploadSummary
            self.latestUploadError = latestUploadError
            self.latestUploadStatus = latestUploadStatus
            self.modifiedOn = modifiedOn
            self.name = name
            self.providerId = providerId
            self.providerName = providerName
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata.LatestUploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Mirroring": .mirroring
            case "Unifying": .unifying
            case "Loading": .loading
            case "Provisioning": .provisioning
            case "Complete": .complete
            case "Error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mirroring: "Mirroring"
        case .unifying: "Unifying"
        case .loading: "Loading"
        case .provisioning: "Provisioning"
        case .complete: "Complete"
        case .error: "Error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadata {
    public enum LatestUploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mirroring
        case unifying
        case loading
        case provisioning
        case complete
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2MonitoredSubscription: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var lag: Cloudflare.CloudflareK2K2ConsumerLag
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var startAt: Cloudflare.StartAt

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            lag: Cloudflare.CloudflareK2K2ConsumerLag,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            startAt: Cloudflare.StartAt
        ) {
            self.createdAt = createdAt
            self.id = id
            self.lag = lag
            self.modifiedAt = modifiedAt
            self.name = name
            self.startAt = startAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2ProductCategory: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var products: [Cloudflare.AaaAuditLogsV2ProductCategoryItem]?
        public var value: String?

        public init(label: String? = nil, products: [Cloudflare.AaaAuditLogsV2ProductCategoryItem]? = nil, value: String? = nil) {
            self.label = label
            self.products = products
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryName: Hashable, Sendable, JSON.Coded {
        public var ancestors: [Cloudflare.CwsCategoryNameAncestor]
        public var name: String
        public var variants: [Cloudflare.CwsCategoryNameVariant]?

        public init(ancestors: [Cloudflare.CwsCategoryNameAncestor], name: String, variants: [Cloudflare.CwsCategoryNameVariant]? = nil) {
            self.ancestors = ancestors
            self.name = name
            self.variants = variants
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryVersion: Hashable, Sendable, JSON.Coded {
        public var bundle: JSON
        public let bundleFormat: Cloudflare.CwsCategoryVersion.BundleFormat
        public var bundleHash: String
        public var categoryCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var definitionCount: Int64
        public var groupCount: Int64
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: [String: Cloudflare.CwsJSONValue]
        public var version: String

        public init(
            bundle: JSON,
            bundleHash: String,
            categoryCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definitionCount: Int64,
            groupCount: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: [String: Cloudflare.CwsJSONValue],
            version: String
        ) {
            self.bundle = bundle
            self.bundleHash = bundleHash
            self.categoryCount = categoryCount
            self.createdAt = createdAt
            self.definitionCount = definitionCount
            self.groupCount = groupCount
            self.id = id
            self.metadata = metadata
            self.version = version
            self.bundleFormat = .v1
        }

        private init(
            bundle: JSON,
            bundleFormat: Cloudflare.CwsCategoryVersion.BundleFormat,
            bundleHash: String,
            categoryCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definitionCount: Int64,
            groupCount: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: [String: Cloudflare.CwsJSONValue],
            version: String
        ) {
            self.bundle = bundle
            self.bundleFormat = bundleFormat
            self.bundleHash = bundleHash
            self.categoryCount = categoryCount
            self.createdAt = createdAt
            self.definitionCount = definitionCount
            self.groupCount = groupCount
            self.id = id
            self.metadata = metadata
            self.version = version
        }
    }
}

extension Cloudflare.CwsCategoryVersion.BundleFormat {
    public var description: String { rawValue }
}

extension Cloudflare.CwsCategoryVersion {
    public enum BundleFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryVersionSummary: Hashable, Sendable, JSON.Coded {
        public let bundleFormat: Cloudflare.CwsCategoryVersionSummary.BundleFormat
        public var bundleHash: String
        public var categoryCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var definitionCount: Int64
        public var groupCount: Int64
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: [String: Cloudflare.CwsJSONValue]
        public var version: String

        public init(
            bundleHash: String,
            categoryCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definitionCount: Int64,
            groupCount: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: [String: Cloudflare.CwsJSONValue],
            version: String
        ) {
            self.bundleHash = bundleHash
            self.categoryCount = categoryCount
            self.createdAt = createdAt
            self.definitionCount = definitionCount
            self.groupCount = groupCount
            self.id = id
            self.metadata = metadata
            self.version = version
            self.bundleFormat = .v1
        }

        private init(
            bundleFormat: Cloudflare.CwsCategoryVersionSummary.BundleFormat,
            bundleHash: String,
            categoryCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definitionCount: Int64,
            groupCount: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: [String: Cloudflare.CwsJSONValue],
            version: String
        ) {
            self.bundleFormat = bundleFormat
            self.bundleHash = bundleHash
            self.categoryCount = categoryCount
            self.createdAt = createdAt
            self.definitionCount = definitionCount
            self.groupCount = groupCount
            self.id = id
            self.metadata = metadata
            self.version = version
        }
    }
}

extension Cloudflare.CwsCategoryVersionSummary.BundleFormat {
    public var description: String { rawValue }
}

extension Cloudflare.CwsCategoryVersionSummary {
    public enum BundleFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsFilterSchema: Hashable, Sendable, JSON.Coded {
        public var policyFields: [Cloudflare.CwsFilterField]?
        public var workloadFields: [Cloudflare.CwsFilterField]?

        public init(policyFields: [Cloudflare.CwsFilterField]? = nil, workloadFields: [Cloudflare.CwsFilterField]? = nil) {
            self.policyFields = policyFields
            self.workloadFields = workloadFields
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2Subscription: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var startAt: Cloudflare.StartAt

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, startAt: Cloudflare.StartAt) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.startAt = startAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBillingHistory: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var amount: Double
        public var currency: String
        public var description: String
        public var id: String
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: String
        public var zone: Cloudflare.BillSubsSchemasZone

        public init(
            action: String,
            amount: Double,
            currency: String,
            description: String,
            id: String,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: String,
            zone: Cloudflare.BillSubsSchemasZone
        ) {
            self.action = action
            self.amount = amount
            self.currency = currency
            self.description = description
            self.id = id
            self.occurredAt = occurredAt
            self.type = type
            self.zone = zone
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpsCommunicationPreferences: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Cloudflare.CpsCommunicationPreferences.Email
        @Named("language-locale")
        public var languageLocale: Cloudflare.CpsCommunicationPreferences.LanguageLocale
        public var preferences: [String: Cloudflare.CpsCustomerPreference]
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: Cloudflare.CpsCommunicationPreferences.Email,
            languageLocale: Cloudflare.CpsCommunicationPreferences.LanguageLocale,
            preferences: [String: Cloudflare.CpsCustomerPreference],
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdOn = createdOn
            self.email = email
            self.languageLocale = languageLocale
            self.preferences = preferences
            self.updatedOn = updatedOn
        }
    }
}

extension Cloudflare.CpsCommunicationPreferences.LanguageLocale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CpsCommunicationPreferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var hardBounce: Bool?
        public var verified: Bool?

        public init(hardBounce: Bool? = nil, verified: Bool? = nil) {
            self.hardBounce = hardBounce
            self.verified = verified
        }
    }
}

extension Cloudflare.CpsCommunicationPreferences {
    public enum LanguageLocale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case other(String)
    }
}
