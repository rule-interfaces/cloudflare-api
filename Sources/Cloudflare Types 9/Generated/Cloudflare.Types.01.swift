public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsEmailListResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result2
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsErrorMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var resultInfo: Cloudflare.AbuseReportsResultInfo?

        public init(
            result: Cloudflare.Result2,
            success: Bool,
            errors: [Cloudflare.AbuseReportsErrorMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            resultInfo: Cloudflare.AbuseReportsResultInfo? = nil
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmittedAbuseReportListResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AbuseReportsSubmittedAbuseReportListResponse.Result
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsErrorMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var resultInfo: Cloudflare.AbuseReportsResultInfo?

        public init(
            result: Cloudflare.AbuseReportsSubmittedAbuseReportListResponse.Result,
            success: Bool,
            errors: [Cloudflare.AbuseReportsErrorMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            resultInfo: Cloudflare.AbuseReportsResultInfo? = nil
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var reports: [Cloudflare.AbuseReportsSubmittedAbuseReportListItem]

        public init(reports: [Cloudflare.AbuseReportsSubmittedAbuseReportListItem]) {
            self.reports = reports
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmittedAbuseReportDetailResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AbuseReportsSubmittedAbuseReportDetail
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsErrorMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?

        @inline(never)
        public init(result: Cloudflare.AbuseReportsSubmittedAbuseReportDetail, success: Bool, errors: [Cloudflare.AbuseReportsErrorMessage]? = nil, messages: [Cloudflare.AbuseReportsMessage]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    public enum AbuseReportsSubmitReportRequest: Hashable, Sendable, JSON.Coded {
        indirect case abuseReportsDmcaReport(Cloudflare.AbuseReportsDMCAReport)
        indirect case abuseReportsTrademarkReport(Cloudflare.AbuseReportsTrademarkReport)
        indirect case abuseReportsGeneralReport(Cloudflare.AbuseReportsGeneralReport)
        indirect case abuseReportsPhishingReport(Cloudflare.AbuseReportsPhishingReport)
        indirect case abuseReportsCsamReport(Cloudflare.AbuseReportsCSAMReport)
        indirect case abuseReportsThreatReport(Cloudflare.AbuseReportsThreatReport)
        indirect case abuseReportsRegistrarWhoisReport(Cloudflare.AbuseReportsRegistrarWhoisReport)
        indirect case abuseReportsNcseiReport(Cloudflare.AbuseReportsNCSEIReport)
        case other(JSON)
    }
}

extension Cloudflare.AbuseReportsSubmitReportRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["act"] == .string("abuse_dmca") && json["host_notification"] == .string("send") && json["owner_notification"] == .string("send") {
                    return .abuseReportsDmcaReport(try Cloudflare.AbuseReportsDMCAReport.coder.parse(json: json))
                }
                if json.isObject && json["act"] == .string("abuse_trademark") && json["host_notification"] == .string("send") && json["owner_notification"] == .string("send") {
                    return .abuseReportsTrademarkReport(try Cloudflare.AbuseReportsTrademarkReport.coder.parse(json: json))
                }
                if json.isObject && json["act"] == .string("abuse_children") { return .abuseReportsCsamReport(try Cloudflare.AbuseReportsCSAMReport.coder.parse(json: json)) }
                if json.isObject && json["act"] == .string("abuse_general") { return .abuseReportsGeneralReport(try Cloudflare.AbuseReportsGeneralReport.coder.parse(json: json)) }
                if json.isObject && json["act"] == .string("abuse_phishing") { return .abuseReportsPhishingReport(try Cloudflare.AbuseReportsPhishingReport.coder.parse(json: json)) }
                if json.isObject && json["act"] == .string("abuse_threat") { return .abuseReportsThreatReport(try Cloudflare.AbuseReportsThreatReport.coder.parse(json: json)) }
                if json.isObject && json["act"] == .string("abuse_ncsei") { return .abuseReportsNcseiReport(try Cloudflare.AbuseReportsNCSEIReport.coder.parse(json: json)) }
                if json.isObject && json["act"] == .string("abuse_registrar_whois") {
                    return .abuseReportsRegistrarWhoisReport(try Cloudflare.AbuseReportsRegistrarWhoisReport.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .abuseReportsDmcaReport(let value): try Cloudflare.AbuseReportsDMCAReport.coder.json(value)
                case .abuseReportsTrademarkReport(let value): try Cloudflare.AbuseReportsTrademarkReport.coder.json(value)
                case .abuseReportsGeneralReport(let value): try Cloudflare.AbuseReportsGeneralReport.coder.json(value)
                case .abuseReportsPhishingReport(let value): try Cloudflare.AbuseReportsPhishingReport.coder.json(value)
                case .abuseReportsCsamReport(let value): try Cloudflare.AbuseReportsCSAMReport.coder.json(value)
                case .abuseReportsThreatReport(let value): try Cloudflare.AbuseReportsThreatReport.coder.json(value)
                case .abuseReportsRegistrarWhoisReport(let value): try Cloudflare.AbuseReportsRegistrarWhoisReport.coder.json(value)
                case .abuseReportsNcseiReport(let value): try Cloudflare.AbuseReportsNCSEIReport.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdResponse2.Success
        public var result: Cloudflare.AccessIdResponse2.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessIdResponse2.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessIdResponse2.Success, result: Cloudflare.AccessIdResponse2.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdResponse2.Success {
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

extension Cloudflare.AccessIdResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessIdResponse2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdResponse.Success
        public var result: Cloudflare.Result3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessIdResponse.Success, result: Cloudflare.Result3?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdResponse.Success {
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

extension Cloudflare.AccessIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessPolicyCheckResponse.Success
        public var result: Cloudflare.Result4?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessPolicyCheckResponse.Success, result: Cloudflare.Result4?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessPolicyCheckResponse.Success {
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

extension Cloudflare.AccessPolicyCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdResponse3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdResponse3.Success
        public var result: Cloudflare.Result3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessIdResponse3.Success, result: Cloudflare.Result3?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdResponse3.Success {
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

extension Cloudflare.AccessIdResponse3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdpFederationGrantListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdpFederationGrantListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessIdpFederationGrant]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessIdpFederationGrant]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessIdpFederationGrantListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessIdpFederationGrant]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdpFederationGrantListResponse.Success {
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

extension Cloudflare.AccessIdpFederationGrantListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdpFederationGrantResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdpFederationGrantResponse.Success
        public var result: Cloudflare.AccessIdpFederationGrant?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessIdpFederationGrant? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessIdpFederationGrantResponse.Success, result: Cloudflare.AccessIdpFederationGrant?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdpFederationGrantResponse.Success {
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

extension Cloudflare.AccessIdpFederationGrantResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdpFederationGrantIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdpFederationGrantIdResponse.Success
        public var result: Cloudflare.AccessIdpFederationGrantIdResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessIdpFederationGrantIdResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessIdpFederationGrantIdResponse.Success,
            result: Cloudflare.AccessIdpFederationGrantIdResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdpFederationGrantIdResponse.Success {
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

extension Cloudflare.AccessIdpFederationGrantIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessIdpFederationGrantIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessGetResponse.Success
        public var result: Cloudflare.AccessGetResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessGetResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessGetResponse.Success, result: Cloudflare.AccessGetResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessGetResponse.Success {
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

extension Cloudflare.AccessGetResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessGetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var allowAuthenticateViaWarp: Bool?
        public var authDomain: String?
        public var autoRedirectToIdentity: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customPages: Cloudflare.AccessCustomPages?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var disableEndUserAppCreation: Bool?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var mfaConfig: Cloudflare.AccessOrgMfaConfig?
        public var mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements?
        public var mfaRequiredForAllApps: Bool?
        public var name: String?
        public var serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity?
        public var sessionDuration: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userSeatExpirationInactiveTime: String?
        @Named("warp_auth_non_browser_401")
        public var warpAuthNonBrowser401: Bool?
        public var warpAuthSessionDuration: String?
        public var trustedAccounts: [String]?

        public init(
            allowAuthenticateViaWarp: Bool? = nil,
            authDomain: String? = nil,
            autoRedirectToIdentity: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customPages: Cloudflare.AccessCustomPages? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            disableEndUserAppCreation: Bool? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
            mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
            mfaRequiredForAllApps: Bool? = nil,
            name: String? = nil,
            serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
            sessionDuration: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            warpAuthNonBrowser401: Bool? = nil,
            warpAuthSessionDuration: String? = nil,
            trustedAccounts: [String]? = nil
        ) {
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.authDomain = authDomain
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.createdAt = createdAt
            self.customPages = customPages
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.disableEndUserAppCreation = disableEndUserAppCreation
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.mfaConfig = mfaConfig
            self.mfaPivKeyRequirements = mfaPivKeyRequirements
            self.mfaRequiredForAllApps = mfaRequiredForAllApps
            self.name = name
            self.serviceTokenInactivity = serviceTokenInactivity
            self.sessionDuration = sessionDuration
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.updatedAt = updatedAt
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.warpAuthNonBrowser401 = warpAuthNonBrowser401
            self.warpAuthSessionDuration = warpAuthSessionDuration
            self.trustedAccounts = trustedAccounts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdResponse4: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessIdResponse4.Success
        public var result: Cloudflare.AccessIdResponse4.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessIdResponse4.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessIdResponse4.Success, result: Cloudflare.AccessIdResponse4.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessIdResponse4.Success {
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

extension Cloudflare.AccessIdResponse4 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessIdResponse4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCertificateSetListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessCertificateSetListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessSamlCertificateSet2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessSamlCertificateSet2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessCertificateSetListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessSamlCertificateSet2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessCertificateSetListResponse.Success {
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

extension Cloudflare.AccessCertificateSetListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCertificateSetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessCertificateSetResponse.Success
        public var result: Cloudflare.AccessSamlCertificateSet2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessSamlCertificateSet2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessCertificateSetResponse.Success, result: Cloudflare.AccessSamlCertificateSet2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessCertificateSetResponse.Success {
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

extension Cloudflare.AccessCertificateSetResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCreateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessCreateResponse.Success
        public var result: Cloudflare.AccessCreateResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCreateResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessCreateResponse.Success, result: Cloudflare.AccessCreateResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessCreateResponse.Success {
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

extension Cloudflare.AccessCreateResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "createdAt": createdAt as Any,
                "duration": duration as Any,
                "enabled": enabled as Any,
                "id": id as Any,
                "name": name as Any,
                "tags": tags as Any,
                "updatedAt": updatedAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessCreateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var id: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessNameResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessNameResponse.Success
        public var result: Cloudflare.AccessNameResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessNameResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessNameResponse.Success, result: Cloudflare.AccessNameResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessNameResponse.Success {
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

extension Cloudflare.AccessNameResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessNameResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessActiveSessionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessActiveSessionsResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessActiveSessionsResponse.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessActiveSessionsResponse.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessActiveSessionsResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessActiveSessionsResponse.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessActiveSessionsResponse.Success {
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

extension Cloudflare.AccessActiveSessionsResponse.Result.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apps: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var name: String?
        public var type: String?
        public var uid: String?

        public init(hostname: String? = nil, name: String? = nil, type: String? = nil, uid: String? = nil) {
            self.hostname = hostname
            self.name = name
            self.type = type
            self.uid = uid
        }
    }
}

extension Cloudflare.AccessActiveSessionsResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var apps: [String: Cloudflare.AccessActiveSessionsResponse.Result.Metadata.Apps]?
        public var expires: Int64?
        public var iat: Int64?
        public var nonce: String?
        public var ttl: Int64?

        public init(apps: [String: Cloudflare.AccessActiveSessionsResponse.Result.Metadata.Apps]? = nil, expires: Int64? = nil, iat: Int64? = nil, nonce: String? = nil, ttl: Int64? = nil) {
            self.apps = apps
            self.expires = expires
            self.iat = iat
            self.nonce = nonce
            self.ttl = ttl
        }
    }
}

extension Cloudflare.AccessActiveSessionsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessActiveSessionsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?
        public var metadata: Cloudflare.AccessActiveSessionsResponse.Result.Metadata?
        public var name: String?

        public init(expiration: Int64? = nil, metadata: Cloudflare.AccessActiveSessionsResponse.Result.Metadata? = nil, name: String? = nil) {
            self.expiration = expiration
            self.metadata = metadata
            self.name = name
        }
    }
}
