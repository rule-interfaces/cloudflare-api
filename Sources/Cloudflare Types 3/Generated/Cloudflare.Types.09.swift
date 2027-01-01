public import Cloudflare_Namespace
public import Coder
import Coder_Macros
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
    public struct PostureBaseFindingType: Hashable, Sendable, JSON.Coded {
        public var category: Cloudflare.PostureBaseFindingType.Category
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var severity: Cloudflare.PostureBaseFindingType.Severity
        public var vendor: String
        public var appliesToAllIntegrations: Bool?
        public var assetClass: String?
        public var assetVendor: Cloudflare.PostureBaseFindingType.AssetVendor?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var expression: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var matchCount: Int64?
        public var origin: Cloudflare.PostureBaseFindingType.Origin?
        public var quarantined: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: UInt32?

        public init(
            category: Cloudflare.PostureBaseFindingType.Category,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            severity: Cloudflare.PostureBaseFindingType.Severity,
            vendor: String,
            appliesToAllIntegrations: Bool? = nil,
            assetClass: String? = nil,
            assetVendor: Cloudflare.PostureBaseFindingType.AssetVendor? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            expression: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            matchCount: Int64? = nil,
            origin: Cloudflare.PostureBaseFindingType.Origin? = nil,
            quarantined: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: UInt32? = nil
        ) {
            self.category = category
            self.id = id
            self.name = name
            self.severity = severity
            self.vendor = vendor
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.assetClass = assetClass
            self.assetVendor = assetVendor
            self.createdAt = createdAt
            self.description = description
            self.expression = expression
            self.integrationIds = integrationIds
            self.matchCount = matchCount
            self.origin = origin
            self.quarantined = quarantined
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Cloudflare.PostureBaseFindingType.AssetVendor {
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
            case "MICROSOFT": .microsoft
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
        case .microsoft: "MICROSOFT"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType.Category.Observation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Issue": .issue
            case "Insight": .insight
            case "Activity": .activity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issue: "Issue"
        case .insight: "Insight"
        case .activity: "Activity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType.Category.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaaS": .saaS
            case "Cloud": .cloud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saaS: "SaaS"
        case .cloud: "Cloud"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType.Category.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Content": .content
            case "Posture": .posture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "Content"
        case .posture: "Posture"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType.Category {
    public enum Observation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case insight
        case activity
        case other(String)
    }
}

extension Cloudflare.PostureBaseFindingType.Category {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saaS
        case cloud
        case other(String)
    }
}

extension Cloudflare.PostureBaseFindingType.Category {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case posture
        case other(String)
    }
}

extension Cloudflare.PostureBaseFindingType.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Critical": .critical
            case "High": .high
            case "Medium": .medium
            case "Low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "Critical"
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureBaseFindingType {
    public enum AssetVendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case microsoft
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension Cloudflare.PostureBaseFindingType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Category: Hashable, Sendable, JSON.Coded {
        public var observation: Cloudflare.PostureBaseFindingType.Category.Observation
        public var product: Cloudflare.PostureBaseFindingType.Category.Product
        public var type: Cloudflare.PostureBaseFindingType.Category.TypeValue

        public init(
            observation: Cloudflare.PostureBaseFindingType.Category.Observation,
            product: Cloudflare.PostureBaseFindingType.Category.Product,
            type: Cloudflare.PostureBaseFindingType.Category.TypeValue
        ) {
            self.observation = observation
            self.product = product
            self.type = type
        }
    }
}

extension Cloudflare.PostureBaseFindingType {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case custom
        case other(String)
    }
}

extension Cloudflare.PostureBaseFindingType {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureCustomFindingTypeResponse: Hashable, Sendable, JSON.Coded {
        public var appliesToAllIntegrations: Bool
        public var assetClass: String
        public var assetVendor: Cloudflare.PostureCustomFindingTypeResponse.AssetVendor
        public var category: Cloudflare.PostureCustomFindingTypeResponse.Category
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expression: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var origin: Cloudflare.PostureCustomFindingTypeResponse.Origin
        public var severity: Cloudflare.PostureCustomFindingTypeResponse.Severity
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var vendor: String
        public var version: UInt32
        public var description: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var matchCount: Int64?
        public var quarantined: Bool?

        public init(
            appliesToAllIntegrations: Bool,
            assetClass: String,
            assetVendor: Cloudflare.PostureCustomFindingTypeResponse.AssetVendor,
            category: Cloudflare.PostureCustomFindingTypeResponse.Category,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expression: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            origin: Cloudflare.PostureCustomFindingTypeResponse.Origin,
            severity: Cloudflare.PostureCustomFindingTypeResponse.Severity,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            vendor: String,
            version: UInt32,
            description: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            matchCount: Int64? = nil,
            quarantined: Bool? = nil
        ) {
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.assetClass = assetClass
            self.assetVendor = assetVendor
            self.category = category
            self.createdAt = createdAt
            self.expression = expression
            self.id = id
            self.name = name
            self.origin = origin
            self.severity = severity
            self.updatedAt = updatedAt
            self.vendor = vendor
            self.version = version
            self.description = description
            self.integrationIds = integrationIds
            self.matchCount = matchCount
            self.quarantined = quarantined
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.AssetVendor {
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
            case "MICROSOFT": .microsoft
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
        case .microsoft: "MICROSOFT"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category.Observation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Issue": .issue
            case "Insight": .insight
            case "Activity": .activity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issue: "Issue"
        case .insight: "Insight"
        case .activity: "Activity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaaS": .saaS
            case "Cloud": .cloud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saaS: "SaaS"
        case .cloud: "Cloud"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Content": .content
            case "Posture": .posture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "Content"
        case .posture: "Posture"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category {
    public enum Observation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case insight
        case activity
        case other(String)
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saaS
        case cloud
        case other(String)
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Category {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case posture
        case other(String)
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Critical": .critical
            case "High": .high
            case "Medium": .medium
            case "Low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "Critical"
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse {
    public enum AssetVendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case microsoft
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Category: Hashable, Sendable, JSON.Coded {
        public var observation: Cloudflare.PostureCustomFindingTypeResponse.Category.Observation
        public var product: Cloudflare.PostureCustomFindingTypeResponse.Category.Product
        public var type: Cloudflare.PostureCustomFindingTypeResponse.Category.TypeValue

        public init(
            observation: Cloudflare.PostureCustomFindingTypeResponse.Category.Observation,
            product: Cloudflare.PostureCustomFindingTypeResponse.Category.Product,
            type: Cloudflare.PostureCustomFindingTypeResponse.Category.TypeValue
        ) {
            self.observation = observation
            self.product = product
            self.type = type
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case custom
        case other(String)
    }
}

extension Cloudflare.PostureCustomFindingTypeResponse {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyRemediationActionInput: Hashable, Sendable, JSON.Coded {
        public var remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.remediationTypeId = remediationTypeId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyWebhookActionInput: Hashable, Sendable, JSON.Coded {
        public var webhookConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(webhookConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.webhookConfigId = webhookConfigId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyLogPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String

        public init(name: String, url: String) {
            self.name = name
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct PosturePolicyLogTriggerResponse: Hashable, Sendable, JSON.Coded {
        public var dateDetected: String
        public var findingTypeName: String
        public var instanceAsset: String
        public var integrationName: String
        public var integrationUrl: String
        public var fieldsOfInterest: JSON?

        public init(dateDetected: String, findingTypeName: String, instanceAsset: String, integrationName: String, integrationUrl: String, fieldsOfInterest: JSON? = nil) {
            self.dateDetected = dateDetected
            self.findingTypeName = findingTypeName
            self.instanceAsset = instanceAsset
            self.integrationName = integrationName
            self.integrationUrl = integrationUrl
            self.fieldsOfInterest = fieldsOfInterest
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJobFailure: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(error: String, findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.error = error
            self.findingInstanceId = findingInstanceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookJobFailure: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(error: String, findingInstanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.error = error
            self.findingInstanceId = findingInstanceId
            self.webhookId = webhookId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitEndpointHealthCheckResponse: Hashable, Sendable, JSON.Coded {
        public let checkType: Cloudflare.MagicTransitEndpointHealthCheckResponse.CheckType
        public var endpoint: String
        public var id: String
        public var name: String?

        public init(endpoint: String, id: String, name: String? = nil) {
            self.endpoint = endpoint
            self.id = id
            self.name = name
            self.checkType = .icmp
        }

        private init(checkType: Cloudflare.MagicTransitEndpointHealthCheckResponse.CheckType, endpoint: String, id: String, name: String?) {
            self.checkType = checkType
            self.endpoint = endpoint
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.MagicTransitEndpointHealthCheckResponse.CheckType {
    public var description: String { rawValue }
}

extension Cloudflare.MagicTransitEndpointHealthCheckResponse {
    public enum CheckType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icmp
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceBrowserRun: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.MqEventSourceBrowserRun.TypeValue

        public init() {
            self.type = .browserRun
        }

        private init(type: Cloudflare.MqEventSourceBrowserRun.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.MqEventSourceBrowserRun.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.MqEventSourceBrowserRun {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserRun
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceImages: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceKv: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceR2: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceSuperSlurper: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceVectorize: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceWorkersAiModel: Hashable, Sendable, JSON.Coded {
        public var modelName: String?
        public var type: String?

        public init(modelName: String? = nil, type: String? = nil) {
            self.modelName = modelName
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceWorkersBuildsWorker: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var workerName: String?

        public init(type: String? = nil, workerName: String? = nil) {
            self.type = type
            self.workerName = workerName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceWorkersScript: Hashable, Sendable, JSON.Coded {
        public var scriptTag: String?
        public var type: String?

        public init(scriptTag: String? = nil, type: String? = nil) {
            self.scriptTag = scriptTag
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqEventSourceWorkflowsWorkflow: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var workflowName: String?

        public init(type: String? = nil, workflowName: String? = nil) {
            self.type = type
            self.workflowName = workflowName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesConfig: Hashable, Sendable, JSON.Coded {
        public var flexibleVariants: Bool?
        public var preserveContentCredentials: Bool?

        public init(flexibleVariants: Bool? = nil, preserveContentCredentials: Bool? = nil) {
            self.flexibleVariants = flexibleVariants
            self.preserveContentCredentials = preserveContentCredentials
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImage: Hashable, Sendable, JSON.Coded {
        public var creator: String?
        public var filename: String?
        public var id: String?
        public var meta: JSON?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        public var uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var variants: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?

        public init(
            creator: String? = nil,
            filename: String? = nil,
            id: String? = nil,
            meta: JSON? = nil,
            requireSignedUrls: Bool? = nil,
            uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variants: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil
        ) {
            self.creator = creator
            self.filename = filename
            self.id = id
            self.meta = meta
            self.requireSignedUrls = requireSignedUrls
            self.uploaded = uploaded
            self.variants = variants
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigration: Hashable, Sendable, JSON.Coded {
        @Named("conflictBehaviour")
        public var conflictBehaviour: Cloudflare.ImagesSourcingkitMigration.ConflictBehaviour?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endedAt")
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("excludedContentTypes")
        public var excludedContentTypes: [Cloudflare.ImagesSourcingkitMigration.ExcludedContentTypes]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("imagesPathPrefix")
        public var imagesPathPrefix: String?
        @Named("logStopped")
        public var logStopped: Bool?
        @Named("pathPrefix")
        public var pathPrefix: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("sourceId")
        public var sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.ImagesSourcingkitMigration.Status?

        public init(
            conflictBehaviour: Cloudflare.ImagesSourcingkitMigration.ConflictBehaviour? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludedContentTypes: [Cloudflare.ImagesSourcingkitMigration.ExcludedContentTypes]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            imagesPathPrefix: String? = nil,
            logStopped: Bool? = nil,
            pathPrefix: String? = nil,
            rootDirectory: String? = nil,
            sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.ImagesSourcingkitMigration.Status? = nil
        ) {
            self.conflictBehaviour = conflictBehaviour
            self.createdAt = createdAt
            self.endedAt = endedAt
            self.excludedContentTypes = excludedContentTypes
            self.id = id
            self.imagesPathPrefix = imagesPathPrefix
            self.logStopped = logStopped
            self.pathPrefix = pathPrefix
            self.rootDirectory = rootDirectory
            self.sourceId = sourceId
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigration.ConflictBehaviour {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skip": .skip
            case "overwrite": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "skip"
        case .overwrite: "overwrite"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigration.ExcludedContentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/webp": .imageWebp
            case "image/gif": .imageGif
            case "image/avif": .imageAvif
            case "image/heic": .imageHeic
            case "image/svg+xml": .imageSvgXml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .imagePng: "image/png"
        case .imageWebp: "image/webp"
        case .imageGif: "image/gif"
        case .imageAvif: "image/avif"
        case .imageHeic: "image/heic"
        case .imageSvgXml: "image/svg+xml"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "success": .success
            case "error": .error
            case "aborted": .aborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .success: "success"
        case .error: "error"
        case .aborted: "aborted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigration {
    public enum ConflictBehaviour: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case overwrite
        case other(String)
    }
}

extension Cloudflare.ImagesSourcingkitMigration {
    public enum ExcludedContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageWebp
        case imageGif
        case imageAvif
        case imageHeic
        case imageSvgXml
        case other(String)
    }
}

extension Cloudflare.ImagesSourcingkitMigration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case success
        case error
        case aborted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitMigrationLog: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("logType")
        public var logType: Cloudflare.ImagesSourcingkitMigrationLog.LogType?
        public var msg: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, logType: Cloudflare.ImagesSourcingkitMigrationLog.LogType? = nil, msg: String? = nil) {
            self.createdAt = createdAt
            self.logType = logType
            self.msg = msg
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationLog.LogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "importSkippedUnsupportedContentType": .importSkippedUnsupportedContentType
            case "importSkippedExcludedContentType": .importSkippedExcludedContentType
            case "importSkippedInvalidMedia": .importSkippedInvalidMedia
            case "importErrorRetryExhaustion": .importErrorRetryExhaustion
            case "importSkippedOversized": .importSkippedOversized
            case "migrationErrorFailedContinuation": .migrationErrorFailedContinuation
            case "migrationStart": .migrationStart
            case "migrationAbort": .migrationAbort
            case "migrationError": .migrationError
            case "migrationComplete": .migrationComplete
            case "importSkippedStorageClass": .importSkippedStorageClass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .importSkippedUnsupportedContentType: "importSkippedUnsupportedContentType"
        case .importSkippedExcludedContentType: "importSkippedExcludedContentType"
        case .importSkippedInvalidMedia: "importSkippedInvalidMedia"
        case .importErrorRetryExhaustion: "importErrorRetryExhaustion"
        case .importSkippedOversized: "importSkippedOversized"
        case .migrationErrorFailedContinuation: "migrationErrorFailedContinuation"
        case .migrationStart: "migrationStart"
        case .migrationAbort: "migrationAbort"
        case .migrationError: "migrationError"
        case .migrationComplete: "migrationComplete"
        case .importSkippedStorageClass: "importSkippedStorageClass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ImagesSourcingkitMigrationLog {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case importSkippedUnsupportedContentType
        case importSkippedExcludedContentType
        case importSkippedInvalidMedia
        case importErrorRetryExhaustion
        case importSkippedOversized
        case migrationErrorFailedContinuation
        case migrationStart
        case migrationAbort
        case migrationError
        case migrationComplete
        case importSkippedStorageClass
        case other(String)
    }
}
