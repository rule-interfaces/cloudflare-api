public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersScriptResponseUpload: Hashable, Sendable, JSON.Coded {
        public var startupTimeMs: Int64
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var handlers: [String]?
        public var hasAssets: Bool?
        public var hasModules: Bool?
        public var id: String?
        public var lastDeployedFrom: String?
        public var logpush: Bool?
        public var migrationTag: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namedHandlers: [Cloudflare.WorkersScriptResponseUpload.NamedHandlers]?
        public var observability: Cloudflare.WorkersObservability2?
        public var placement: Cloudflare.WorkersPlacementInfo?
        public var placementMode: Cloudflare.WorkersScriptResponseUpload.PlacementMode?
        public var placementStatus: Cloudflare.WorkersScriptResponseUpload.PlacementStatus?
        public var tag: String?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: Cloudflare.WorkersScriptResponseUpload.UsageModel?
        public var entryPoint: String?

        public init(
            startupTimeMs: Int64,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            handlers: [String]? = nil,
            hasAssets: Bool? = nil,
            hasModules: Bool? = nil,
            id: String? = nil,
            lastDeployedFrom: String? = nil,
            logpush: Bool? = nil,
            migrationTag: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namedHandlers: [Cloudflare.WorkersScriptResponseUpload.NamedHandlers]? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            placement: Cloudflare.WorkersPlacementInfo? = nil,
            placementMode: Cloudflare.WorkersScriptResponseUpload.PlacementMode? = nil,
            placementStatus: Cloudflare.WorkersScriptResponseUpload.PlacementStatus? = nil,
            tag: String? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: Cloudflare.WorkersScriptResponseUpload.UsageModel? = nil,
            entryPoint: String? = nil
        ) {
            self.startupTimeMs = startupTimeMs
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.createdOn = createdOn
            self.etag = etag
            self.exports = exports
            self.handlers = handlers
            self.hasAssets = hasAssets
            self.hasModules = hasModules
            self.id = id
            self.lastDeployedFrom = lastDeployedFrom
            self.logpush = logpush
            self.migrationTag = migrationTag
            self.modifiedOn = modifiedOn
            self.namedHandlers = namedHandlers
            self.observability = observability
            self.placement = placement
            self.placementMode = placementMode
            self.placementStatus = placementStatus
            self.tag = tag
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
            self.entryPoint = entryPoint
        }
    }
}

extension Cloudflare.WorkersScriptResponseUpload.PlacementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "smart": .smart
            case "targeted": .targeted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smart: "smart"
        case .targeted: "targeted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseUpload.PlacementStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "UNSUPPORTED_APPLICATION": .unsupportedApplication
            case "INSUFFICIENT_INVOCATIONS": .insufficientInvocations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .unsupportedApplication: "UNSUPPORTED_APPLICATION"
        case .insufficientInvocations: "INSUFFICIENT_INVOCATIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseUpload.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "bundled": .bundled
            case "unbound": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseUpload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedHandlers: Hashable, Sendable, JSON.Coded {
        public var handlers: [String]?
        public var name: String?

        public init(handlers: [String]? = nil, name: String? = nil) {
            self.handlers = handlers
            self.name = name
        }
    }
}

extension Cloudflare.WorkersScriptResponseUpload {
    public enum PlacementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smart
        case targeted
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponseUpload {
    public enum PlacementStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case unsupportedApplication
        case insufficientInvocations
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponseUpload {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct WorkersObservabilityQuery: Hashable, Sendable, JSON.Coded {
        public var adhoc: Bool
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var name: String
        public var parameters: Cloudflare.Parameters
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedBy")
        public var updatedBy: String
        public var description: String?

        public init(
            adhoc: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            id: String,
            name: String,
            parameters: Cloudflare.Parameters,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: String,
            description: String? = nil
        ) {
            self.adhoc = adhoc
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.name = name
            self.parameters = parameters
            self.updated = updated
            self.updatedBy = updatedBy
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersScriptResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersScriptResponseCollection.Success
        public var result: [Cloudflare.WorkersScriptResponseCollection.Result]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersScriptResponseCollection.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.WorkersScriptResponseCollection.Success,
            result: [Cloudflare.WorkersScriptResponseCollection.Result]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Success {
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

extension Cloudflare.WorkersScriptResponseCollection.Result.PlacementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "smart": .smart
            case "targeted": .targeted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .smart: "smart"
        case .targeted: "targeted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result.PlacementStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "UNSUPPORTED_APPLICATION": .unsupportedApplication
            case "INSUFFICIENT_INVOCATIONS": .insufficientInvocations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .unsupportedApplication: "UNSUPPORTED_APPLICATION"
        case .insufficientInvocations: "INSUFFICIENT_INVOCATIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "bundled": .bundled
            case "unbound": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedHandlers: Hashable, Sendable, JSON.Coded {
        public var handlers: [String]?
        public var name: String?

        public init(handlers: [String]? = nil, name: String? = nil) {
            self.handlers = handlers
            self.name = name
        }
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result {
    public enum PlacementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case smart
        case targeted
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result {
    public enum PlacementStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case unsupportedApplication
        case insufficientInvocations
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponseCollection.Result {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare.WorkersScriptResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.WorkersScriptResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var handlers: [String]?
        public var hasAssets: Bool?
        public var hasModules: Bool?
        public var id: String?
        public var lastDeployedFrom: String?
        public var logpush: Bool?
        public var migrationTag: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namedHandlers: [Cloudflare.WorkersScriptResponseCollection.Result.NamedHandlers]?
        public var observability: Cloudflare.WorkersObservability2?
        public var placement: Cloudflare.WorkersPlacementInfo?
        public var placementMode: Cloudflare.WorkersScriptResponseCollection.Result.PlacementMode?
        public var placementStatus: Cloudflare.WorkersScriptResponseCollection.Result.PlacementStatus?
        public var tag: String?
        public var tags: [String]?
        public var tailConsumers: [Cloudflare.WorkersTailConsumersScript]?
        public var usageModel: Cloudflare.WorkersScriptResponseCollection.Result.UsageModel?
        public var routes: [Cloudflare.WorkersRoute]?

        public init(
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            handlers: [String]? = nil,
            hasAssets: Bool? = nil,
            hasModules: Bool? = nil,
            id: String? = nil,
            lastDeployedFrom: String? = nil,
            logpush: Bool? = nil,
            migrationTag: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namedHandlers: [Cloudflare.WorkersScriptResponseCollection.Result.NamedHandlers]? = nil,
            observability: Cloudflare.WorkersObservability2? = nil,
            placement: Cloudflare.WorkersPlacementInfo? = nil,
            placementMode: Cloudflare.WorkersScriptResponseCollection.Result.PlacementMode? = nil,
            placementStatus: Cloudflare.WorkersScriptResponseCollection.Result.PlacementStatus? = nil,
            tag: String? = nil,
            tags: [String]? = nil,
            tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil,
            usageModel: Cloudflare.WorkersScriptResponseCollection.Result.UsageModel? = nil,
            routes: [Cloudflare.WorkersRoute]? = nil
        ) {
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.createdOn = createdOn
            self.etag = etag
            self.exports = exports
            self.handlers = handlers
            self.hasAssets = hasAssets
            self.hasModules = hasModules
            self.id = id
            self.lastDeployedFrom = lastDeployedFrom
            self.logpush = logpush
            self.migrationTag = migrationTag
            self.modifiedOn = modifiedOn
            self.namedHandlers = namedHandlers
            self.observability = observability
            self.placement = placement
            self.placementMode = placementMode
            self.placementStatus = placementStatus
            self.tag = tag
            self.tags = tags
            self.tailConsumers = tailConsumers
            self.usageModel = usageModel
            self.routes = routes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEventClustersResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.RiskScoringRiskEventClustersResponse.Success
        public var result: Cloudflare.RiskScoringRiskEventClusters?
        public var resultInfo: Cloudflare.RiskScoringResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.RiskScoringRiskEventClusters? = nil, resultInfo: Cloudflare.RiskScoringResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.RiskScoringRiskEventClustersResponse.Success,
            result: Cloudflare.RiskScoringRiskEventClusters?,
            resultInfo: Cloudflare.RiskScoringResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RiskScoringRiskEventClustersResponse.Success {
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

extension Cloudflare.RiskScoringRiskEventClustersResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseCategoryName: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsCategoryName]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsCategoryName]? = nil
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
    public struct CwsResponseCategoryVersion: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsCategoryVersion
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsCategoryVersion, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CwsPageResponseCategoryVersionSummary: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsCategoryVersionSummary]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsCategoryVersionSummary]? = nil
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
    public struct CwsPageResponseCategoryApplication: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.CwsResultInfo
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?
        public var result: [Cloudflare.CwsCategoryApplication]?

        public init(
            resultInfo: Cloudflare.CwsResultInfo,
            success: Bool,
            errors: [Cloudflare.CwsResponseMessage]? = nil,
            messages: [Cloudflare.CwsResponseMessage]? = nil,
            result: [Cloudflare.CwsCategoryApplication]? = nil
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
    public struct CwsResponseFilterSchema: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CwsFilterSchema
        public var success: Bool
        public var errors: [Cloudflare.CwsResponseMessage]?
        public var messages: [Cloudflare.CwsResponseMessage]?

        public init(result: Cloudflare.CwsFilterSchema, success: Bool, errors: [Cloudflare.CwsResponseMessage]? = nil, messages: [Cloudflare.CwsResponseMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionMembershipResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionMembershipResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamMembership]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamMembership]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionMembershipResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamMembership]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionMembershipResponse.Success {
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

extension Cloudflare.IamCollectionMembershipResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyDetailResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesPolicyDetail
        public let success: Cloudflare.OrganizationPoliciesPolicyDetailResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesPolicyDetail) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesPolicyDetail, success: Cloudflare.OrganizationPoliciesPolicyDetailResponse.Success) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyDetailResponse.Success {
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

extension Cloudflare.OrganizationPoliciesPolicyDetailResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesPolicyCollection
        public let success: Cloudflare.OrganizationPoliciesPolicyCollectionResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesPolicyCollection) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.OrganizationPoliciesError],
            result: Cloudflare.OrganizationPoliciesPolicyCollection,
            success: Cloudflare.OrganizationPoliciesPolicyCollectionResponse.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyCollectionResponse.Success {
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

extension Cloudflare.OrganizationPoliciesPolicyCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAiBotsSummaryByUserAgentReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAiBotsSummaryByUserAgentReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: [String: String]

        public init(meta: Cloudflare.Meta4, summary0: [String: String]) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAiBotsTimeseriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAiBotsTimeseriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAiBotsTimeseriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAiBotsTimeseriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Rest
        public var additional: [String: Cloudflare.Result52]

        public init(meta: Cloudflare.Meta5, additional: [String: Cloudflare.Result52] = [:]) {
            self.meta = meta
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAiBotsTimeseriesGroupByUserAgentReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}
