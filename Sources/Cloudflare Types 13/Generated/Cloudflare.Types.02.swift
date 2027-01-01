public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationRollout: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var currentConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration
        public var currentVersion: Int64
        public var description: String
        public var health: Cloudflare.CcApplicationHealth
        public var id: String
        public var kind: Cloudflare.CcApplicationRollout.Kind
        public var lastUpdatedAt: String
        public var status: Cloudflare.CcApplicationRollout.Status
        public var strategy: Cloudflare.CcApplicationRollout.Strategy
        public var targetConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration
        public var targetVersion: Int64
        public var percentage: Int64?
        public var progress: Cloudflare.CcApplicationRolloutProgress?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var steps: [Cloudflare.CcRolloutStep]?
        public var versionDistribution: Cloudflare.CcApplicationRollout.VersionDistribution?

        public init(
            createdAt: String,
            currentConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration,
            currentVersion: Int64,
            description: String,
            health: Cloudflare.CcApplicationHealth,
            id: String,
            kind: Cloudflare.CcApplicationRollout.Kind,
            lastUpdatedAt: String,
            status: Cloudflare.CcApplicationRollout.Status,
            strategy: Cloudflare.CcApplicationRollout.Strategy,
            targetConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration,
            targetVersion: Int64,
            percentage: Int64? = nil,
            progress: Cloudflare.CcApplicationRolloutProgress? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            steps: [Cloudflare.CcRolloutStep]? = nil,
            versionDistribution: Cloudflare.CcApplicationRollout.VersionDistribution? = nil
        ) {
            self.createdAt = createdAt
            self.currentConfiguration = currentConfiguration
            self.currentVersion = currentVersion
            self.description = description
            self.health = health
            self.id = id
            self.kind = kind
            self.lastUpdatedAt = lastUpdatedAt
            self.status = status
            self.strategy = strategy
            self.targetConfiguration = targetConfiguration
            self.targetVersion = targetVersion
            self.percentage = percentage
            self.progress = progress
            self.startedAt = startedAt
            self.steps = steps
            self.versionDistribution = versionDistribution
        }
    }
}

extension Cloudflare.CcApplicationRollout.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_auto": .fullAuto
            case "full_manual": .fullManual
            case "durable_objects_auto": .durableObjectsAuto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAuto: "full_auto"
        case .fullManual: "full_manual"
        case .durableObjectsAuto: "durable_objects_auto"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcApplicationRollout.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "progressing": .progressing
            case "completed": .completed
            case "reverted": .reverted
            case "replaced": .replaced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .progressing: "progressing"
        case .completed: "completed"
        case .reverted: "reverted"
        case .replaced: "replaced"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcApplicationRollout.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rolling": .rolling
            case "new_instances": .newInstances
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rolling: "rolling"
        case .newInstances: "new_instances"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcApplicationRollout {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAuto
        case fullManual
        case durableObjectsAuto
        case other(String)
    }
}

extension Cloudflare.CcApplicationRollout {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case progressing
        case completed
        case reverted
        case replaced
        case other(String)
    }
}

extension Cloudflare.CcApplicationRollout {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rolling
        case newInstances
        case other(String)
    }
}

extension Cloudflare.CcApplicationRollout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionDistribution: Hashable, Sendable, JSON.Coded {
        public var currentVersionPercentage: Int64
        public var targetVersionPercentage: Int64

        public init(currentVersionPercentage: Int64, targetVersionPercentage: Int64) {
            self.currentVersionPercentage = currentVersionPercentage
            self.targetVersionPercentage = targetVersionPercentage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseBasicAuthSecretResponse: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsBasicAuthSecretResponse]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsBasicAuthSecretResponse]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseBasicAuthSecretResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsBasicAuthSecretResponse
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsBasicAuthSecretResponse, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseDeletedResult: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsDeletedResult
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsDeletedResult, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseBasicAuthCredential: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsBasicAuthCredential]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsBasicAuthCredential]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseBasicAuthCredential: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsBasicAuthCredential
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsBasicAuthCredential, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseDeployment: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsDeployment]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsDeployment]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseDeployment: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsDeployment
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsDeployment, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseDomainACL: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsDomainACL]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsDomainACL]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseDomainACL: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsDomainACL
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsDomainACL, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponsePolicy: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsPolicy]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsPolicy]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponsePolicy: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsPolicy
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsPolicy, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponsePolicySet: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsPolicySet]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsPolicySet]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponsePolicySet: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsPolicySet
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsPolicySet, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseRegoMetadata: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsRegoMetadata]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsRegoMetadata]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseRegoMetadata: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsRegoMetadata
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsRegoMetadata, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseRegoModule: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsRegoModule]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsRegoModule]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseRegoModule: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsRegoModule
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsRegoModule, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseTenantNodeBatchResult: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsTenantNodeBatchResult
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsTenantNodeBatchResult, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseTenantStructureNode: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsTenantStructureNode]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsTenantStructureNode]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseTenantStructureNode: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsTenantStructureNode
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsTenantStructureNode, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseTenantStructure: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsTenantStructure]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsTenantStructure]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseTenantStructure: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsTenantStructure
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsTenantStructure, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseWorkload: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsWorkload]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsWorkload]? = nil
        ) {
            self.resultInfo = resultInfo
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsResponseWorkload: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsWorkload
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsWorkload, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureCreateAssetRemediationJobsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureCreateAssetRemediationJobsResponse.Errors]
        public var messages: [Cloudflare.PostureCreateAssetRemediationJobsResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureCreateAssetRemediationJobsResponse.Result

        public init(
            errors: [Cloudflare.PostureCreateAssetRemediationJobsResponse.Errors],
            messages: [Cloudflare.PostureCreateAssetRemediationJobsResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureCreateAssetRemediationJobsResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureCreateAssetRemediationJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureCreateAssetRemediationJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureCreateAssetRemediationJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var created: [Cloudflare.PostureAssetRemediationJob]
        public var existing: [Cloudflare.PostureAssetRemediationJob]
        public var failed: [Cloudflare.PostureAssetRemediationJobFailure]

        public init(created: [Cloudflare.PostureAssetRemediationJob], existing: [Cloudflare.PostureAssetRemediationJob], failed: [Cloudflare.PostureAssetRemediationJobFailure]) {
            self.created = created
            self.existing = existing
            self.failed = failed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedContentAssetList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedContentAssetList.Errors]
        public var messages: [Cloudflare.PosturePaginatedContentAssetList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureContentAsset]?

        public init(
            errors: [Cloudflare.PosturePaginatedContentAssetList.Errors],
            messages: [Cloudflare.PosturePaginatedContentAssetList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureContentAsset]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedContentAssetList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedContentAssetList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureFindingResponse.Errors]
        public var messages: [Cloudflare.PostureFindingResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureFinding?

        @inline(never)
        public init(errors: [Cloudflare.PostureFindingResponse.Errors], messages: [Cloudflare.PostureFindingResponse.Messages], success: Bool, result: Cloudflare.PostureFinding? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureFindingResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureFindingResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}
