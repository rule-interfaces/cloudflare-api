public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsDnsResponseSingle.Success
        public var result: Cloudflare.DnsSettingsAccountSettings

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsSettingsAccountSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsSettingsDnsResponseSingle.Success, result: Cloudflare.DnsSettingsAccountSettings) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsDnsResponseSingle.Success {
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

extension Cloudflare.DnsSettingsDnsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingReputationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingReputationResponseSingle.Success
        public var result: Cloudflare.EmailSendingReputationProperties?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingReputationProperties? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailSendingReputationResponseSingle.Success,
            result: Cloudflare.EmailSendingReputationProperties?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingReputationResponseSingle.Success {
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

extension Cloudflare.EmailSendingReputationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldExtractorsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.FieldExtractorsApiError]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.FieldExtractorsExtractorResult
        public let success: Cloudflare.FieldExtractorsSuccessResponse.Success

        public init(errors: [Cloudflare.FieldExtractorsApiError], messages: [Cloudflare.Errors3], result: Cloudflare.FieldExtractorsExtractorResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.FieldExtractorsApiError],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.FieldExtractorsExtractorResult,
            success: Cloudflare.FieldExtractorsSuccessResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FieldExtractorsSuccessResponse.Success {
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

extension Cloudflare.FieldExtractorsSuccessResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallSchemasRule]
        public let success: Cloudflare.FirewallResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallSchemasRule], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallSchemasRule],
            success: Cloudflare.FirewallResponseCollection.Success,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallResponseCollection.Success {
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

extension Cloudflare.FirewallResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallSchemasRule
        public let success: Cloudflare.FirewallResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallSchemasRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallSchemasRule, success: Cloudflare.FirewallResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallResponseSingle.Success {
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

extension Cloudflare.FirewallResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResponseCollection6: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayResponseCollection6.Success
        public var resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?
        public var result: [Cloudflare.ZeroTrustGatewayRules]?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo? = nil,
            result: [Cloudflare.ZeroTrustGatewayRules]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayResponseCollection6.Success,
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?,
            result: [Cloudflare.ZeroTrustGatewayRules]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayResponseCollection6.Success {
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

extension Cloudflare.ZeroTrustGatewayResponseCollection6 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse4: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse4.Success
        public var result: Cloudflare.ZeroTrustGatewayRules?

        @inline(never)
        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayRules? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ZeroTrustGatewaySingleResponse4.Success, result: Cloudflare.ZeroTrustGatewayRules?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse4.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse4 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum HyperdriveHyperdriveConfigCreate: Hashable, Sendable, JSON.Coded {
        indirect case hyperdriveHyperdriveConfigCreateWithOrigin(Cloudflare.HyperdriveHyperdriveConfigCreateWithOrigin)
        indirect case hyperdriveHyperdriveConfigCreateWithIntegration(Cloudflare.HyperdriveHyperdriveConfigCreateWithIntegration)
        case other(JSON)
    }
}

extension Cloudflare.HyperdriveHyperdriveConfigCreate {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "origin"]) {
                    return .hyperdriveHyperdriveConfigCreateWithOrigin(try Cloudflare.HyperdriveHyperdriveConfigCreateWithOrigin.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["name", "integration"]) {
                    return .hyperdriveHyperdriveConfigCreateWithIntegration(try Cloudflare.HyperdriveHyperdriveConfigCreateWithIntegration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hyperdriveHyperdriveConfigCreateWithOrigin(let value): try Cloudflare.HyperdriveHyperdriveConfigCreateWithOrigin.coder.json(value)
                case .hyperdriveHyperdriveConfigCreateWithIntegration(let value): try Cloudflare.HyperdriveHyperdriveConfigCreateWithIntegration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamUserGroup: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var policies: [Cloudflare.IamUserGroup.Policies]?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            policies: [Cloudflare.IamUserGroup.Policies]? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.policies = policies
        }
    }
}

extension Cloudflare.IamUserGroup.Policies.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamUserGroup.Policies {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare.IamUserGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        public var access: Cloudflare.IamUserGroup.Policies.Access?
        public var id: String?
        public var permissionGroups: [Cloudflare.IamPermissionGroup]?
        public var resourceGroups: [Cloudflare.IamResourceGroup]?

        public init(
            access: Cloudflare.IamUserGroup.Policies.Access? = nil,
            id: String? = nil,
            permissionGroups: [Cloudflare.IamPermissionGroup]? = nil,
            resourceGroups: [Cloudflare.IamResourceGroup]? = nil
        ) {
            self.access = access
            self.id = id
            self.permissionGroups = permissionGroups
            self.resourceGroups = resourceGroups
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageVariantsResponse
        public let success: Cloudflare.ImagesImageVariantListResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageVariantsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageVariantsResponse,
            success: Cloudflare.ImagesImageVariantListResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageVariantListResponse.Success {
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

extension Cloudflare.ImagesImageVariantListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantSimpleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageVariantResponse
        public let success: Cloudflare.ImagesImageVariantSimpleResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageVariantResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageVariantResponse,
            success: Cloudflare.ImagesImageVariantSimpleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageVariantSimpleResponse.Success {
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

extension Cloudflare.ImagesImageVariantSimpleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2StreamListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2StreamListResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2StreamListResponse.Messages]
        public var result: [Cloudflare.CloudflareK2K2Stream]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2StreamListResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2StreamListResponse.Messages],
            result: [Cloudflare.CloudflareK2K2Stream],
            resultInfo: Cloudflare.ResultInfo5,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2StreamListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2StreamListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2StreamResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2StreamResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2StreamResponse.Messages]
        public var result: Cloudflare.CloudflareK2K2Stream
        public var success: Bool

        public init(errors: [Cloudflare.CloudflareK2K2StreamResponse.Errors], messages: [Cloudflare.CloudflareK2K2StreamResponse.Messages], result: Cloudflare.CloudflareK2K2Stream, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2StreamResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2StreamResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingSchemasResponseCollection.Success
        public var resultInfo: Cloudflare.LoadBalancingResultInfo
        public var result: [Cloudflare.LoadBalancingPool]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.LoadBalancingResultInfo, result: [Cloudflare.LoadBalancingPool]) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingSchemasResponseCollection.Success,
            resultInfo: Cloudflare.LoadBalancingResultInfo,
            result: [Cloudflare.LoadBalancingPool]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingSchemasResponseCollection.Success {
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

extension Cloudflare.LoadBalancingSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSchemasSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingSchemasSingleResponse.Success
        public var result: Cloudflare.LoadBalancingPool

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingPool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingSchemasSingleResponse.Success, result: Cloudflare.LoadBalancingPool) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingSchemasSingleResponse.Success {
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

extension Cloudflare.LoadBalancingSchemasSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicComponentsSchemasTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var interconnects: [Cloudflare.MagicInterconnect]?

        public init(interconnects: [Cloudflare.MagicInterconnect]? = nil) {
            self.interconnects = interconnects
        }
    }
}

extension Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicComponentsSchemasModifiedTunnelsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Result
        public let success: Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Result,
            success: Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Success {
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

extension Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedInterconnects: [Cloudflare.MagicInterconnect]?

        public init(modified: Bool? = nil, modifiedInterconnects: [Cloudflare.MagicInterconnect]? = nil) {
            self.modified = modified
            self.modifiedInterconnects = modifiedInterconnects
        }
    }
}

extension Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
