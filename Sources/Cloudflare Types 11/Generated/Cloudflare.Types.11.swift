public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesPagesAssetsCheckMissingResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.PagesPagesAssetsCheckMissingResponse.Success
        public var result: [String]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.PagesPagesAssetsCheckMissingResponse.Success, result: [String]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PagesPagesAssetsCheckMissingResponse.Success {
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

extension Cloudflare.PagesPagesAssetsCheckMissingResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.PagesApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.PagesApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.PagesApiResponseCommon.Success {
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

extension Cloudflare.PagesApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta4: Hashable, Sendable, JSON.Coded {
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: Cloudflare.Meta4.Normalization
        public var units: [Cloudflare.Attributes]

        public init(
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: Cloudflare.Meta4.Normalization,
            units: [Cloudflare.Attributes]
        ) {
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.units = units
        }
    }
}

extension Cloudflare.Meta4.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "MIN0_MAX": .min0Max
            case "MIN_MAX": .minMax
            case "RAW_VALUES": .rawValues
            case "PERCENTAGE_CHANGE": .percentageChange
            case "ROLLING_AVERAGE": .rollingAverage
            case "OVERLAPPED_PERCENTAGE": .overlappedPercentage
            case "RATIO": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .min0Max: "MIN0_MAX"
        case .minMax: "MIN_MAX"
        case .rawValues: "RAW_VALUES"
        case .percentageChange: "PERCENTAGE_CHANGE"
        case .rollingAverage: "ROLLING_AVERAGE"
        case .overlappedPercentage: "OVERLAPPED_PERCENTAGE"
        case .ratio: "RATIO"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Meta4 {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case min0Max
        case minMax
        case rawValues
        case percentageChange
        case rollingAverage
        case overlappedPercentage
        case ratio
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta5: Hashable, Sendable, JSON.Coded {
        @Named("aggInterval")
        public var aggInterval: Cloudflare.Meta5.AggInterval
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: Cloudflare.Meta5.Normalization
        public var units: [Cloudflare.Attributes]

        public init(
            aggInterval: Cloudflare.Meta5.AggInterval,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: Cloudflare.Meta5.Normalization,
            units: [Cloudflare.Attributes]
        ) {
            self.aggInterval = aggInterval
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.units = units
        }
    }
}

extension Cloudflare.Meta5.AggInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIFTEEN_MINUTES": .fifteenMinutes
            case "ONE_HOUR": .oneHour
            case "ONE_DAY": .oneDay
            case "ONE_WEEK": .oneWeek
            case "ONE_MONTH": .oneMonth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifteenMinutes: "FIFTEEN_MINUTES"
        case .oneHour: "ONE_HOUR"
        case .oneDay: "ONE_DAY"
        case .oneWeek: "ONE_WEEK"
        case .oneMonth: "ONE_MONTH"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Meta5.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "MIN0_MAX": .min0Max
            case "MIN_MAX": .minMax
            case "RAW_VALUES": .rawValues
            case "PERCENTAGE_CHANGE": .percentageChange
            case "ROLLING_AVERAGE": .rollingAverage
            case "OVERLAPPED_PERCENTAGE": .overlappedPercentage
            case "RATIO": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .min0Max: "MIN0_MAX"
        case .minMax: "MIN_MAX"
        case .rawValues: "RAW_VALUES"
        case .percentageChange: "PERCENTAGE_CHANGE"
        case .rollingAverage: "ROLLING_AVERAGE"
        case .overlappedPercentage: "OVERLAPPED_PERCENTAGE"
        case .ratio: "RATIO"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Meta5 {
    public enum AggInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifteenMinutes
        case oneHour
        case oneDay
        case oneWeek
        case oneMonth
        case other(String)
    }
}

extension Cloudflare.Meta5 {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case min0Max
        case minMax
        case rawValues
        case percentageChange
        case rollingAverage
        case overlappedPercentage
        case ratio
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Meta6: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: Cloudflare.Meta6.Normalization
        public var units: [Cloudflare.Attributes]
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo2?

        public init(
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: Cloudflare.Meta6.Normalization,
            units: [Cloudflare.Attributes],
            confidenceInfo: Cloudflare.ConfidenceInfo2? = nil
        ) {
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.units = units
            self.confidenceInfo = confidenceInfo
        }
    }
}

extension Cloudflare.Meta6.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "MIN0_MAX": .min0Max
            case "MIN_MAX": .minMax
            case "RAW_VALUES": .rawValues
            case "PERCENTAGE_CHANGE": .percentageChange
            case "ROLLING_AVERAGE": .rollingAverage
            case "OVERLAPPED_PERCENTAGE": .overlappedPercentage
            case "RATIO": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .min0Max: "MIN0_MAX"
        case .minMax: "MIN_MAX"
        case .rawValues: "RAW_VALUES"
        case .percentageChange: "PERCENTAGE_CHANGE"
        case .rollingAverage: "ROLLING_AVERAGE"
        case .overlappedPercentage: "OVERLAPPED_PERCENTAGE"
        case .ratio: "RATIO"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Meta6 {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case min0Max
        case minMax
        case rawValues
        case percentageChange
        case rollingAverage
        case overlappedPercentage
        case ratio
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSchemasCollectionInviteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSchemasCollectionInviteResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamUserInvite]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamUserInvite]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamSchemasCollectionInviteResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamUserInvite]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamSchemasCollectionInviteResponse.Success {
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

extension Cloudflare.IamSchemasCollectionInviteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleInviteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleInviteResponse.Success
        public var result: Cloudflare.IamUserInvite?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserInvite? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleInviteResponse.Success, result: Cloudflare.IamUserInvite?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleInviteResponse.Success {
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

extension Cloudflare.IamSingleInviteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingComponentsSchemasResponseCollection.Success
        public var resultInfo: Cloudflare.LoadBalancingResultInfo
        public var result: [Cloudflare.LoadBalancingAnalytics]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.LoadBalancingResultInfo, result: [Cloudflare.LoadBalancingAnalytics]) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingComponentsSchemasResponseCollection.Success,
            resultInfo: Cloudflare.LoadBalancingResultInfo,
            result: [Cloudflare.LoadBalancingAnalytics]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.LoadBalancingComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionOrganizationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionOrganizationResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamOrganization]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamOrganization]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionOrganizationResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamOrganization]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionOrganizationResponse.Success {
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

extension Cloudflare.IamCollectionOrganizationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleOrganizationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleOrganizationResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleOrganizationResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleOrganizationResponse.Success {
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

extension Cloudflare.IamSingleOrganizationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleUserResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleUserResponse.Success
        public var result: Cloudflare.IamSingleUserResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamSingleUserResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleUserResponse.Success, result: Cloudflare.IamSingleUserResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleUserResponse.Success {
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

extension Cloudflare.IamSingleUserResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamSingleUserResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: String
        public var betas: [String]?
        public var country: String?
        public var firstName: String?
        public var hasBusinessZones: Bool?
        public var hasEnterpriseZones: Bool?
        public var hasProZones: Bool?
        public var lastName: String?
        public var organizations: [Cloudflare.IamOrganization]?
        public var suspended: Bool?
        public var telephone: String?
        public var twoFactorAuthenticationEnabled: Bool?
        public var twoFactorAuthenticationLocked: Bool?
        public var zipcode: String?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            id: String,
            betas: [String]? = nil,
            country: String? = nil,
            firstName: String? = nil,
            hasBusinessZones: Bool? = nil,
            hasEnterpriseZones: Bool? = nil,
            hasProZones: Bool? = nil,
            lastName: String? = nil,
            organizations: [Cloudflare.IamOrganization]? = nil,
            suspended: Bool? = nil,
            telephone: String? = nil,
            twoFactorAuthenticationEnabled: Bool? = nil,
            twoFactorAuthenticationLocked: Bool? = nil,
            zipcode: String? = nil
        ) {
            self.email = email
            self.id = id
            self.betas = betas
            self.country = country
            self.firstName = firstName
            self.hasBusinessZones = hasBusinessZones
            self.hasEnterpriseZones = hasEnterpriseZones
            self.hasProZones = hasProZones
            self.lastName = lastName
            self.organizations = organizations
            self.suspended = suspended
            self.telephone = telephone
            self.twoFactorAuthenticationEnabled = twoFactorAuthenticationEnabled
            self.twoFactorAuthenticationLocked = twoFactorAuthenticationLocked
            self.zipcode = zipcode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthDmarcReportResponse: Hashable, Sendable, JSON.Coded {
        public var approvedSources: [Cloudflare.EmailAuthApprovedSourceResponse]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var records: Cloudflare.EmailAuthZoneDnsRecords?
        public var ruaPrefix: String?
        public var skipWizard: Bool?
        public var status: Cloudflare.EmailAuthDmarcReportResponse.Status?
        public var zoneId: String?

        public init(
            approvedSources: [Cloudflare.EmailAuthApprovedSourceResponse]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            records: Cloudflare.EmailAuthZoneDnsRecords? = nil,
            ruaPrefix: String? = nil,
            skipWizard: Bool? = nil,
            status: Cloudflare.EmailAuthDmarcReportResponse.Status? = nil,
            zoneId: String? = nil
        ) {
            self.approvedSources = approvedSources
            self.createdAt = createdAt
            self.enabled = enabled
            self.modifiedAt = modifiedAt
            self.records = records
            self.ruaPrefix = ruaPrefix
            self.skipWizard = skipWizard
            self.status = status
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare.EmailAuthDmarcReportResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing-dmarc-report": .missingDmarcReport
            case "multiple-dmarc-reports": .multipleDmarcReports
            case "missing-dmarc-rua": .missingDmarcRua
            case "cname-on-dmarc-record": .cnameOnDmarcRecord
            case "unauthorized-reporting-domain": .unauthorizedReportingDomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missingDmarcReport: "missing-dmarc-report"
        case .multipleDmarcReports: "multiple-dmarc-reports"
        case .missingDmarcRua: "missing-dmarc-rua"
        case .cnameOnDmarcRecord: "cname-on-dmarc-record"
        case .unauthorizedReportingDomain: "unauthorized-reporting-domain"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAuthDmarcReportResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missingDmarcReport
        case multipleDmarcReports
        case missingDmarcRua
        case cnameOnDmarcRecord
        case unauthorizedReportingDomain
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailEmailSettingsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailEmailSettingsResponseSingle.Success
        public var result: Cloudflare.EmailSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailEmailSettingsResponseSingle.Success, result: Cloudflare.EmailSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailEmailSettingsResponseSingle.Success {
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

extension Cloudflare.EmailEmailSettingsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDnsSettingsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailDnsSettingsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.EmailDnsRecord]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.EmailDnsRecord]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailDnsSettingsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.EmailDnsRecord]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.EmailDnsSettingsResponseCollection.Success {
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

extension Cloudflare.EmailDnsSettingsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailCatchAllRuleResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailCatchAllRuleResponseSingle.Success
        public var result: Cloudflare.EmailCatchAllRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailCatchAllRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailCatchAllRuleResponseSingle.Success, result: Cloudflare.EmailCatchAllRule?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailCatchAllRuleResponseSingle.Success {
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

extension Cloudflare.EmailCatchAllRuleResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRulesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailRulesResponseCollection.Success
        public var resultInfo: Cloudflare.EmailRulesResponseCollection.ResultInfo?
        public var result: [Cloudflare.EmailRules]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.EmailRulesResponseCollection.ResultInfo? = nil, result: [Cloudflare.EmailRules]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailRulesResponseCollection.Success,
            resultInfo: Cloudflare.EmailRulesResponseCollection.ResultInfo?,
            result: [Cloudflare.EmailRules]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.EmailRulesResponseCollection.Success {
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

extension Cloudflare.EmailRulesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.EmailRulesResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailRuleResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailRuleResponseSingle.Success
        public var result: Cloudflare.EmailRules?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailRules? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailRuleResponseSingle.Success, result: Cloudflare.EmailRules?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailRuleResponseSingle.Success {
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

extension Cloudflare.EmailRuleResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
