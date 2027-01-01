public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsMitigationAppealResult: Hashable, Sendable, JSON.Coded {
        public var resultInfo: Cloudflare.ResultInfo2
        public var success: Bool
        public var errors: [Cloudflare.AbuseReportsMessage]?
        public var messages: [Cloudflare.AbuseReportsMessage]?
        public var result: [Cloudflare.AbuseReportsMitigationListItem]?

        public init(
            resultInfo: Cloudflare.ResultInfo2,
            success: Bool,
            errors: [Cloudflare.AbuseReportsMessage]? = nil,
            messages: [Cloudflare.AbuseReportsMessage]? = nil,
            result: [Cloudflare.AbuseReportsMitigationListItem]? = nil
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsAbuseReport: Hashable, Sendable, JSON.Coded {
        public var cdate: String
        public var domain: String
        public var id: String
        public var mitigationSummary: Cloudflare.AbuseReportsMitigationSummary
        public var status: Cloudflare.AbuseReportsAbuseReport.Status
        public var type: Cloudflare.AbuseReportsAbuseReport.TypeValue
        public var hasPendingNotice: Bool?
        public var justification: String?
        public var originalWork: String?
        public var submitter: Cloudflare.AbuseReportsSubmitterDetails?
        public var urls: [String]?

        public init(
            cdate: String,
            domain: String,
            id: String,
            mitigationSummary: Cloudflare.AbuseReportsMitigationSummary,
            status: Cloudflare.AbuseReportsAbuseReport.Status,
            type: Cloudflare.AbuseReportsAbuseReport.TypeValue,
            hasPendingNotice: Bool? = nil,
            justification: String? = nil,
            originalWork: String? = nil,
            submitter: Cloudflare.AbuseReportsSubmitterDetails? = nil,
            urls: [String]? = nil
        ) {
            self.cdate = cdate
            self.domain = domain
            self.id = id
            self.mitigationSummary = mitigationSummary
            self.status = status
            self.type = type
            self.hasPendingNotice = hasPendingNotice
            self.justification = justification
            self.originalWork = originalWork
            self.submitter = submitter
            self.urls = urls
        }
    }
}

extension Cloudflare.AbuseReportsAbuseReport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "in_review": .inReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .inReview: "in_review"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsAbuseReport.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHISH": .phish
            case "GEN": .gen
            case "THREAT": .threat
            case "DMCA": .dmca
            case "EMER": .emer
            case "TM": .tm
            case "REG_WHO": .regWho
            case "NCSEI": .ncsei
            case "NETWORK": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phish: "PHISH"
        case .gen: "GEN"
        case .threat: "THREAT"
        case .dmca: "DMCA"
        case .emer: "EMER"
        case .tm: "TM"
        case .regWho: "REG_WHO"
        case .ncsei: "NCSEI"
        case .network: "NETWORK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsAbuseReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case inReview
        case other(String)
    }
}

extension Cloudflare.AbuseReportsAbuseReport {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phish
        case gen
        case threat
        case dmca
        case emer
        case tm
        case regWho
        case ncsei
        case network
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmitReportResponse: Hashable, Sendable, JSON.Coded {
        public var abuseRand: String
        public var request: Cloudflare.Request
        public var result: String

        public init(abuseRand: String, request: Cloudflare.Request, result: String) {
            self.abuseRand = abuseRand
            self.request = request
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessConnectionRules: Hashable, Sendable, JSON.Coded {
        public var rdp: Cloudflare.AccessConnectionRulesRdp?

        public init(rdp: Cloudflare.AccessConnectionRulesRdp? = nil) {
            self.rdp = rdp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingServiceBinding: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var id: String?
        public var provisioning: Cloudflare.AddressingProvisioning?
        public var serviceId: String?
        public var serviceName: String?

        public init(cidr: String? = nil, id: String? = nil, provisioning: Cloudflare.AddressingProvisioning? = nil, serviceId: String? = nil, serviceName: String? = nil) {
            self.cidr = cidr
            self.id = id
            self.provisioning = provisioning
            self.serviceId = serviceId
            self.serviceName = serviceName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetCreditBalanceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetCreditBalanceResult
        public let success: Cloudflare.AigBillingGetCreditBalanceResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetCreditBalanceResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetCreditBalanceResult,
            success: Cloudflare.AigBillingGetCreditBalanceResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetCreditBalanceResponse.Success {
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

extension Cloudflare.AigBillingGetCreditBalanceResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetInvoicePreviewResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetInvoicePreviewResult
        public let success: Cloudflare.AigBillingGetInvoicePreviewResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetInvoicePreviewResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetInvoicePreviewResult,
            success: Cloudflare.AigBillingGetInvoicePreviewResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResponse.Success {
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

extension Cloudflare.AigBillingGetInvoicePreviewResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetSpendingLimitResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetSpendingLimitResult
        public let success: Cloudflare.AigBillingGetSpendingLimitResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetSpendingLimitResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetSpendingLimitResult,
            success: Cloudflare.AigBillingGetSpendingLimitResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetSpendingLimitResponse.Success {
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

extension Cloudflare.AigBillingGetSpendingLimitResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingSetSpendingLimitResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: JSON
        public let success: Cloudflare.AigBillingSetSpendingLimitResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: JSON, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: JSON, success: Cloudflare.AigBillingSetSpendingLimitResponse.Success, resultInfo: Cloudflare.ResultInfo4?) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingSetSpendingLimitResponse.Success {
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

extension Cloudflare.AigBillingSetSpendingLimitResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingDeleteSpendingLimitResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: JSON
        public let success: Cloudflare.AigBillingDeleteSpendingLimitResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: JSON, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: JSON,
            success: Cloudflare.AigBillingDeleteSpendingLimitResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingDeleteSpendingLimitResponse.Success {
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

extension Cloudflare.AigBillingDeleteSpendingLimitResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetTopupConfigResult
        public let success: Cloudflare.AigBillingGetTopupConfigResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetTopupConfigResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetTopupConfigResult,
            success: Cloudflare.AigBillingGetTopupConfigResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetTopupConfigResponse.Success {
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

extension Cloudflare.AigBillingGetTopupConfigResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingSetTopupConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingSetTopupConfigResult
        public let success: Cloudflare.AigBillingSetTopupConfigResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingSetTopupConfigResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingSetTopupConfigResult,
            success: Cloudflare.AigBillingSetTopupConfigResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingSetTopupConfigResponse.Success {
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

extension Cloudflare.AigBillingSetTopupConfigResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingDeleteTopupConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: JSON
        public let success: Cloudflare.AigBillingDeleteTopupConfigResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: JSON, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: JSON, success: Cloudflare.AigBillingDeleteTopupConfigResponse.Success, resultInfo: Cloudflare.ResultInfo4?) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingDeleteTopupConfigResponse.Success {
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

extension Cloudflare.AigBillingDeleteTopupConfigResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupEligibilityV2Response: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetTopupEligibilityV2Result
        public let success: Cloudflare.AigBillingGetTopupEligibilityV2Response.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetTopupEligibilityV2Result, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetTopupEligibilityV2Result,
            success: Cloudflare.AigBillingGetTopupEligibilityV2Response.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityV2Response.Success {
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

extension Cloudflare.AigBillingGetTopupEligibilityV2Response {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupEligibilityResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetTopupEligibilityResult
        public let success: Cloudflare.AigBillingGetTopupEligibilityResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetTopupEligibilityResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetTopupEligibilityResult,
            success: Cloudflare.AigBillingGetTopupEligibilityResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetTopupEligibilityResponse.Success {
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

extension Cloudflare.AigBillingGetTopupEligibilityResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupLimitsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetTopupLimitsResult
        public let success: Cloudflare.AigBillingGetTopupLimitsResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetTopupLimitsResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetTopupLimitsResult,
            success: Cloudflare.AigBillingGetTopupLimitsResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetTopupLimitsResponse.Success {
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

extension Cloudflare.AigBillingGetTopupLimitsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingTopupStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingTopupStatusResult
        public let success: Cloudflare.AigBillingTopupStatusResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingTopupStatusResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingTopupStatusResult,
            success: Cloudflare.AigBillingTopupStatusResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingTopupStatusResponse.Success {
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

extension Cloudflare.AigBillingTopupStatusResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingCreateTopupResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingCreateTopupResult
        public let success: Cloudflare.AigBillingCreateTopupResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingCreateTopupResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingCreateTopupResult,
            success: Cloudflare.AigBillingCreateTopupResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingCreateTopupResponse.Success {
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

extension Cloudflare.AigBillingCreateTopupResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetUsageHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetUsageHistoryResult
        public let success: Cloudflare.AigBillingGetUsageHistoryResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetUsageHistoryResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetUsageHistoryResult,
            success: Cloudflare.AigBillingGetUsageHistoryResponse.Success,
            resultInfo: Cloudflare.ResultInfo4?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AigBillingGetUsageHistoryResponse.Success {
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

extension Cloudflare.AigBillingGetUsageHistoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateAccountProviderCostReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result11
        public var success: Bool

        public init(result: Cloudflare.Result11, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateAccountProviderReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result10
        public var success: Bool

        public init(result: Cloudflare.Result10, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigFetchCustomDomainReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result13
        public var success: Bool

        public init(result: Cloudflare.Result13, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigDeletePolicyReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result18
        public let success: Cloudflare.AigConfigDeletePolicyReply.Success

        public init(result: Cloudflare.Result18) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result18, success: Cloudflare.AigConfigDeletePolicyReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigDeletePolicyReply.Success {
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

extension Cloudflare.AigConfigDeletePolicyReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateProvidersReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result19
        public var success: Bool

        public init(result: Cloudflare.Result19, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchOptions: Hashable, Sendable, JSON.Coded {
        public var cache: Cloudflare.Cache?
        public var customMetadata: [String: Cloudflare.AiSearchOptions.CustomMetadata]?
        public var queryRewrite: Cloudflare.QueryRewrite?
        public var reranking: Cloudflare.Reranking?
        public var retrieval: Cloudflare.Retrieval?

        public init(
            cache: Cloudflare.Cache? = nil,
            customMetadata: [String: Cloudflare.AiSearchOptions.CustomMetadata]? = nil,
            queryRewrite: Cloudflare.QueryRewrite? = nil,
            reranking: Cloudflare.Reranking? = nil,
            retrieval: Cloudflare.Retrieval? = nil
        ) {
            self.cache = cache
            self.customMetadata = customMetadata
            self.queryRewrite = queryRewrite
            self.reranking = reranking
            self.retrieval = retrieval
        }
    }
}

extension Cloudflare.AiSearchOptions.CustomMetadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiSearchOptions {
    public enum CustomMetadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchInstanceListJobLogsReply: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.AiSearchInstanceListJobLogsReply.Result]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [Cloudflare.AiSearchInstanceListJobLogsReply.Result], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchInstanceListJobLogsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Double
        public var id: Int64
        public var message: String
        public var messageType: Int64

        public init(createdAt: Double, id: Int64, message: String, messageType: Int64) {
            self.createdAt = createdAt
            self.id = id
            self.message = message
            self.messageType = messageType
        }
    }
}
