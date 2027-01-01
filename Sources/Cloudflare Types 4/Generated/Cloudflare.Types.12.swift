public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryDnsTsig: Hashable, Sendable, JSON.Coded {
        public var algo: String
        public var id: String
        public var name: String
        public var secret: String

        public init(algo: String, id: String, name: String, secret: String) {
            self.algo = algo
            self.id = id
            self.name = name
            self.secret = secret
        }
    }
}

extension Cloudflare.SecondaryDnsTsig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "algo": algo as Any,
                "id": id as Any,
                "name": name as Any,
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsStoreSecretObject: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var status: Cloudflare.SecretsStoreSecretObject.Status
        public var storeId: String
        public var comment: String?
        public var scopes: [Cloudflare.SecretsStoreSecretObject.Scopes]?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            status: Cloudflare.SecretsStoreSecretObject.Status,
            storeId: String,
            comment: String? = nil,
            scopes: [Cloudflare.SecretsStoreSecretObject.Scopes]? = nil
        ) {
            self.created = created
            self.id = id
            self.modified = modified
            self.name = name
            self.status = status
            self.storeId = storeId
            self.comment = comment
            self.scopes = scopes
        }
    }
}

extension Cloudflare.SecretsStoreSecretObject.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "ai_gateway": .aiGateway
            case "dex": .dex
            case "access": .access
            case "containers": .containers
            case "websearch": .websearch
            case "agents": .agents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .aiGateway: "ai_gateway"
        case .dex: "dex"
        case .access: "access"
        case .containers: "containers"
        case .websearch: "websearch"
        case .agents: "agents"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecretsStoreSecretObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecretsStoreSecretObject {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case aiGateway
        case dex
        case access
        case containers
        case websearch
        case agents
        case other(String)
    }
}

extension Cloudflare.SecretsStoreSecretObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case deleted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsStoreStoreObject: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var accountId: String?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, accountId: String? = nil) {
            self.created = created
            self.id = id
            self.modified = modified
            self.name = name
            self.accountId = accountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterAuditLog: Hashable, Sendable, JSON.Coded {
        public var changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var changedBy: String?
        public var currentValue: String?
        public var fieldChanged: Cloudflare.SecurityCenterAuditLog.FieldChanged?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var issueId: String?
        public var previousValue: String?
        public var rationale: String?
        public var zoneId: Int64?

        public init(
            changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            changedBy: String? = nil,
            currentValue: String? = nil,
            fieldChanged: Cloudflare.SecurityCenterAuditLog.FieldChanged? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            issueId: String? = nil,
            previousValue: String? = nil,
            rationale: String? = nil,
            zoneId: Int64? = nil
        ) {
            self.changedAt = changedAt
            self.changedBy = changedBy
            self.currentValue = currentValue
            self.fieldChanged = fieldChanged
            self.id = id
            self.issueId = issueId
            self.previousValue = previousValue
            self.rationale = rationale
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare.SecurityCenterAuditLog.FieldChanged {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "status": .status
            case "user_classification": .userClassification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "status"
        case .userClassification: "user_classification"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterAuditLog {
    public enum FieldChanged: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case userClassification
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterScanQuota: Hashable, Sendable, JSON.Coded {
        public var available: Int64
        public var used: Int64

        public init(available: Int64, used: Int64) {
            self.available = available
            self.used = used
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterScanStatusResponse: Hashable, Sendable, JSON.Coded {
        public var scanId: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Cloudflare.SecurityCenterScanStatusResponse.Status

        public init(scanId: String, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, status: Cloudflare.SecurityCenterScanStatusResponse.Status) {
            self.scanId = scanId
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Cloudflare.SecurityCenterScanStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterScanStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterPartnerSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterShadowHost: Hashable, Sendable, JSON.Coded {
        public var criticality: Cloudflare.SecurityCenterShadowHost.Criticality
        public var discoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hostingProvider: String
        public var hostname: String
        public var ipAddress: String
        public var issueCount: Int64?

        public init(
            criticality: Cloudflare.SecurityCenterShadowHost.Criticality,
            discoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hostingProvider: String,
            hostname: String,
            ipAddress: String,
            issueCount: Int64? = nil
        ) {
            self.criticality = criticality
            self.discoveredAt = discoveredAt
            self.hostingProvider = hostingProvider
            self.hostname = hostname
            self.ipAddress = ipAddress
            self.issueCount = issueCount
        }
    }
}

extension Cloudflare.SecurityCenterShadowHost.Criticality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "idle": .idle
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .idle: "idle"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterShadowHost {
    public enum Criticality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case idle
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterPartnerAssetResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var cursor: String?

        public init(count: Int64, perPage: Int64, cursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterShadowZone: Hashable, Sendable, JSON.Coded {
        public var discoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domain: String
        public var shadowHostCount: Int64

        public init(discoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, domain: String, shadowHostCount: Int64) {
            self.discoveredAt = discoveredAt
            self.domain = domain
            self.shadowHostCount = shadowHostCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingV4error: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct ResourceSharingShareExcludedRecipientObject: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(accountId: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.accountId = accountId
            self.created = created
            self.id = id
            self.modified = modified
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareResourceObject: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var meta: JSON
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resourceAccountId: String
        public var resourceId: String
        public var resourceType: Cloudflare.ResourceSharingShareResourceObject.ResourceType
        public var resourceVersion: Int64
        public var status: Cloudflare.ResourceSharingShareResourceObject.Status

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            meta: JSON,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resourceAccountId: String,
            resourceId: String,
            resourceType: Cloudflare.ResourceSharingShareResourceObject.ResourceType,
            resourceVersion: Int64,
            status: Cloudflare.ResourceSharingShareResourceObject.Status
        ) {
            self.created = created
            self.id = id
            self.meta = meta
            self.modified = modified
            self.resourceAccountId = resourceAccountId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.resourceVersion = resourceVersion
            self.status = status
        }
    }
}

extension Cloudflare.ResourceSharingShareResourceObject.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom-ruleset": .customRuleset
            case "gateway-policy": .gatewayPolicy
            case "gateway-destination-ip": .gatewayDestinationIp
            case "gateway-block-page-settings": .gatewayBlockPageSettings
            case "gateway-extended-email-matching": .gatewayExtendedEmailMatching
            case "idp-federation-grant": .idpFederationGrant
            case "trust-grant": .trustGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customRuleset: "custom-ruleset"
        case .gatewayPolicy: "gateway-policy"
        case .gatewayDestinationIp: "gateway-destination-ip"
        case .gatewayBlockPageSettings: "gateway-block-page-settings"
        case .gatewayExtendedEmailMatching: "gateway-extended-email-matching"
        case .idpFederationGrant: "idp-federation-grant"
        case .trustGrant: "trust-grant"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingShareResourceObject.Status {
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

extension Cloudflare.ResourceSharingShareResourceObject {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customRuleset
        case gatewayPolicy
        case gatewayDestinationIp
        case gatewayBlockPageSettings
        case gatewayExtendedEmailMatching
        case idpFederationGrant
        case trustGrant
        case other(String)
    }
}

extension Cloudflare.ResourceSharingShareResourceObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleting
        case deleted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?

        public init(count: Int64? = nil, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagSuggestion: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: Cloudflare.ResourceTaggingTagSuggestion.TypeValue

        public init(text: String, type: Cloudflare.ResourceTaggingTagSuggestion.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare.ResourceTaggingTagSuggestion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "key": .key
            case "value": .value
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .key: "key"
        case .value: "value"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceTaggingTagSuggestion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case key
        case value
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagSuggestionsResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var cursor: String?

        public init(count: Int64, perPage: Int64, cursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagKeySummary: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var values: [String]

        public init(key: String, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingSetTagsRequestAccountLevelWorkerVersion: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public let resourceType: Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion.ResourceType
        public var workerId: String
        public var tags: [String: String]?

        public init(resourceId: String, workerId: String, tags: [String: String]? = nil) {
            self.resourceId = resourceId
            self.workerId = workerId
            self.tags = tags
            self.resourceType = .workerVersion
        }

        private init(resourceId: String, resourceType: Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion.ResourceType, workerId: String, tags: [String: String]?) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.workerId = workerId
            self.tags = tags
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion.ResourceType {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingSetTagsRequestAccountLevelWorkerVersion {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerVersion = "worker_version"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingSetTagsRequestAccountLevelBase: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var resourceType: Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase.ResourceType
        public var tags: [String: String]?

        public init(resourceId: String, resourceType: Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase.ResourceType, tags: [String: String]? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.tags = tags
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_application": .accessApplication
            case "access_group": .accessGroup
            case "access_service_token": .accessServiceToken
            case "account": .account
            case "account_ruleset": .accountRuleset
            case "ai_gateway": .aiGateway
            case "ai_search_instance": .aiSearchInstance
            case "ai_search_namespace": .aiSearchNamespace
            case "alerting_policy": .alertingPolicy
            case "alerting_webhook": .alertingWebhook
            case "app_library_application": .appLibraryApplication
            case "cloudflared_tunnel": .cloudflaredTunnel
            case "cws_deployment": .cwsDeployment
            case "cws_policy": .cwsPolicy
            case "cws_policy_set": .cwsPolicySet
            case "cws_workload": .cwsWorkload
            case "d1_database": .d1Database
            case "device": .device
            case "durable_object_namespace": .durableObjectNamespace
            case "gateway_list": .gatewayList
            case "gateway_rule": .gatewayRule
            case "image": .image
            case "infrastructure_target": .infrastructureTarget
            case "kv_namespace": .kvNamespace
            case "load_balancer_monitor": .loadBalancerMonitor
            case "load_balancer_pool": .loadBalancerPool
            case "namespace_worker": .namespaceWorker
            case "pages_project": .pagesProject
            case "queue": .queue
            case "r2_bucket": .r2Bucket
            case "resource_share": .resourceShare
            case "stream_live_input": .streamLiveInput
            case "stream_video": .streamVideo
            case "vectorize_index": .vectorizeIndex
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessApplication: "access_application"
        case .accessGroup: "access_group"
        case .accessServiceToken: "access_service_token"
        case .account: "account"
        case .accountRuleset: "account_ruleset"
        case .aiGateway: "ai_gateway"
        case .aiSearchInstance: "ai_search_instance"
        case .aiSearchNamespace: "ai_search_namespace"
        case .alertingPolicy: "alerting_policy"
        case .alertingWebhook: "alerting_webhook"
        case .appLibraryApplication: "app_library_application"
        case .cloudflaredTunnel: "cloudflared_tunnel"
        case .cwsDeployment: "cws_deployment"
        case .cwsPolicy: "cws_policy"
        case .cwsPolicySet: "cws_policy_set"
        case .cwsWorkload: "cws_workload"
        case .d1Database: "d1_database"
        case .device: "device"
        case .durableObjectNamespace: "durable_object_namespace"
        case .gatewayList: "gateway_list"
        case .gatewayRule: "gateway_rule"
        case .image: "image"
        case .infrastructureTarget: "infrastructure_target"
        case .kvNamespace: "kv_namespace"
        case .loadBalancerMonitor: "load_balancer_monitor"
        case .loadBalancerPool: "load_balancer_pool"
        case .namespaceWorker: "namespace_worker"
        case .pagesProject: "pages_project"
        case .queue: "queue"
        case .r2Bucket: "r2_bucket"
        case .resourceShare: "resource_share"
        case .streamLiveInput: "stream_live_input"
        case .streamVideo: "stream_video"
        case .vectorizeIndex: "vectorize_index"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestAccountLevelBase {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessApplication
        case accessGroup
        case accessServiceToken
        case account
        case accountRuleset
        case aiGateway
        case aiSearchInstance
        case aiSearchNamespace
        case alertingPolicy
        case alertingWebhook
        case appLibraryApplication
        case cloudflaredTunnel
        case cwsDeployment
        case cwsPolicy
        case cwsPolicySet
        case cwsWorkload
        case d1Database
        case device
        case durableObjectNamespace
        case gatewayList
        case gatewayRule
        case image
        case infrastructureTarget
        case kvNamespace
        case loadBalancerMonitor
        case loadBalancerPool
        case namespaceWorker
        case pagesProject
        case queue
        case r2Bucket
        case resourceShare
        case streamLiveInput
        case streamVideo
        case vectorizeIndex
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringBehavior: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var enabled: Bool
        public var name: String
        public var points: Int64
        public var riskLevel: Cloudflare.RiskScoringBehavior.RiskLevel

        public init(description: String, enabled: Bool, name: String, points: Int64, riskLevel: Cloudflare.RiskScoringBehavior.RiskLevel) {
            self.description = description
            self.enabled = enabled
            self.name = name
            self.points = points
            self.riskLevel = riskLevel
        }
    }
}

extension Cloudflare.RiskScoringBehavior.RiskLevel {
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

extension Cloudflare.RiskScoringBehavior {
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
    public struct RiskScoringResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsZoneReport: Hashable, Sendable, JSON.Coded {
        public var totals: Cloudflare.SpectrumAnalyticsZoneReport.Totals
        public var zoneId: String

        public init(totals: Cloudflare.SpectrumAnalyticsZoneReport.Totals, zoneId: String) {
            self.totals = totals
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare.SpectrumAnalyticsZoneReport.Totals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bandwidth: Hashable, Sendable, JSON.Coded {
        public var all: Double
        public var egress: Double
        public var ingress: Double

        public init(all: Double, egress: Double, ingress: Double) {
            self.all = all
            self.egress = egress
            self.ingress = ingress
        }
    }
}

extension Cloudflare.SpectrumAnalyticsZoneReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.SpectrumAnalyticsZoneReport.Totals.Bandwidth

        public init(bandwidth: Cloudflare.SpectrumAnalyticsZoneReport.Totals.Bandwidth) {
            self.bandwidth = bandwidth
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicesPolicyCertificates: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    public enum SpeedAutomaticPlatformOptimizationValue: Hashable, Sendable, JSON.Coded {
        indirect case off(String)
        indirect case object(Cloudflare.SpeedAutomaticPlatformOptimizationValue.Object)
        case other(JSON)
    }
}

extension Cloudflare.SpeedAutomaticPlatformOptimizationValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["cf", "enabled", "wordpress", "wp_plugin"]) {
                    return .object(try Cloudflare.SpeedAutomaticPlatformOptimizationValue.Object.coder.parse(json: json))
                }
                if json.isString && [.string("off")].contains(json) { return .off(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try String.coder.json(value)
                case .object(let value): try Cloudflare.SpeedAutomaticPlatformOptimizationValue.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpeedAutomaticPlatformOptimizationValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var cf: Bool
        public var enabled: Bool
        public var wordpress: Bool
        public var wpPlugin: Bool
        public var cacheByDeviceType: Bool?
        public var hostnames: [String]?
        public var recheck: Bool?

        public init(cf: Bool, enabled: Bool, wordpress: Bool, wpPlugin: Bool, cacheByDeviceType: Bool? = nil, hostnames: [String]? = nil, recheck: Bool? = nil) {
            self.cf = cf
            self.enabled = enabled
            self.wordpress = wordpress
            self.wpPlugin = wpPlugin
            self.cacheByDeviceType = cacheByDeviceType
            self.hostnames = hostnames
            self.recheck = recheck
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRumSite: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var value: String?

        public init(editable: Bool? = nil, id: String? = nil, value: String? = nil) {
            self.editable = editable
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct SmartTieredCache: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: String?
        public var value: Cloudflare.SmartTieredCache.Value?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: String? = nil, value: Cloudflare.SmartTieredCache.Value? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.SmartTieredCache.Value {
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

extension Cloudflare.SmartTieredCache {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsColumn: Hashable, Sendable, JSON.Coded {
        public var dimensions: [String]?
        public var metrics: Cloudflare.SpectrumAnalyticsColumn.Metrics?

        public init(dimensions: [String]? = nil, metrics: Cloudflare.SpectrumAnalyticsColumn.Metrics? = nil) {
            self.dimensions = dimensions
            self.metrics = metrics
        }
    }
}

extension Cloudflare.SpectrumAnalyticsColumn.Metrics {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberLists(try JSON.Array(JSON.Array(Double.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .numberLists(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpectrumAnalyticsColumn {
    public enum Metrics: Hashable, Sendable, JSON.Coded {
        indirect case numberList([Double])
        indirect case numberLists([[Double]])
        case other(JSON)
    }
}
