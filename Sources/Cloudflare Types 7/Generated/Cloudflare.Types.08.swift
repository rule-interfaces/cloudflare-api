public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAppConfigSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicAppConfig
        public let success: Cloudflare.MagicAppConfigSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAppConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicAppConfig, success: Cloudflare.MagicAppConfigSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAppConfigSingleResponse.Success {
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

extension Cloudflare.MagicAppConfigSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRoutedSubnet: Hashable, Sendable, JSON.Coded {
        public var nextHop: String
        public var prefix: String
        public var nat: Cloudflare.MagicNat?

        public init(nextHop: String, prefix: String, nat: Cloudflare.MagicNat? = nil) {
            self.nextHop = nextHop
            self.prefix = prefix
            self.nat = nat
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicNetflowConfigSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicNetflowConfig
        public let success: Cloudflare.MagicNetflowConfigSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicNetflowConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicNetflowConfig, success: Cloudflare.MagicNetflowConfigSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicNetflowConfigSingleResponse.Success {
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

extension Cloudflare.MagicNetflowConfigSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryUploadCredentials
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmRulesCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicVisibilityMnmMnmRule?]
        public let success: Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Success
        public var resultInfo: Cloudflare.MagicVisibilityMnmResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityMnmMnmRule?],
            resultInfo: Cloudflare.MagicVisibilityMnmResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityMnmMnmRule?],
            success: Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Success,
            resultInfo: Cloudflare.MagicVisibilityMnmResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Success {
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

extension Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct MagicVisibilityMnmMnmRuleAdvertisementSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse.Success
        public var result: Cloudflare.MagicVisibilityMnmMnmRuleAdvertisableResponse?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicVisibilityMnmMnmRuleAdvertisableResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse.Success,
            result: Cloudflare.MagicVisibilityMnmMnmRuleAdvertisableResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct MagicVisibilityMnmMnmRulesSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Success
        public var result: Cloudflare.MagicVisibilityMnmMnmRule?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicVisibilityMnmMnmRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Success,
            result: Cloudflare.MagicVisibilityMnmMnmRule?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmVpcFlowsSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: String
        public let success: Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: String) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: String, success: Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errors": errors as Any,
                "messages": messages as Any,
                "result": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationEligibilityResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationMonetizationEligibilityResponse.Success
        public var result: Cloudflare.MonetizationMonetizationEligibilityResult

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationMonetizationEligibilityResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationMonetizationEligibilityResponse.Success,
            result: Cloudflare.MonetizationMonetizationEligibilityResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationMonetizationEligibilityResponse.Success {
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

extension Cloudflare.MonetizationMonetizationEligibilityResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationAccountEligibilityCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.Success
        public var result: Cloudflare.MonetizationMonetizationEligibilityResult

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationMonetizationEligibilityResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.Success,
            result: Cloudflare.MonetizationMonetizationEligibilityResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse.Success {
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

extension Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsOwnershipSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse
        public let success: Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse,
            success: Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsOwnershipCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse]
        public let success: Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection.Success
        public var resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse],
            resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityPcapsPcapsOwnershipResponse],
            success: Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection.Success,
            resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection.Success {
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

extension Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.CloudflarePipelinesPipelineExtended
        public var success: Bool

        public init(result: Cloudflare.CloudflarePipelinesPipelineExtended, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var authentication: Bool
        public var enabled: Bool
        public var cors: Cloudflare.Cors?

        public init(authentication: Bool, enabled: Bool, cors: Cloudflare.Cors? = nil) {
            self.authentication = authentication
            self.enabled = enabled
            self.cors = cors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata6: Hashable, Sendable, JSON.Coded {
        public var metrics: Cloudflare.MqQueueMetrics?

        public init(metrics: Cloudflare.MqQueueMetrics? = nil) {
            self.metrics = metrics
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemRedirectComment: Hashable, Sendable, JSON.Coded {
        public var redirect: Cloudflare.ListsItemRedirect
        public var comment: String?

        public init(redirect: Cloudflare.ListsItemRedirect, comment: String? = nil) {
            self.redirect = redirect
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemHostnameComment: Hashable, Sendable, JSON.Coded {
        public var hostname: Cloudflare.ListsItemHostname
        public var comment: String?

        public init(hostname: Cloudflare.ListsItemHostname, comment: String? = nil) {
            self.hostname = hostname
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListsAsyncResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.ListsAsyncOperation
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsListsAsyncResponse.Success

        public init(result: Cloudflare.ListsAsyncOperation, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(result: Cloudflare.ListsAsyncOperation, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ListsListsAsyncResponse.Success) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsListsAsyncResponse.Success {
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

extension Cloudflare.ListsListsAsyncResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.ListsList]
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsListsResponseCollection.Success

        public init(result: [Cloudflare.ListsList], errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(result: [Cloudflare.ListsList], errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ListsListsResponseCollection.Success) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsListsResponseCollection.Success {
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

extension Cloudflare.ListsListsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.ListsList
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsListResponseCollection.Success

        public init(result: Cloudflare.ListsList, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(result: Cloudflare.ListsList, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ListsListResponseCollection.Success) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsListResponseCollection.Success {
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

extension Cloudflare.ListsListResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListDeleteResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.ListsListDeleteResponseCollection.Result
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsListDeleteResponseCollection.Success

        public init(result: Cloudflare.ListsListDeleteResponseCollection.Result, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: Cloudflare.ListsListDeleteResponseCollection.Result,
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ListsListDeleteResponseCollection.Success
        ) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsListDeleteResponseCollection.Success {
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

extension Cloudflare.ListsListDeleteResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare.ListsListDeleteResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var schemas: [String]
        @Named("externalId")
        public var externalId: String?
        public var members: [Cloudflare.IamScimGroup.Members]?
        public var meta: Cloudflare.IamScimGroupMeta?

        public init(displayName: String, id: String, schemas: [String], externalId: String? = nil, members: [Cloudflare.IamScimGroup.Members]? = nil, meta: Cloudflare.IamScimGroupMeta? = nil) {
            self.displayName = displayName
            self.id = id
            self.schemas = schemas
            self.externalId = externalId
            self.members = members
            self.meta = meta
        }
    }
}

extension Cloudflare.IamScimGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var display: String?
        public var value: String?

        public init(display: String? = nil, value: String? = nil) {
            self.display = display
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroupPatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Cloudflare.IamScimGroupPatchOperation.Op
        public var path: String?
        public var value: Cloudflare.IamScimGroupPatchOperation.Value?

        public init(op: Cloudflare.IamScimGroupPatchOperation.Op, path: String? = nil, value: Cloudflare.IamScimGroupPatchOperation.Value? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Cloudflare.IamScimGroupPatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimGroupPatchOperation.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Cloudflare.IamScimGroupPatchMemberValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Cloudflare.IamScimGroupPatchMemberValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.IamScimGroupPatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case other(String)
    }
}

extension Cloudflare.IamScimGroupPatchOperation {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case list([Cloudflare.IamScimGroupPatchMemberValue])
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimResourceType: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var id: String
        public var name: String
        public var schema: String
        public var schemas: [String]
        public var description: String?
        public var meta: Cloudflare.IamScimResourceTypeMeta?
        @Named("schemaExtensions")
        public var schemaExtensions: [Cloudflare.IamScimSchemaExtension]?

        public init(
            endpoint: String,
            id: String,
            name: String,
            schema: String,
            schemas: [String],
            description: String? = nil,
            meta: Cloudflare.IamScimResourceTypeMeta? = nil,
            schemaExtensions: [Cloudflare.IamScimSchemaExtension]? = nil
        ) {
            self.endpoint = endpoint
            self.id = id
            self.name = name
            self.schema = schema
            self.schemas = schemas
            self.description = description
            self.meta = meta
            self.schemaExtensions = schemaExtensions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimSchema: Hashable, Sendable, JSON.Coded {
        public var attributes: [Cloudflare.IamScimSchemaAttr]
        public var id: String
        public var name: String
        public var schemas: [String]
        public var description: String?
        public var meta: Cloudflare.IamScimSchemaMeta?

        public init(attributes: [Cloudflare.IamScimSchemaAttr], id: String, name: String, schemas: [String], description: String? = nil, meta: Cloudflare.IamScimSchemaMeta? = nil) {
            self.attributes = attributes
            self.id = id
            self.name = name
            self.schemas = schemas
            self.description = description
            self.meta = meta
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimServiceProviderConfig: Hashable, Sendable, JSON.Coded {
        @Named("authenticationSchemes")
        public var authenticationSchemes: [Cloudflare.IamScimAuthenticationScheme]
        public var bulk: Cloudflare.IamScimBulkFeature
        @Named("changePassword")
        public var changePassword: Cloudflare.IamScimFeature
        public var etag: Cloudflare.IamScimFeature
        public var filter: Cloudflare.IamScimFilterFeature
        public var patch: Cloudflare.IamScimFeature
        public var schemas: [String]
        public var sort: Cloudflare.IamScimFeature
        @Named("documentationUri")
        public var documentationUri: String?

        public init(
            authenticationSchemes: [Cloudflare.IamScimAuthenticationScheme],
            bulk: Cloudflare.IamScimBulkFeature,
            changePassword: Cloudflare.IamScimFeature,
            etag: Cloudflare.IamScimFeature,
            filter: Cloudflare.IamScimFilterFeature,
            patch: Cloudflare.IamScimFeature,
            schemas: [String],
            sort: Cloudflare.IamScimFeature,
            documentationUri: String? = nil
        ) {
            self.authenticationSchemes = authenticationSchemes
            self.bulk = bulk
            self.changePassword = changePassword
            self.etag = etag
            self.filter = filter
            self.patch = patch
            self.schemas = schemas
            self.sort = sort
            self.documentationUri = documentationUri
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimUser: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var id: String
        public var schemas: [String]
        @Named("userName")
        public var userName: Coder::Coder.Text<Email::Email.Address>
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.IamScimUserEmailObject]?
        @Named("externalId")
        public var externalId: String?
        public var groups: [String]?
        public var meta: Cloudflare.IamScimUser.Meta?
        public var name: Cloudflare.IamScimUserNameObject?

        public init(
            active: Bool,
            id: String,
            schemas: [String],
            userName: Coder::Coder.Text<Email::Email.Address>,
            displayName: String? = nil,
            emails: [Cloudflare.IamScimUserEmailObject]? = nil,
            externalId: String? = nil,
            groups: [String]? = nil,
            meta: Cloudflare.IamScimUser.Meta? = nil,
            name: Cloudflare.IamScimUserNameObject? = nil
        ) {
            self.active = active
            self.id = id
            self.schemas = schemas
            self.userName = userName
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.groups = groups
            self.meta = meta
            self.name = name
        }
    }
}

extension Cloudflare.IamScimUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String?

        public init(resourceType: String? = nil) {
            self.resourceType = resourceType
        }
    }
}
