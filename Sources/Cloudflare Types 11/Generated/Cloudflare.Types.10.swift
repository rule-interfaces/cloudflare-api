public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagKeysResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTagKeysResponseCollection.Success
        public var result: [String]?
        public var resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]? = nil, resultInfo: Cloudflare.ResourceTaggingCursorResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTagKeysResponseCollection.Success,
            result: [String]?,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ResourceTaggingTagKeysResponseCollection.Success {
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

extension Cloudflare.ResourceTaggingTagKeysResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagSuggestionsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTagSuggestionsResponseCollection.Success
        public var result: [Cloudflare.ResourceTaggingTagSuggestion]?
        public var resultInfo: Cloudflare.ResourceTaggingTagSuggestionsResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [Cloudflare.ResourceTaggingTagSuggestion]? = nil,
            resultInfo: Cloudflare.ResourceTaggingTagSuggestionsResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTagSuggestionsResponseCollection.Success,
            result: [Cloudflare.ResourceTaggingTagSuggestion]?,
            resultInfo: Cloudflare.ResourceTaggingTagSuggestionsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ResourceTaggingTagSuggestionsResponseCollection.Success {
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

extension Cloudflare.ResourceTaggingTagSuggestionsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagKeySummaryResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTagKeySummaryResponseCollection.Success
        public var result: [Cloudflare.ResourceTaggingTagKeySummary]?
        public var resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [Cloudflare.ResourceTaggingTagKeySummary]? = nil,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTagKeySummaryResponseCollection.Success,
            result: [Cloudflare.ResourceTaggingTagKeySummary]?,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ResourceTaggingTagKeySummaryResponseCollection.Success {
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

extension Cloudflare.ResourceTaggingTagKeySummaryResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTagValuesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTagValuesResponseCollection.Success
        public var result: [String]?
        public var resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String]? = nil, resultInfo: Cloudflare.ResourceTaggingCursorResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTagValuesResponseCollection.Success,
            result: [String]?,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ResourceTaggingTagValuesResponseCollection.Success {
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

extension Cloudflare.ResourceTaggingTagValuesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamPermissionsGroupResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamPermissionsGroupResponseCollection.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamPermissionsGroupResponseCollection.Result]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.IamResultInfo? = nil,
            result: [Cloudflare.IamPermissionsGroupResponseCollection.Result]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamPermissionsGroupResponseCollection.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamPermissionsGroupResponseCollection.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection.Success {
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

extension Cloudflare.IamPermissionsGroupResponseCollection.Result.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "developer_platform": .developerPlatform
            case "ai_and_machine_learning": .aiAndMachineLearning
            case "dns_and_zones": .dnsAndZones
            case "app_security": .appSecurity
            case "rules_and_configuration": .rulesAndConfiguration
            case "cloudflare_one_and_zero_trust": .cloudflareOneAndZeroTrust
            case "analytics_and_logs": .analyticsAndLogs
            case "network_services": .networkServices
            case "media": .media
            case "email_and_messaging": .emailAndMessaging
            case "cache_and_performance": .cacheAndPerformance
            case "account_and_billing": .accountAndBilling
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developerPlatform: "developer_platform"
        case .aiAndMachineLearning: "ai_and_machine_learning"
        case .dnsAndZones: "dns_and_zones"
        case .appSecurity: "app_security"
        case .rulesAndConfiguration: "rules_and_configuration"
        case .cloudflareOneAndZeroTrust: "cloudflare_one_and_zero_trust"
        case .analyticsAndLogs: "analytics_and_logs"
        case .networkServices: "network_services"
        case .media: "media"
        case .emailAndMessaging: "email_and_messaging"
        case .cacheAndPerformance: "cache_and_performance"
        case .accountAndBilling: "account_and_billing"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection.Result.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.cloudflare.api.account": .comCloudflareApiAccount
            case "com.cloudflare.api.account.zone": .comCloudflareApiAccountZone
            case "com.cloudflare.api.user": .comCloudflareApiUser
            case "com.cloudflare.edge.r2.bucket": .comCloudflareEdgeR2Bucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comCloudflareApiAccount: "com.cloudflare.api.account"
        case .comCloudflareApiAccountZone: "com.cloudflare.api.account.zone"
        case .comCloudflareApiUser: "com.cloudflare.api.user"
        case .comCloudflareEdgeR2Bucket: "com.cloudflare.edge.r2.bucket"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection.Result {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerPlatform
        case aiAndMachineLearning
        case dnsAndZones
        case appSecurity
        case rulesAndConfiguration
        case cloudflareOneAndZeroTrust
        case analyticsAndLogs
        case networkServices
        case media
        case emailAndMessaging
        case cacheAndPerformance
        case accountAndBilling
        case other
        case otherValue(String)
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection.Result {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comCloudflareApiAccount
        case comCloudflareApiAccountZone
        case comCloudflareApiUser
        case comCloudflareEdgeR2Bucket
        case other(String)
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamPermissionsGroupResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var category: Cloudflare.IamPermissionsGroupResponseCollection.Result.Category?
        public var id: String?
        public var isSelectable: Bool?
        public var name: String?
        public var scopes: [Cloudflare.IamPermissionsGroupResponseCollection.Result.Scopes]?

        public init(
            category: Cloudflare.IamPermissionsGroupResponseCollection.Result.Category? = nil,
            id: String? = nil,
            isSelectable: Bool? = nil,
            name: String? = nil,
            scopes: [Cloudflare.IamPermissionsGroupResponseCollection.Result.Scopes]? = nil
        ) {
            self.category = category
            self.id = id
            self.isSelectable = isSelectable
            self.name = name
            self.scopes = scopes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamTokenVerifyResponseSingleSegment: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamTokenVerifyResponseSingleSegment.Success
        public var result: Cloudflare.IamTokenVerifyResponseSingleSegment.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamTokenVerifyResponseSingleSegment.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamTokenVerifyResponseSingleSegment.Success,
            result: Cloudflare.IamTokenVerifyResponseSingleSegment.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamTokenVerifyResponseSingleSegment.Success {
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

extension Cloudflare.IamTokenVerifyResponseSingleSegment.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamTokenVerifyResponseSingleSegment.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case expired
        case other(String)
    }
}

extension Cloudflare.IamTokenVerifyResponseSingleSegment {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamTokenVerifyResponseSingleSegment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Cloudflare.IamTokenVerifyResponseSingleSegment.Result.Status
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: Cloudflare.IamTokenVerifyResponseSingleSegment.Result.Status,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamResponseSingleValue: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamResponseSingleValue.Success
        public var result: String?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamResponseSingleValue.Success, result: String?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamResponseSingleValue.Success {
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

extension Cloudflare.IamResponseSingleValue {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.IamResponseSingleValue: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errors": errors as Any,
                "messages": messages as Any,
                "result": result.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var calculations: [Cloudflare.Calculations]?
        public var datasets: [String]?
        @Named("filterCombination")
        public var filterCombination: Cloudflare.Parameters.FilterCombination?
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]?
        @Named("groupBys")
        public var groupBys: [Cloudflare.GroupBys]?
        public var havings: [Cloudflare.Havings]?
        public var limit: Int64?
        public var needle: Cloudflare.Needle?
        @Named("orderBy")
        public var orderBy: Cloudflare.OrderBy?

        public init(
            calculations: [Cloudflare.Calculations]? = nil,
            datasets: [String]? = nil,
            filterCombination: Cloudflare.Parameters.FilterCombination? = nil,
            filters: [Cloudflare.WorkersObservabilityFilterNode]? = nil,
            groupBys: [Cloudflare.GroupBys]? = nil,
            havings: [Cloudflare.Havings]? = nil,
            limit: Int64? = nil,
            needle: Cloudflare.Needle? = nil,
            orderBy: Cloudflare.OrderBy? = nil
        ) {
            self.calculations = calculations
            self.datasets = datasets
            self.filterCombination = filterCombination
            self.filters = filters
            self.groupBys = groupBys
            self.havings = havings
            self.limit = limit
            self.needle = needle
            self.orderBy = orderBy
        }
    }
}

extension Cloudflare.Parameters.FilterCombination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "AND": .and2
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .and2: "AND"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Parameters {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters4: Hashable, Sendable, JSON.Coded {
        public var calculations: [Cloudflare.Calculations]?
        public var datasets: [String]?
        @Named("filterCombination")
        public var filterCombination: Cloudflare.Parameters4.FilterCombination?
        public var filters: [Cloudflare.Parameters4.Filters]?
        @Named("groupBys")
        public var groupBys: [Cloudflare.GroupBys]?
        public var havings: [Cloudflare.Havings]?
        public var limit: Int64?
        public var needle: Cloudflare.Needle?
        @Named("orderBy")
        public var orderBy: Cloudflare.OrderBy?

        public init(
            calculations: [Cloudflare.Calculations]? = nil,
            datasets: [String]? = nil,
            filterCombination: Cloudflare.Parameters4.FilterCombination? = nil,
            filters: [Cloudflare.Parameters4.Filters]? = nil,
            groupBys: [Cloudflare.GroupBys]? = nil,
            havings: [Cloudflare.Havings]? = nil,
            limit: Int64? = nil,
            needle: Cloudflare.Needle? = nil,
            orderBy: Cloudflare.OrderBy? = nil
        ) {
            self.calculations = calculations
            self.datasets = datasets
            self.filterCombination = filterCombination
            self.filters = filters
            self.groupBys = groupBys
            self.havings = havings
            self.limit = limit
            self.needle = needle
            self.orderBy = orderBy
        }
    }
}

extension Cloudflare.Parameters4.FilterCombination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "AND": .and2
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .and2: "AND"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Parameters4.Filters.FilterCombination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            case "AND": .and2
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .and2: "AND"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Parameters4.Filters.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "filter": .filter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .filter: "filter"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Parameters4.Filters.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Parameters4.Filters.Value {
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

extension Cloudflare.Parameters4.Filters {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension Cloudflare.Parameters4.Filters {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case filter
        case other(String)
    }
}

extension Cloudflare.Parameters4.Filters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare.Parameters4.Filters {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Parameters4 {
    public enum FilterCombination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case and2
        case or2
        case other(String)
    }
}

extension Cloudflare.Parameters4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("filterCombination")
        public var filterCombination: Cloudflare.Parameters4.Filters.FilterCombination?
        public var filters: [Cloudflare.WorkersObservabilityFilterNode]?
        public var kind: Cloudflare.Parameters4.Filters.Kind?
        public var key: String?
        public var operation: String?
        public var type: Cloudflare.Parameters4.Filters.TypeValue?
        public var value: Cloudflare.Parameters4.Filters.Value?

        public init(
            filterCombination: Cloudflare.Parameters4.Filters.FilterCombination? = nil,
            filters: [Cloudflare.WorkersObservabilityFilterNode]? = nil,
            kind: Cloudflare.Parameters4.Filters.Kind? = nil,
            key: String? = nil,
            operation: String? = nil,
            type: Cloudflare.Parameters4.Filters.TypeValue? = nil,
            value: Cloudflare.Parameters4.Filters.Value? = nil
        ) {
            self.filterCombination = filterCombination
            self.filters = filters
            self.kind = kind
            self.key = key
            self.operation = operation
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamResponseCollectionAccounts: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamResponseCollectionAccounts.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamAccount]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamAccount]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamResponseCollectionAccounts.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamAccount]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamResponseCollectionAccounts.Success {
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

extension Cloudflare.IamResponseCollectionAccounts {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamResponseSingleAccount: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamResponseSingleAccount.Success
        public var result: Cloudflare.IamAccount?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamAccount? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamResponseSingleAccount.Success, result: Cloudflare.IamAccount?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamResponseSingleAccount.Success {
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

extension Cloudflare.IamResponseSingleAccount {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionOauthScopesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionOauthScopesResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamOauthScope]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamOauthScope]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionOauthScopesResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamOauthScope]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionOauthScopesResponse.Success {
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

extension Cloudflare.IamCollectionOauthScopesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMember: Hashable, Sendable, JSON.Coded {
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var meta: [String: JSON]
        public var status: Cloudflare.OrganizationsMember.Status
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Cloudflare.OrganizationsMemberSubjectUser
        public var policies: [Cloudflare.OrganizationsMemberPolicy]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            meta: [String: JSON],
            status: Cloudflare.OrganizationsMember.Status,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            user: Cloudflare.OrganizationsMemberSubjectUser,
            policies: [Cloudflare.OrganizationsMemberPolicy]? = nil
        ) {
            self.createTime = createTime
            self.id = id
            self.meta = meta
            self.status = status
            self.updateTime = updateTime
            self.user = user
            self.policies = policies
        }
    }
}

extension Cloudflare.OrganizationsMember.Status {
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

extension Cloudflare.OrganizationsMember {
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
    public struct OrganizationsCreateSingleMember: Hashable, Sendable, JSON.Coded {
        public var user: Cloudflare.OrganizationsCreateSingleMember.User
        public var policies: [Cloudflare.OrganizationsMemberPolicy]?

        public init(user: Cloudflare.OrganizationsCreateSingleMember.User, policies: [Cloudflare.OrganizationsMemberPolicy]? = nil) {
            self.user = user
            self.policies = policies
        }
    }
}

extension Cloudflare.OrganizationsCreateSingleMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
