public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRuleApprovalDetailResponse: Hashable, Sendable, JSON.Coded {
        public var approval: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval

        @inline(never)
        public init(approval: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval) {
            self.approval = approval
        }
    }
}

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ChangeType {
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

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ReviewerScope {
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

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.Status {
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

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case delete
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval {
    public enum ReviewerScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case email
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleApprovalDetailResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approval: Hashable, Sendable, JSON.Coded {
        public var auditLogId: Double
        public var canReview: Bool
        public var changeDescription: String
        public var changeType: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ChangeType
        public var id: Double
        public var requestedAt: Double
        public var requestedBy: String
        public var reviewerScope: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ReviewerScope
        public var revisionNumber: Int64
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ruleName: String
        public var status: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.Status
        public var baseRule: Cloudflare.CloudforceOneRulePreview?
        public var cancelledAt: Double?
        public var cancelledBy: String?
        public var commitMessage: String?
        public var compilerWarnings: [Cloudflare.CloudforceOneCompilerWarning]?
        public var currentRule: Cloudflare.CloudforceOneRulePreview?
        public var proposedChanges: Cloudflare.CloudforceOneApprovalProposedChanges?
        public var rejectionReason: String?
        public var reviewedAt: Double?
        public var supersededByApprovalId: Double?
        public var supersedesApprovalId: Double?

        @inline(never)
        public init(
            auditLogId: Double,
            canReview: Bool,
            changeDescription: String,
            changeType: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ChangeType,
            id: Double,
            requestedAt: Double,
            requestedBy: String,
            reviewerScope: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.ReviewerScope,
            revisionNumber: Int64,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ruleName: String,
            status: Cloudflare.CloudforceOneRuleApprovalDetailResponse.Approval.Status,
            baseRule: Cloudflare.CloudforceOneRulePreview? = nil,
            cancelledAt: Double? = nil,
            cancelledBy: String? = nil,
            commitMessage: String? = nil,
            compilerWarnings: [Cloudflare.CloudforceOneCompilerWarning]? = nil,
            currentRule: Cloudflare.CloudforceOneRulePreview? = nil,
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
            self.baseRule = baseRule
            self.cancelledAt = cancelledAt
            self.cancelledBy = cancelledBy
            self.commitMessage = commitMessage
            self.compilerWarnings = compilerWarnings
            self.currentRule = currentRule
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
    public struct CloudforceOneRulesSearchResponse: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var results: [Cloudflare.CloudforceOneRuleSearchResult]
        public var total: Int64
        public var fallback: Bool?
        public var interpreted: Cloudflare.CloudforceOneRulesSearchResponse.Interpreted?

        public init(
            mode: String,
            results: [Cloudflare.CloudforceOneRuleSearchResult],
            total: Int64,
            fallback: Bool? = nil,
            interpreted: Cloudflare.CloudforceOneRulesSearchResponse.Interpreted? = nil
        ) {
            self.mode = mode
            self.results = results
            self.total = total
            self.fallback = fallback
            self.interpreted = interpreted
        }
    }
}

extension Cloudflare.CloudforceOneRulesSearchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interpreted: Hashable, Sendable, JSON.Coded {
        public var retrievalType: String
        public var filters: [String: JSON]?

        public init(retrievalType: String, filters: [String: JSON]? = nil) {
            self.retrievalType = retrievalType
            self.filters = filters
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEditApprovalResponse: Hashable, Sendable, JSON.Coded {
        public var approval: Cloudflare.CloudforceOneEditApprovalResponse.Approval

        public init(approval: Cloudflare.CloudforceOneEditApprovalResponse.Approval) {
            self.approval = approval
        }
    }
}

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval.ChangeType {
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

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval.ReviewerScope {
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

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval.Status {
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

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case delete
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval {
    public enum ReviewerScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case email
        case unresolved
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEditApprovalResponse.Approval {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEditApprovalResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approval: Hashable, Sendable, JSON.Coded {
        public var auditLogId: Double
        public var canReview: Bool
        public var changeDescription: String
        public var changeType: Cloudflare.CloudforceOneEditApprovalResponse.Approval.ChangeType
        public var id: Double
        public var requestedAt: Double
        public var requestedBy: String
        public var reviewerScope: Cloudflare.CloudforceOneEditApprovalResponse.Approval.ReviewerScope
        public var revisionNumber: Int64
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ruleName: String
        public var status: Cloudflare.CloudforceOneEditApprovalResponse.Approval.Status
        public var cancelledAt: Double?
        public var cancelledBy: String?
        public var commitMessage: String?
        public var proposedChanges: Cloudflare.CloudforceOneApprovalProposedChanges?
        public var rejectionReason: String?
        public var reviewedAt: Double?
        public var reviewedBy: String?
        public var sourceAccountId: Int64?
        public var supersededByApprovalId: Double?
        public var supersedesApprovalId: Double?
        public var currentRule: Cloudflare.CloudforceOneRulePreview?

        public init(
            auditLogId: Double,
            canReview: Bool,
            changeDescription: String,
            changeType: Cloudflare.CloudforceOneEditApprovalResponse.Approval.ChangeType,
            id: Double,
            requestedAt: Double,
            requestedBy: String,
            reviewerScope: Cloudflare.CloudforceOneEditApprovalResponse.Approval.ReviewerScope,
            revisionNumber: Int64,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ruleName: String,
            status: Cloudflare.CloudforceOneEditApprovalResponse.Approval.Status,
            cancelledAt: Double? = nil,
            cancelledBy: String? = nil,
            commitMessage: String? = nil,
            proposedChanges: Cloudflare.CloudforceOneApprovalProposedChanges? = nil,
            rejectionReason: String? = nil,
            reviewedAt: Double? = nil,
            reviewedBy: String? = nil,
            sourceAccountId: Int64? = nil,
            supersededByApprovalId: Double? = nil,
            supersedesApprovalId: Double? = nil,
            currentRule: Cloudflare.CloudforceOneRulePreview? = nil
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
            self.reviewedBy = reviewedBy
            self.sourceAccountId = sourceAccountId
            self.supersededByApprovalId = supersededByApprovalId
            self.supersedesApprovalId = supersedesApprovalId
            self.currentRule = currentRule
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRulesListResponse: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.CloudforceOneRulePreview]
        public var total: Double

        public init(rules: [Cloudflare.CloudforceOneRulePreview], total: Double) {
            self.rules = rules
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRulesPreviewListResponse: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.CloudforceOneRulePreview]
        public var total: Double

        public init(rules: [Cloudflare.CloudforceOneRulePreview], total: Double) {
            self.rules = rules
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersListContainerInstances: Hashable, Sendable, JSON.Coded {
        public var instances: [Cloudflare.CcContainerInstance]

        public init(instances: [Cloudflare.CcContainerInstance]) {
            self.instances = instances
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcModifyUserDeploymentConfiguration: Hashable, Sendable, JSON.Coded {
        public var authorizedKeys: [Cloudflare.CcUserSSHPublicKey]?
        public var command: [String]?
        public var entrypoint: [String]?
        public var environmentVariables: [Cloudflare.CcEnvironmentVariable]?
        public var image: String?
        public var instanceType: Cloudflare.CcModifyUserDeploymentConfiguration.InstanceType?
        public var observability: Cloudflare.CcDeploymentObservability?

        public init(
            authorizedKeys: [Cloudflare.CcUserSSHPublicKey]? = nil,
            command: [String]? = nil,
            entrypoint: [String]? = nil,
            environmentVariables: [Cloudflare.CcEnvironmentVariable]? = nil,
            image: String? = nil,
            instanceType: Cloudflare.CcModifyUserDeploymentConfiguration.InstanceType? = nil,
            observability: Cloudflare.CcDeploymentObservability? = nil
        ) {
            self.authorizedKeys = authorizedKeys
            self.command = command
            self.entrypoint = entrypoint
            self.environmentVariables = environmentVariables
            self.image = image
            self.instanceType = instanceType
            self.observability = observability
        }
    }
}

extension Cloudflare.CcModifyUserDeploymentConfiguration.InstanceType {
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

extension Cloudflare.CcModifyUserDeploymentConfiguration {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversAcnsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversAcnsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DnsCustomNameserversCustomNS]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DnsCustomNameserversCustomNS]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversAcnsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DnsCustomNameserversCustomNS]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversAcnsResponseCollection.Success {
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

extension Cloudflare.DnsCustomNameserversAcnsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversAcnsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversAcnsResponseSingle.Success
        public var result: Cloudflare.DnsCustomNameserversCustomNS?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsCustomNameserversCustomNS? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversAcnsResponseSingle.Success,
            result: Cloudflare.DnsCustomNameserversCustomNS?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversAcnsResponseSingle.Success {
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

extension Cloudflare.DnsCustomNameserversAcnsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversEmptyResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [String]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversEmptyResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [String]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversEmptyResponse.Success {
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

extension Cloudflare.DnsCustomNameserversEmptyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomAssetResultList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomPagesCustomAssetResultList.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.CustomPagesCustomAsset]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.CustomPagesCustomAsset]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomPagesCustomAssetResultList.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.CustomPagesCustomAsset]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.CustomPagesCustomAssetResultList.Success {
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

extension Cloudflare.CustomPagesCustomAssetResultList {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomAssetResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomPagesCustomAssetResult.Success
        public var result: Cloudflare.CustomPagesCustomAsset?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomPagesCustomAsset? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CustomPagesCustomAssetResult.Success, result: Cloudflare.CustomPagesCustomAsset?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomPagesCustomAssetResult.Success {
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

extension Cloudflare.CustomPagesCustomAssetResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesPreviewTokenResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomPagesPreviewTokenResult.Success
        public var result: Cloudflare.CustomPagesPreviewToken?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomPagesPreviewToken? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CustomPagesPreviewTokenResult.Success, result: Cloudflare.CustomPagesPreviewToken?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomPagesPreviewTokenResult.Success {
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

extension Cloudflare.CustomPagesPreviewTokenResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomPageResultList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomPagesCustomPageResultList.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.CustomPagesCustomPage]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.CustomPagesCustomPage]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.CustomPagesCustomPageResultList.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.CustomPagesCustomPage]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.CustomPagesCustomPageResultList.Success {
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

extension Cloudflare.CustomPagesCustomPageResultList {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomPageResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.CustomPagesCustomPageResult.Success
        public var result: Cloudflare.CustomPagesCustomPage?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.CustomPagesCustomPage? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.CustomPagesCustomPageResult.Success, result: Cloudflare.CustomPagesCustomPage?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.CustomPagesCustomPageResult.Success {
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

extension Cloudflare.CustomPagesCustomPageResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeploymentGroupReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesDeploymentGroup
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesDeploymentGroup, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringDexResponseCollection.Success
        public var result: [Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringDexResponseCollection.Success,
            result: [Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexResponseCollection.Success {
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

extension Cloudflare.DigitalExperienceMonitoringDexResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Success
        public var result: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Success,
            result: Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexSingleResponse.Success {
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

extension Cloudflare.DigitalExperienceMonitoringDexSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexDeleteResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Success
        public var result: Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Success,
            result: Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection.Success {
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

extension Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DigitalExperienceMonitoringDexDeleteResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dexTests: [Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp]?

        public init(dexTests: [Cloudflare.DigitalExperienceMonitoringDeviceDexTestSchemasHttp]? = nil) {
            self.dexTests = dexTests
        }
    }
}
