public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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
    public struct Result47: Hashable, Sendable, JSON.Coded {
        public var schedules: [Cloudflare.WorkersSchedule]

        public init(schedules: [Cloudflare.WorkersSchedule]) {
            self.schedules = schedules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result51: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hasDag: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var language: Cloudflare.Result51.Language
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var concurrency: Cloudflare.Concurrency?
        public var defaultRetention: Cloudflare.DefaultRetention?
        public var limits: Cloudflare.Limits3?

        public init(
            className: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hasDag: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            language: Cloudflare.Result51.Language,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workflowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            concurrency: Cloudflare.Concurrency? = nil,
            defaultRetention: Cloudflare.DefaultRetention? = nil,
            limits: Cloudflare.Limits3? = nil
        ) {
            self.className = className
            self.createdOn = createdOn
            self.hasDag = hasDag
            self.id = id
            self.language = language
            self.modifiedOn = modifiedOn
            self.workflowId = workflowId
            self.concurrency = concurrency
            self.defaultRetention = defaultRetention
            self.limits = limits
        }
    }
}

extension Cloudflare.Result51.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "javascript": .javascript
            case "python": .python
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .javascript: "javascript"
        case .python: "python"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result51 {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case javascript
        case python
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OrganizationsOrganizationInviteMember: Hashable, Sendable, JSON.Coded {
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Cloudflare.OrganizationsOrganizationInviteMember.Status
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Cloudflare.OrganizationsMemberSubjectUser
        public var meta: [String: JSON]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Cloudflare.OrganizationsOrganizationInviteMember.Status,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Cloudflare.OrganizationsMemberSubjectUser,
            meta: [String: JSON]? = nil
        ) {
            self.createTime = createTime
            self.id = id
            self.status = status
            self.updateTime = updateTime
            self.user = user
            self.meta = meta
        }
    }
}

extension Cloudflare.OrganizationsOrganizationInviteMember.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "rejected": .rejected
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .rejected: "rejected"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationsOrganizationInviteMember {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case rejected
        case canceled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMemberPolicy: Hashable, Sendable, JSON.Coded {
        public var roles: [Cloudflare.OrganizationsMemberPolicyRole]
        public var scopes: [Cloudflare.OrganizationsMemberPolicyScope]
        public var id: String?

        public init(roles: [Cloudflare.OrganizationsMemberPolicyRole], scopes: [Cloudflare.OrganizationsMemberPolicyScope], id: String? = nil) {
            self.roles = roles
            self.scopes = scopes
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesAccountsPageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesAccountsPageResponse.Result
        public var resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo
        public let success: Cloudflare.OrganizationPoliciesAccountsPageResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesAccountsPageResponse.Result, resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.OrganizationPoliciesError],
            result: Cloudflare.OrganizationPoliciesAccountsPageResponse.Result,
            resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo,
            success: Cloudflare.OrganizationPoliciesAccountsPageResponse.Success
        ) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesAccountsPageResponse.Success {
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

extension Cloudflare.OrganizationPoliciesAccountsPageResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accounts: [Cloudflare.OrganizationPoliciesAccount]

        public init(accounts: [Cloudflare.OrganizationPoliciesAccount]) {
            self.accounts = accounts
        }
    }
}

extension Cloudflare.OrganizationPoliciesAccountsPageResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesExclusionsPageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesExclusionsPageResponse.Result
        public var resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo
        public let success: Cloudflare.OrganizationPoliciesExclusionsPageResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesExclusionsPageResponse.Result, resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.OrganizationPoliciesError],
            result: Cloudflare.OrganizationPoliciesExclusionsPageResponse.Result,
            resultInfo: Cloudflare.OrganizationPoliciesCursorResultInfo,
            success: Cloudflare.OrganizationPoliciesExclusionsPageResponse.Success
        ) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesExclusionsPageResponse.Success {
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

extension Cloudflare.OrganizationPoliciesExclusionsPageResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accounts: [Cloudflare.OrganizationPoliciesExclusion]

        public init(accounts: [Cloudflare.OrganizationPoliciesExclusion]) {
            self.accounts = accounts
        }
    }
}

extension Cloudflare.OrganizationPoliciesExclusionsPageResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesExclusionWriteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesExclusionWriteResult
        public let success: Cloudflare.OrganizationPoliciesExclusionWriteResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesExclusionWriteResult) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.OrganizationPoliciesError],
            result: Cloudflare.OrganizationPoliciesExclusionWriteResult,
            success: Cloudflare.OrganizationPoliciesExclusionWriteResponse.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesExclusionWriteResponse.Success {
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

extension Cloudflare.OrganizationPoliciesExclusionWriteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OrganizationPoliciesError]
        public var result: Cloudflare.OrganizationPoliciesPolicyUpdateResult
        public let success: Cloudflare.OrganizationPoliciesPolicyUpdateResponse.Success

        public init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesPolicyUpdateResult) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.OrganizationPoliciesError], result: Cloudflare.OrganizationPoliciesPolicyUpdateResult, success: Cloudflare.OrganizationPoliciesPolicyUpdateResponse.Success) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OrganizationPoliciesPolicyUpdateResponse.Success {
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

extension Cloudflare.OrganizationPoliciesPolicyUpdateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsProfileResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: Cloudflare.OrganizationsProfileResponse.Success
        public var result: Cloudflare.OrganizationsProfile

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsProfile) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: Cloudflare.OrganizationsProfileResponse.Success, result: Cloudflare.OrganizationsProfile) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.OrganizationsProfileResponse.Success {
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

extension Cloudflare.OrganizationsProfileResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetBgpRpkiAspaTimeseriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetBgpRpkiAspaTimeseriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta9
        @Named("serie_0")
        public var serie0: Cloudflare.Result52

        public init(meta: Cloudflare.Meta9, serie0: Cloudflare.Result52) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platforms: Hashable, Sendable, JSON.Coded {
        public var architectures: [Cloudflare.Architectures]?
        public var languages: [Cloudflare.Architectures]?
        @Named("operatingSystems")
        public var operatingSystems: [Cloudflare.Architectures]?
        public var technologies: [Cloudflare.Architectures]?

        public init(
            architectures: [Cloudflare.Architectures]? = nil,
            languages: [Cloudflare.Architectures]? = nil,
            operatingSystems: [Cloudflare.Architectures]? = nil,
            technologies: [Cloudflare.Architectures]? = nil
        ) {
            self.architectures = architectures
            self.languages = languages
            self.operatingSystems = operatingSystems
            self.technologies = technologies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicesPolicyCertificatesSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesDevicesPolicyCertificates
        public let success: Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesDevicesPolicyCertificates) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesDevicesPolicyCertificates,
            success: Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.Success {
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

extension Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationRuleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationMonetizationRuleResponse.Success
        public var result: Cloudflare.MonetizationMonetizationRule

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationMonetizationRule) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationMonetizationRuleResponse.Success,
            result: Cloudflare.MonetizationMonetizationRule
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationMonetizationRuleResponse.Success {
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

extension Cloudflare.MonetizationMonetizationRuleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetizationMonetizationZoneEligibilityCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.MonetizationResponseInfo]
        public var messages: [Cloudflare.MonetizationResponseInfo]
        public let success: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Success
        public var result: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result

        public init(errors: [Cloudflare.MonetizationResponseInfo], messages: [Cloudflare.MonetizationResponseInfo], result: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.MonetizationResponseInfo],
            messages: [Cloudflare.MonetizationResponseInfo],
            success: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Success,
            result: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Success {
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

extension Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case other(String)
    }
}

extension Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result.Status
        public var enabled: Bool
        public var reasons: [String]?

        public init(status: Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse.Result.Status, enabled: Bool, reasons: [String]? = nil) {
            self.status = status
            self.enabled = enabled
            self.reasons = reasons
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedAutomaticPlatformOptimizationResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedAutomaticPlatformOptimizationValue?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedAutomaticPlatformOptimizationValue? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OhttpGatewayGetApiSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OhttpGatewayApiError]
        public var messages: [Cloudflare.OhttpGatewayApiMessage]
        public var result: Cloudflare.OhttpGatewayGetApiSuccessResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.OhttpGatewayApiError], messages: [Cloudflare.OhttpGatewayApiMessage], result: Cloudflare.OhttpGatewayGetApiSuccessResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OhttpGatewayGetApiSuccessResponse.Result {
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

extension Cloudflare.OhttpGatewayGetApiSuccessResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OhttpGatewayCreateApiSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OhttpGatewayApiError]
        public var messages: [Cloudflare.OhttpGatewayApiMessage]
        public let result: Cloudflare.OhttpGatewayCreateApiSuccessResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.OhttpGatewayApiError], messages: [Cloudflare.OhttpGatewayApiMessage], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = .on
        }

        private init(errors: [Cloudflare.OhttpGatewayApiError], messages: [Cloudflare.OhttpGatewayApiMessage], result: Cloudflare.OhttpGatewayCreateApiSuccessResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OhttpGatewayCreateApiSuccessResponse.Result {
    public var description: String { rawValue }
}

extension Cloudflare.OhttpGatewayCreateApiSuccessResponse {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case on
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OhttpGatewayDeleteApiSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.OhttpGatewayApiError]
        public var messages: [Cloudflare.OhttpGatewayApiMessage]
        public let result: Cloudflare.OhttpGatewayDeleteApiSuccessResponse.Result
        public var success: Bool

        public init(errors: [Cloudflare.OhttpGatewayApiError], messages: [Cloudflare.OhttpGatewayApiMessage], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = .off
        }

        private init(errors: [Cloudflare.OhttpGatewayApiError], messages: [Cloudflare.OhttpGatewayApiMessage], result: Cloudflare.OhttpGatewayDeleteApiSuccessResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.OhttpGatewayDeleteApiSuccessResponse.Result {
    public var description: String { rawValue }
}

extension Cloudflare.OhttpGatewayDeleteApiSuccessResponse {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RumRumSiteResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.RumRumSite?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.RumRumSite? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedTransformationsConfigResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.SpeedTransformationsConfigValue?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.SpeedTransformationsConfigValue? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldHealthchecks: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var checkRegions: [Cloudflare.SmartshieldHealthchecks.CheckRegions]?
        public var consecutiveFails: Int64?
        public var consecutiveSuccesses: Int64?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var failureReason: String?
        public var httpConfig: Cloudflare.SmartshieldHttpConfig?
        public var id: String?
        public var interval: Int64?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var retries: Int64?
        public var status: Cloudflare.SmartshieldHealthchecks.Status?
        public var suspended: Bool?
        public var tcpConfig: Cloudflare.SmartshieldTcpConfig?
        public var timeout: Int64?
        public var type: String?

        public init(
            address: String? = nil,
            checkRegions: [Cloudflare.SmartshieldHealthchecks.CheckRegions]? = nil,
            consecutiveFails: Int64? = nil,
            consecutiveSuccesses: Int64? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            failureReason: String? = nil,
            httpConfig: Cloudflare.SmartshieldHttpConfig? = nil,
            id: String? = nil,
            interval: Int64? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            retries: Int64? = nil,
            status: Cloudflare.SmartshieldHealthchecks.Status? = nil,
            suspended: Bool? = nil,
            tcpConfig: Cloudflare.SmartshieldTcpConfig? = nil,
            timeout: Int64? = nil,
            type: String? = nil
        ) {
            self.address = address
            self.checkRegions = checkRegions
            self.consecutiveFails = consecutiveFails
            self.consecutiveSuccesses = consecutiveSuccesses
            self.createdOn = createdOn
            self.description = description
            self.failureReason = failureReason
            self.httpConfig = httpConfig
            self.id = id
            self.interval = interval
            self.modifiedOn = modifiedOn
            self.name = name
            self.retries = retries
            self.status = status
            self.suspended = suspended
            self.tcpConfig = tcpConfig
            self.timeout = timeout
            self.type = type
        }
    }
}

extension Cloudflare.SmartshieldHealthchecks.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "IN": .`in`
            case "SEAS": .seas
            case "NEAS": .neas
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .`in`: "IN"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SmartshieldHealthchecks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "healthy": .healthy
            case "unhealthy": .unhealthy
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .healthy: "healthy"
        case .unhealthy: "unhealthy"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SmartshieldHealthchecks {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case `in`
        case seas
        case neas
        case allRegions
        case other(String)
    }
}

extension Cloudflare.SmartshieldHealthchecks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case healthy
        case unhealthy
        case suspended
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldSingleHcIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.SmartshieldSingleHcIdResponse.Result
        public let success: Cloudflare.SmartshieldSingleHcIdResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldSingleHcIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.SmartshieldSingleHcIdResponse.Result,
            success: Cloudflare.SmartshieldSingleHcIdResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.SmartshieldSingleHcIdResponse.Success {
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

extension Cloudflare.SmartshieldSingleHcIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare.SmartshieldSingleHcIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
