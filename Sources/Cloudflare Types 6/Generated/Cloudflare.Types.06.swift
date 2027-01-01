public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRuleApprovalsListResponse: Hashable, Sendable, JSON.Coded {
        public var approvals: [Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals]
        public var total: Double

        public init(approvals: [Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals], total: Double) {
            self.approvals = approvals
            self.total = total
        }
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            case "delete": .delete
            case "unresolved": .unresolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .delete: "delete"
        case .unresolved: "unresolved"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ReviewerScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "email": .email
            case "unresolved": .unresolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .email: "email"
        case .unresolved: "unresolved"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case delete
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals {
    public enum ReviewerScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case email
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalsListResponse {
    @Coded(keys: .snake)
    public struct Approvals: Hashable, Sendable, JSON.Coded {
        public var auditLogId: Double
        public var canReview: Bool
        public var changeDescription: String
        public var changeType: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ChangeType
        public var id: Double
        public var requestedAt: Double
        public var requestedBy: String
        public var reviewerScope: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ReviewerScope
        public var revisionNumber: Int64
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ruleName: String
        public var status: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.Status
        public var cancelledAt: Double?
        public var cancelledBy: String?
        public var commitMessage: String?
        public var proposedChanges: Cloudflare.CloudforceOneApprovalProposedChanges?
        public var rejectionReason: String?
        public var reviewedAt: Double?
        public var supersededByApprovalId: Double?
        public var supersedesApprovalId: Double?

        public init(
            auditLogId: Double,
            canReview: Bool,
            changeDescription: String,
            changeType: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ChangeType,
            id: Double,
            requestedAt: Double,
            requestedBy: String,
            reviewerScope: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.ReviewerScope,
            revisionNumber: Int64,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ruleName: String,
            status: Cloudflare.CloudforceOneRuleApprovalsListResponse.Approvals.Status,
            cancelledAt: Double? = nil,
            cancelledBy: String? = nil,
            commitMessage: String? = nil,
            proposedChanges: Cloudflare.CloudforceOneApprovalProposedChanges? = nil,
            rejectionReason: String? = nil,
            reviewedAt: Double? = nil,
            supersededByApprovalId: Double? = nil,
            supersedesApprovalId: Double? = nil
        ) {
            self.auditLogId = auditLogId
            self.canReview = canReview
            self.changeDescription = changeDescription
            self.changeType = changeType
            self.id = id
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.reviewerScope = reviewerScope
            self.revisionNumber = revisionNumber
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.status = status
            self.cancelledAt = cancelledAt
            self.cancelledBy = cancelledBy
            self.commitMessage = commitMessage
            self.proposedChanges = proposedChanges
            self.rejectionReason = rejectionReason
            self.reviewedAt = reviewedAt
            self.supersededByApprovalId = supersededByApprovalId
            self.supersedesApprovalId = supersedesApprovalId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRuleConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [Cloudflare.CloudforceOneEmailRuleCondition]
        public var `operator`: Cloudflare.CloudforceOneEmailRuleConditionGroup.Operator
        public let type: Cloudflare.CloudforceOneEmailRuleConditionGroup.TypeValue

        public init(conditions: [Cloudflare.CloudforceOneEmailRuleCondition], operator: Cloudflare.CloudforceOneEmailRuleConditionGroup.Operator) {
            self.conditions = conditions
            self.`operator` = `operator`
            self.type = .group
        }

        private init(
            conditions: [Cloudflare.CloudforceOneEmailRuleCondition],
            operator: Cloudflare.CloudforceOneEmailRuleConditionGroup.Operator,
            type: Cloudflare.CloudforceOneEmailRuleConditionGroup.TypeValue
        ) {
            self.conditions = conditions
            self.`operator` = `operator`
            self.type = type
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleConditionGroup.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEmailRuleConditionGroup.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEmailRuleConditionGroup {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEmailRuleConditionGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRulePreview: Hashable, Sendable, JSON.Coded {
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
            structuredSource: String? = nil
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
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneTreeResponse: Hashable, Sendable, JSON.Coded {
        public var tree: [Cloudflare.CloudforceOneTreeNode]

        public init(tree: [Cloudflare.CloudforceOneTreeNode]) {
            self.tree = tree
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRule: Hashable, Sendable, JSON.Coded {
        public var content: String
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
        public var meta: [Cloudflare.CloudforceOneRuleMetaEntry]?
        public var pendingApprovalId: Double?
        public var pendingChange: Cloudflare.CloudforceOnePendingRuleChange?
        public var structuredSource: String?

        public init(
            content: String,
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
            meta: [Cloudflare.CloudforceOneRuleMetaEntry]? = nil,
            pendingApprovalId: Double? = nil,
            pendingChange: Cloudflare.CloudforceOnePendingRuleChange? = nil,
            structuredSource: String? = nil
        ) {
            self.content = content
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
            self.meta = meta
            self.pendingApprovalId = pendingApprovalId
            self.pendingChange = pendingChange
            self.structuredSource = structuredSource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirOrganizationProfile: Hashable, Sendable, JSON.Coded {
        public var facts: Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts
        public var schemaVersion: Int64
        public var additionalContext: String?

        public init(facts: Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts, schemaVersion: Int64, additionalContext: String? = nil) {
            self.facts = facts
            self.schemaVersion = schemaVersion
            self.additionalContext = additionalContext
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.ProtectedTargets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "customers": .customers
            case "employees": .employees
            case "executives": .executives
            case "partners": .partners
            case "events": .events
            case "products-infrastructure": .productsInfrastructure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .customers: "customers"
        case .employees: "employees"
        case .executives: "executives"
        case .partners: "partners"
        case .events: "events"
        case .productsInfrastructure: "products-infrastructure"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.Sectors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aerospace": .aerospace
            case "agriculture": .agriculture
            case "automotive": .automotive
            case "chemical": .chemical
            case "commercial": .commercial
            case "communications": .communications
            case "construction": .construction
            case "defense": .defense
            case "education": .education
            case "energy": .energy
            case "entertainment": .entertainment
            case "financial-services": .financialServices
            case "government-local": .governmentLocal
            case "government-national": .governmentNational
            case "government-public-services": .governmentPublicServices
            case "government-regional": .governmentRegional
            case "healthcare": .healthcare
            case "hospitality-leisure": .hospitalityLeisure
            case "infrastructure": .infrastructure
            case "insurance": .insurance
            case "manufacturing": .manufacturing
            case "mining": .mining
            case "non-profit": .nonProfit
            case "pharmaceuticals": .pharmaceuticals
            case "professional-services": .professionalServices
            case "retail": .retail
            case "technology": .technology
            case "telecommunications": .telecommunications
            case "transportation": .transportation
            case "utilities": .utilities
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aerospace: "aerospace"
        case .agriculture: "agriculture"
        case .automotive: "automotive"
        case .chemical: "chemical"
        case .commercial: "commercial"
        case .communications: "communications"
        case .construction: "construction"
        case .defense: "defense"
        case .education: "education"
        case .energy: "energy"
        case .entertainment: "entertainment"
        case .financialServices: "financial-services"
        case .governmentLocal: "government-local"
        case .governmentNational: "government-national"
        case .governmentPublicServices: "government-public-services"
        case .governmentRegional: "government-regional"
        case .healthcare: "healthcare"
        case .hospitalityLeisure: "hospitality-leisure"
        case .infrastructure: "infrastructure"
        case .insurance: "insurance"
        case .manufacturing: "manufacturing"
        case .mining: "mining"
        case .nonProfit: "non-profit"
        case .pharmaceuticals: "pharmaceuticals"
        case .professionalServices: "professional-services"
        case .retail: "retail"
        case .technology: "technology"
        case .telecommunications: "telecommunications"
        case .transportation: "transportation"
        case .utilities: "utilities"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts {
    public enum ProtectedTargets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case customers
        case employees
        case executives
        case partners
        case events
        case productsInfrastructure
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts {
    public enum Sectors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aerospace
        case agriculture
        case automotive
        case chemical
        case commercial
        case communications
        case construction
        case defense
        case education
        case energy
        case entertainment
        case financialServices
        case governmentLocal
        case governmentNational
        case governmentPublicServices
        case governmentRegional
        case healthcare
        case hospitalityLeisure
        case infrastructure
        case insurance
        case manufacturing
        case mining
        case nonProfit
        case pharmaceuticals
        case professionalServices
        case retail
        case technology
        case telecommunications
        case transportation
        case utilities
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Facts: Hashable, Sendable, JSON.Coded {
        public var organizationName: String
        public var brands: [String]?
        public var domains: [String]?
        public var keySuppliers: [Cloudflare.CloudforceOneEventsPirOrganizationReference]?
        public var operatingCountries: [String]?
        public var peers: [Cloudflare.CloudforceOneEventsPirOrganizationReference]?
        public var protectedTargets: [Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.ProtectedTargets]?
        public var sectors: [Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.Sectors]?
        public var technologies: [String]?

        public init(
            organizationName: String,
            brands: [String]? = nil,
            domains: [String]? = nil,
            keySuppliers: [Cloudflare.CloudforceOneEventsPirOrganizationReference]? = nil,
            operatingCountries: [String]? = nil,
            peers: [Cloudflare.CloudforceOneEventsPirOrganizationReference]? = nil,
            protectedTargets: [Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.ProtectedTargets]? = nil,
            sectors: [Cloudflare.CloudforceOneEventsPirOrganizationProfile.Facts.Sectors]? = nil,
            technologies: [String]? = nil
        ) {
            self.organizationName = organizationName
            self.brands = brands
            self.domains = domains
            self.keySuppliers = keySuppliers
            self.operatingCountries = operatingCountries
            self.peers = peers
            self.protectedTargets = protectedTargets
            self.sectors = sectors
            self.technologies = technologies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var counts: Cloudflare.Counts
        public var status: Cloudflare.Content.Status
        public var finishedAt: String?
        public var startedAt: String?

        public init(counts: Cloudflare.Counts, status: Cloudflare.Content.Status, finishedAt: String? = nil, startedAt: String? = nil) {
            self.counts = counts
            self.status = status
            self.finishedAt = finishedAt
            self.startedAt = startedAt
        }
    }
}

extension Cloudflare.Content.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Content {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerInstance: Hashable, Sendable, JSON.Coded {
        public var applicationId: String
        public var id: String
        public var image: String
        public var status: Cloudflare.CcContainerInstanceStatus
        public var configuration: Cloudflare.CcContainerInstanceConfiguration?
        public var lastTermination: Cloudflare.CcContainerInstanceTermination?
        public var location: Cloudflare.CcContainerInstanceLocation?
        public var name: String?
        public var startedAt: String?

        public init(
            applicationId: String,
            id: String,
            image: String,
            status: Cloudflare.CcContainerInstanceStatus,
            configuration: Cloudflare.CcContainerInstanceConfiguration? = nil,
            lastTermination: Cloudflare.CcContainerInstanceTermination? = nil,
            location: Cloudflare.CcContainerInstanceLocation? = nil,
            name: String? = nil,
            startedAt: String? = nil
        ) {
            self.applicationId = applicationId
            self.id = id
            self.image = image
            self.status = status
            self.configuration = configuration
            self.lastTermination = lastTermination
            self.location = location
            self.name = name
            self.startedAt = startedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersModifyApplicationConfiguration: Hashable, Sendable, JSON.Coded {
        public var authorizedKeys: [Cloudflare.CcUserSSHPublicKey]?
        public var wranglerSsh: Cloudflare.CcWranglerSSHConfig?

        public init(authorizedKeys: [Cloudflare.CcUserSSHPublicKey]? = nil, wranglerSsh: Cloudflare.CcWranglerSSHConfig? = nil) {
            self.authorizedKeys = authorizedKeys
            self.wranglerSsh = wranglerSsh
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationObservability: Hashable, Sendable, JSON.Coded {
        public var logs: Cloudflare.CcObservabilityLogs?

        public init(logs: Cloudflare.CcObservabilityLogs? = nil) {
            self.logs = logs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcRolloutStepRequest: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var stepSize: Cloudflare.StepSize

        public init(description: String, stepSize: Cloudflare.StepSize) {
            self.description = description
            self.stepSize = stepSize
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersImageRegistryAuth: Hashable, Sendable, JSON.Coded {
        public var privateCredential: Cloudflare.CcSecretsStoreRef
        public var publicCredential: String

        public init(privateCredential: Cloudflare.CcSecretsStoreRef, publicCredential: String) {
            self.privateCredential = privateCredential
            self.publicCredential = publicCredential
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcAccountUsageResponse: Hashable, Sendable, JSON.Coded {
        public var maximum: Cloudflare.CcAccountUsageMaximum
        public var usage: Cloudflare.CcAccountUsageResources
        public var utilization: Cloudflare.CcAccountUsageUtilization

        public init(maximum: Cloudflare.CcAccountUsageMaximum, usage: Cloudflare.CcAccountUsageResources, utilization: Cloudflare.CcAccountUsageUtilization) {
            self.maximum = maximum
            self.usage = usage
            self.utilization = utilization
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1DatabaseDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var jurisdiction: Cloudflare.D1DatabaseDetailsResponse.Jurisdiction?
        public var name: String?
        public var numTables: Double?
        public var readReplication: Cloudflare.D1ReadReplicationDetailsForResponse?
        public var uuid: String?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            jurisdiction: Cloudflare.D1DatabaseDetailsResponse.Jurisdiction? = nil,
            name: String? = nil,
            numTables: Double? = nil,
            readReplication: Cloudflare.D1ReadReplicationDetailsForResponse? = nil,
            uuid: String? = nil,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.fileSize = fileSize
            self.jurisdiction = jurisdiction
            self.name = name
            self.numTables = numTables
            self.readReplication = readReplication
            self.uuid = uuid
            self.version = version
        }
    }
}

extension Cloudflare.D1DatabaseDetailsResponse.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1DatabaseDetailsResponse {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension Cloudflare {
    public enum D1BatchQuery: Hashable, Sendable, JSON.Coded {
        indirect case d1SingleQuery(Cloudflare.D1SingleQuery)
        indirect case multipleQueries(Cloudflare.D1BatchQuery.MultipleQueries)
        case other(JSON)
    }
}

extension Cloudflare.D1BatchQuery {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["sql"]) { return .d1SingleQuery(try Cloudflare.D1SingleQuery.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["batch"]) { return .multipleQueries(try Cloudflare.D1BatchQuery.MultipleQueries.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .d1SingleQuery(let value): try Cloudflare.D1SingleQuery.coder.json(value)
                case .multipleQueries(let value): try Cloudflare.D1BatchQuery.MultipleQueries.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.D1BatchQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultipleQueries: Hashable, Sendable, JSON.Coded {
        public var batch: [Cloudflare.D1SingleQuery]

        public init(batch: [Cloudflare.D1SingleQuery]) {
            self.batch = batch
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1QueryResultResponse: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.D1QueryMeta?
        public var results: [JSON]?
        public var success: Bool?

        public init(meta: Cloudflare.D1QueryMeta? = nil, results: [JSON]? = nil, success: Bool? = nil) {
            self.meta = meta
            self.results = results
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1RawResultResponse: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.D1QueryMeta?
        public var results: Cloudflare.D1RawResultResponse.Results?
        public var success: Bool?

        public init(meta: Cloudflare.D1QueryMeta? = nil, results: Cloudflare.D1RawResultResponse.Results? = nil, success: Bool? = nil) {
            self.meta = meta
            self.results = results
            self.success = success
        }
    }
}

extension Cloudflare.D1RawResultResponse.Results.Rows {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.D1RawResultResponse.Results {
    public enum Rows: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.D1RawResultResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var columns: [String]?
        public var rows: [[Cloudflare.D1RawResultResponse.Results.Rows]]?

        public init(columns: [String]? = nil, rows: [[Cloudflare.D1RawResultResponse.Results.Rows]]? = nil) {
            self.columns = columns
            self.rows = rows
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1InsightsSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.D1InsightsSettingsResponse.Success
        public var result: Cloudflare.D1InsightsSettingsResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1InsightsSettingsResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.D1InsightsSettingsResponse.Success,
            result: Cloudflare.D1InsightsSettingsResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.D1InsightsSettingsResponse.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.D1InsightsSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.D1InsightsSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var aiEnabled: Bool

        public init(aiEnabled: Bool) {
            self.aiEnabled = aiEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeploymentGroupReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.Email
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.Email, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIpProfileReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesIpProfile
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesIpProfile, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeviceReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var success: Bool
        public var result: JSON?

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], success: Bool, result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRegistrationsReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var success: Bool
        public var result: JSON?
        public var resultInfo: Cloudflare.TeamsDevicesCursorResultInfo?

        public init(
            errors: [Cloudflare.TeamsDevicesV4ResponseMessage],
            messages: [Cloudflare.TeamsDevicesV4ResponseMessage],
            success: Bool,
            result: JSON? = nil,
            resultInfo: Cloudflare.TeamsDevicesCursorResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}
