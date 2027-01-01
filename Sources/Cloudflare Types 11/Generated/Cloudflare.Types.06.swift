public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWanSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicWan
        public let success: Cloudflare.MagicWanSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan, success: Cloudflare.MagicWanSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicWanSingleResponse.Success {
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

extension Cloudflare.MagicWanSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWanModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicWan
        public let success: Cloudflare.MagicWanModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan, success: Cloudflare.MagicWanModifiedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicWanModifiedResponse.Success {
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

extension Cloudflare.MagicWanModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWanDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicWan
        public let success: Cloudflare.MagicWanDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicWan, success: Cloudflare.MagicWanDeletedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicWanDeletedResponse.Success {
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

extension Cloudflare.MagicWanDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSitesCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicSite]
        public let success: Cloudflare.MagicSitesCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicSite]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicSite], success: Cloudflare.MagicSitesCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSitesCollectionResponse.Success {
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

extension Cloudflare.MagicSitesCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSiteSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSite
        public let success: Cloudflare.MagicSiteSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite, success: Cloudflare.MagicSiteSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSiteSingleResponse.Success {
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

extension Cloudflare.MagicSiteSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSiteModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSite
        public let success: Cloudflare.MagicSiteModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite, success: Cloudflare.MagicSiteModifiedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSiteModifiedResponse.Success {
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

extension Cloudflare.MagicSiteModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSiteDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicSite
        public let success: Cloudflare.MagicSiteDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicSite, success: Cloudflare.MagicSiteDeletedResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicSiteDeletedResponse.Success {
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

extension Cloudflare.MagicSiteDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse.Success
        public var resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo
        public var result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository]

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo,
            result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository]
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse.Success,
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo,
            result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryScanListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse.Success
        public var resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo
        public var result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan]

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo,
            result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan]
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse.Success,
            resultInfo: Cloudflare.ManagedDefenseVulnerabilityDiscoveryResultInfo,
            result: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryScanResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public var messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage]
        public let success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.Success
        public var result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan

        public init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            messages: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryMessage],
            success: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.Success,
            result: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse.Success {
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

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCreateMemberWithPolicies: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var policies: [Cloudflare.IamCreateMemberPolicy]
        public var status: Cloudflare.IamCreateMemberWithPolicies.Status?

        public init(email: String, policies: [Cloudflare.IamCreateMemberPolicy], status: Cloudflare.IamCreateMemberWithPolicies.Status? = nil) {
            self.email = email
            self.policies = policies
            self.status = status
        }
    }
}

extension Cloudflare.IamCreateMemberWithPolicies.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamCreateMemberWithPolicies {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUpdateMemberWithRoles: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var roles: [Cloudflare.IamRole]?
        public var status: Cloudflare.IamUpdateMemberWithRoles.Status?
        public var user: Cloudflare.User?

        public init(id: String? = nil, roles: [Cloudflare.IamRole]? = nil, status: Cloudflare.IamUpdateMemberWithRoles.Status? = nil, user: Cloudflare.User? = nil) {
            self.id = id
            self.roles = roles
            self.status = status
            self.user = user
        }
    }
}

extension Cloudflare.IamUpdateMemberWithRoles.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamUpdateMemberWithRoles {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUpdateMemberWithPolicies: Hashable, Sendable, JSON.Coded {
        public var policies: [Cloudflare.IamCreateMemberPolicy]

        public init(policies: [Cloudflare.IamCreateMemberPolicy]) {
            self.policies = policies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmConfigSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicVisibilityMnmMnmConfig
        public let success: Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicVisibilityMnmMnmConfig) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicVisibilityMnmMnmConfig,
            success: Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Success {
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

extension Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqTokensEnvelope: Hashable, Sendable, JSON.Coded {
        public var issuers: [Cloudflare.MoqCloudflareJwtIssuer]

        public init(issuers: [Cloudflare.MoqCloudflareJwtIssuer]) {
            self.issuers = issuers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOauthClientRotateSecretResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamOauthClientRotateSecretResponse.Success
        public var result: Cloudflare.IamOauthClientRotateSecretResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamOauthClientRotateSecretResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamOauthClientRotateSecretResponse.Success,
            result: Cloudflare.IamOauthClientRotateSecretResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamOauthClientRotateSecretResponse.Success {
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

extension Cloudflare.IamOauthClientRotateSecretResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientSecret": clientSecret.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.IamOauthClientRotateSecretResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamOauthClientRotateSecretResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?

        public init(clientSecret: String? = nil) {
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionOauthClientResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionOauthClientResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamOauthClient]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamOauthClient]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionOauthClientResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamOauthClient]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionOauthClientResponse.Success {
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

extension Cloudflare.IamCollectionOauthClientResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleOauthClientCreateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleOauthClientCreateResponse.Success
        public var result: Cloudflare.IamOauthClientWithSecret?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamOauthClientWithSecret? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleOauthClientCreateResponse.Success, result: Cloudflare.IamOauthClientWithSecret?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleOauthClientCreateResponse.Success {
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

extension Cloudflare.IamSingleOauthClientCreateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleOauthClientResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleOauthClientResponse.Success
        public var result: Cloudflare.IamOauthClient?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamOauthClient? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleOauthClientResponse.Success, result: Cloudflare.IamOauthClient?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleOauthClientResponse.Success {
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

extension Cloudflare.IamSingleOauthClientResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedAuthMethodDetailList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneAuthMethodDetail]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneAuthMethodDetail], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedApplicationListList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneApplicationList]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneApplicationList], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePaginatedOAuthAppListItemList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [String]
        public var result: [Cloudflare.OneOAuthAppListItem]
        public var resultInfo: Cloudflare.ResultInfo7
        public var success: Bool

        public init(errors: [JSON], messages: [String], result: [Cloudflare.OneOAuthAppListItem], resultInfo: Cloudflare.ResultInfo7, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDeployment: Hashable, Sendable, JSON.Coded {
        public var buildConfig: Cloudflare.PagesBuildConfig
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deploymentTrigger: Cloudflare.PagesDeployment.DeploymentTrigger
        public var environment: Cloudflare.PagesDeployment.Environment
        public var id: String
        public var isSkipped: Bool
        public var latestStage: Cloudflare.PagesStage
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var projectId: String
        public var projectName: String
        public var shortId: String
        public var source: Cloudflare.PagesSource
        public var stages: [Cloudflare.PagesStage]
        public var url: String
        public var aliases: [String]?
        public var envVars: [String: Cloudflare.PagesDeployment.EnvVars?]?
        public var skipReason: Cloudflare.PagesDeployment.SkipReason?
        public var usesFunctions: Bool?

        @inline(never)
        public init(
            buildConfig: Cloudflare.PagesBuildConfig,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deploymentTrigger: Cloudflare.PagesDeployment.DeploymentTrigger,
            environment: Cloudflare.PagesDeployment.Environment,
            id: String,
            isSkipped: Bool,
            latestStage: Cloudflare.PagesStage,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            projectName: String,
            shortId: String,
            source: Cloudflare.PagesSource,
            stages: [Cloudflare.PagesStage],
            url: String,
            aliases: [String]? = nil,
            envVars: [String: Cloudflare.PagesDeployment.EnvVars?]? = nil,
            skipReason: Cloudflare.PagesDeployment.SkipReason? = nil,
            usesFunctions: Bool? = nil
        ) {
            self.buildConfig = buildConfig
            self.createdOn = createdOn
            self.deploymentTrigger = deploymentTrigger
            self.environment = environment
            self.id = id
            self.isSkipped = isSkipped
            self.latestStage = latestStage
            self.modifiedOn = modifiedOn
            self.projectId = projectId
            self.projectName = projectName
            self.shortId = shortId
            self.source = source
            self.stages = stages
            self.url = url
            self.aliases = aliases
            self.envVars = envVars
            self.skipReason = skipReason
            self.usesFunctions = usesFunctions
        }
    }
}

extension Cloudflare.PagesDeployment.DeploymentTrigger.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github:push": .githubPush
            case "ad_hoc": .adHoc
            case "deploy_hook": .deployHook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .githubPush: "github:push"
        case .adHoc: "ad_hoc"
        case .deployHook: "deploy_hook"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDeployment.DeploymentTrigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var commitDirty: Bool
        public var commitHash: String
        public var commitMessage: String

        public init(branch: String, commitDirty: Bool, commitHash: String, commitMessage: String) {
            self.branch = branch
            self.commitDirty = commitDirty
            self.commitHash = commitHash
            self.commitMessage = commitMessage
        }
    }
}

extension Cloudflare.PagesDeployment.DeploymentTrigger {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case githubPush
        case adHoc
        case deployHook
        case other(String)
    }
}

extension Cloudflare.PagesDeployment.EnvVars {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("plain_text") { return .pagesPlainTextEnvVar(try Cloudflare.PagesPlainTextEnvVar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .pagesSecretTextEnvVar(try Cloudflare.PagesSecretTextEnvVar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pagesPlainTextEnvVar(let value): try Cloudflare.PagesPlainTextEnvVar.coder.json(value)
                case .pagesSecretTextEnvVar(let value): try Cloudflare.PagesSecretTextEnvVar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.PagesDeployment.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDeployment.SkipReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commit_message": .commitMessage
            case "preview_deployments_disabled": .previewDeploymentsDisabled
            case "production_deployments_disabled": .productionDeploymentsDisabled
            case "path_config": .pathConfig
            case "branch_config": .branchConfig
            case "pages_to_workers_conversion": .pagesToWorkersConversion
            case "superseded_queued_build": .supersededQueuedBuild
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commitMessage: "commit_message"
        case .previewDeploymentsDisabled: "preview_deployments_disabled"
        case .productionDeploymentsDisabled: "production_deployments_disabled"
        case .pathConfig: "path_config"
        case .branchConfig: "branch_config"
        case .pagesToWorkersConversion: "pages_to_workers_conversion"
        case .supersededQueuedBuild: "superseded_queued_build"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentTrigger: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.PagesDeployment.DeploymentTrigger.Metadata
        public var type: Cloudflare.PagesDeployment.DeploymentTrigger.TypeValue

        public init(metadata: Cloudflare.PagesDeployment.DeploymentTrigger.Metadata, type: Cloudflare.PagesDeployment.DeploymentTrigger.TypeValue) {
            self.metadata = metadata
            self.type = type
        }
    }
}

extension Cloudflare.PagesDeployment {
    public enum EnvVars: Hashable, Sendable, JSON.Coded {
        indirect case pagesPlainTextEnvVar(Cloudflare.PagesPlainTextEnvVar)
        indirect case pagesSecretTextEnvVar(Cloudflare.PagesSecretTextEnvVar)
        case other(JSON)
    }
}

extension Cloudflare.PagesDeployment {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Cloudflare.PagesDeployment {
    public enum SkipReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitMessage
        case previewDeploymentsDisabled
        case productionDeploymentsDisabled
        case pathConfig
        case branchConfig
        case pagesToWorkersConversion
        case supersededQueuedBuild
        case other(String)
    }
}
