public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingSubdomainPreviewResponse.Success
        public var result: Cloudflare.EmailSendingSubdomainPreviewResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingSubdomainPreviewResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailSendingSubdomainPreviewResponse.Success,
            result: Cloudflare.EmailSendingSubdomainPreviewResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingSubdomainPreviewResponse.Success {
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

extension Cloudflare.EmailSendingSubdomainPreviewResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.EmailSendingSubdomainPreviewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.EmailSendingSubdomainConfigError]?
        public var records: [Cloudflare.EmailDnsRecord]?

        public init(errors: [Cloudflare.EmailSendingSubdomainConfigError]? = nil, records: [Cloudflare.EmailDnsRecord]? = nil) {
            self.errors = errors
            self.records = records
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainDnsStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Success
        public var result: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Success,
            result: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingSubdomainDnsStatusResponse.Success {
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

extension Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "unconfigured": .unconfigured
            case "unlocked": .unlocked
            case "misconfigured": .misconfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .unconfigured: "unconfigured"
        case .unlocked: "unlocked"
        case .misconfigured: "misconfigured"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case unconfigured
        case unlocked
        case misconfigured
        case other(String)
    }
}

extension Cloudflare.EmailSendingSubdomainDnsStatusResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.EmailSendingSubdomainDnsStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.EmailSendingSubdomainConfigError]?
        public var records: [Cloudflare.EmailDnsRecord]?
        public var status: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result.Status?

        public init(
            errors: [Cloudflare.EmailSendingSubdomainConfigError]? = nil,
            records: [Cloudflare.EmailDnsRecord]? = nil,
            status: Cloudflare.EmailSendingSubdomainDnsStatusResponse.Result.Status? = nil
        ) {
            self.errors = errors
            self.records = records
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainReputationComplaintsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingSubdomainReputationComplaintsResponse.Success
        public var result: Cloudflare.EmailSendingSubdomainReputationComplaints?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingSubdomainReputationComplaints? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailSendingSubdomainReputationComplaintsResponse.Success,
            result: Cloudflare.EmailSendingSubdomainReputationComplaints?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingSubdomainReputationComplaintsResponse.Success {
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

extension Cloudflare.EmailSendingSubdomainReputationComplaintsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingSubdomainsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.EmailSendingSubdomain]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.EmailSendingSubdomain]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.EmailSendingSubdomainsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.EmailSendingSubdomain]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingSubdomainsResponseCollection.Success {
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

extension Cloudflare.EmailSendingSubdomainsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSendingSubdomainResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailSendingSubdomainResponseSingle.Success
        public var result: Cloudflare.EmailSendingSubdomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSendingSubdomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailSendingSubdomainResponseSingle.Success, result: Cloudflare.EmailSendingSubdomain?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailSendingSubdomainResponseSingle.Success {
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

extension Cloudflare.EmailSendingSubdomainResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.EmailApiResponseSingle.Success {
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

extension Cloudflare.EmailApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallZonelockdownResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallZonelockdown]
        public let success: Cloudflare.FirewallZonelockdownResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallZonelockdown], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallZonelockdown],
            success: Cloudflare.FirewallZonelockdownResponseCollection.Success,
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

extension Cloudflare.FirewallZonelockdownResponseCollection.Success {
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

extension Cloudflare.FirewallZonelockdownResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallZonelockdownResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallZonelockdown
        public let success: Cloudflare.FirewallZonelockdownResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallZonelockdown) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallZonelockdown, success: Cloudflare.FirewallZonelockdownResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallZonelockdownResponseSingle.Success {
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

extension Cloudflare.FirewallZonelockdownResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRulesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallFilterRuleResponse]
        public let success: Cloudflare.FirewallFilterRulesResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallFilterRuleResponse], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallFilterRuleResponse],
            success: Cloudflare.FirewallFilterRulesResponseCollection.Success,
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

extension Cloudflare.FirewallFilterRulesResponseCollection.Success {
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

extension Cloudflare.FirewallFilterRulesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRulesResponseCollectionDelete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallFilterRuleResponse]
        public let success: Cloudflare.FirewallFilterRulesResponseCollectionDelete.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallFilterRuleResponse], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallFilterRuleResponse],
            success: Cloudflare.FirewallFilterRulesResponseCollectionDelete.Success,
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

extension Cloudflare.FirewallFilterRulesResponseCollectionDelete.Success {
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

extension Cloudflare.FirewallFilterRulesResponseCollectionDelete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRulesSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallFilterRuleResponse
        public let success: Cloudflare.FirewallFilterRulesSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallFilterRuleResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallFilterRuleResponse,
            success: Cloudflare.FirewallFilterRulesSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallFilterRulesSingleResponse.Success {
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

extension Cloudflare.FirewallFilterRulesSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterRulesSingleResponseDelete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallFilterRuleResponse
        public let success: Cloudflare.FirewallFilterRulesSingleResponseDelete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallFilterRuleResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallFilterRuleResponse,
            success: Cloudflare.FirewallFilterRulesSingleResponseDelete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallFilterRulesSingleResponseDelete.Success {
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

extension Cloudflare.FirewallFilterRulesSingleResponseDelete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFirewalluablockResponseSingle: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.FirewallFirewalluablock
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.FirewallFirewalluablockResponseSingle.Success

        public init(result: Cloudflare.FirewallFirewalluablock, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: Cloudflare.FirewallFirewalluablock,
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.FirewallFirewalluablockResponseSingle.Success
        ) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.FirewallFirewalluablockResponseSingle.Success {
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

extension Cloudflare.FirewallFirewalluablockResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum FirewallPackageResponseCollection: Hashable, Sendable, JSON.Coded {
        indirect case firewallApiResponseCollection(Cloudflare.FirewallApiResponseCollection)
        indirect case object(Cloudflare.FirewallPackageResponseCollection.Object)
        case other(JSON)
    }
}

extension Cloudflare.FirewallPackageResponseCollection {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) { return .firewallApiResponseCollection(try Cloudflare.FirewallApiResponseCollection.coder.parse(json: json)) }
                if json.isObject { return .object(try Cloudflare.FirewallPackageResponseCollection.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .firewallApiResponseCollection(let value): try Cloudflare.FirewallApiResponseCollection.coder.json(value)
                case .object(let value): try Cloudflare.FirewallPackageResponseCollection.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FirewallPackageResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.FirewallPackage]?

        public init(result: [Cloudflare.FirewallPackage]? = nil) {
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.HealthchecksHealthchecks
        public let success: Cloudflare.HealthchecksSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HealthchecksHealthchecks) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HealthchecksHealthchecks, success: Cloudflare.HealthchecksSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.HealthchecksSingleResponse.Success {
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

extension Cloudflare.HealthchecksSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.HealthchecksHealthchecks]
        public let success: Cloudflare.HealthchecksResponseCollection.Success
        public var resultInfo: Cloudflare.HealthchecksResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.HealthchecksHealthchecks], resultInfo: Cloudflare.HealthchecksResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.HealthchecksHealthchecks],
            success: Cloudflare.HealthchecksResponseCollection.Success,
            resultInfo: Cloudflare.HealthchecksResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.HealthchecksResponseCollection.Success {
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

extension Cloudflare.HealthchecksResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFlowsGetReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.GetFlowsGetReply.Result
        public var success: Bool

        public init(result: Cloudflare.GetFlowsGetReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Provider.ProviderValue {
    public var description: String { rawValue }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Provider.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Provider {
    public enum ProviderValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastly
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Provider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case provider
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("fastly") && json["type"] == .string("provider") {
                    return .provider(try Cloudflare.GetFlowsGetReply.Result.Flows.Provider.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Cloudflare.GetFlowsGetReply.Result.Flows.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try Cloudflare.GetFlowsGetReply.Result.Flows.Provider.coder.json(value)
                case .custom(let value): try Cloudflare.GetFlowsGetReply.Result.Flows.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public let provider: Cloudflare.GetFlowsGetReply.Result.Flows.Provider.ProviderValue
        public let type: Cloudflare.GetFlowsGetReply.Result.Flows.Provider.TypeValue
        public var version: Double

        public init(enabled: Bool, version: Double) {
            self.enabled = enabled
            self.version = version
            self.provider = .fastly
            self.type = .provider
        }

        private init(enabled: Bool, provider: Cloudflare.GetFlowsGetReply.Result.Flows.Provider.ProviderValue, type: Cloudflare.GetFlowsGetReply.Result.Flows.Provider.TypeValue, version: Double) {
            self.enabled = enabled
            self.provider = provider
            self.type = type
            self.version = version
        }
    }
}

extension Cloudflare.GetFlowsGetReply.Result.Flows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var transformations: [Cloudflare.Transformations]
        public var trigger: Cloudflare.Trigger2
        public let type: Cloudflare.GetFlowsGetReply.Result.Flows.Custom.TypeValue

        public init(enabled: Bool, name: String, transformations: [Cloudflare.Transformations], trigger: Cloudflare.Trigger2) {
            self.enabled = enabled
            self.name = name
            self.transformations = transformations
            self.trigger = trigger
            self.type = .custom
        }

        private init(enabled: Bool, name: String, transformations: [Cloudflare.Transformations], trigger: Cloudflare.Trigger2, type: Cloudflare.GetFlowsGetReply.Result.Flows.Custom.TypeValue) {
            self.enabled = enabled
            self.name = name
            self.transformations = transformations
            self.trigger = trigger
            self.type = type
        }
    }
}

extension Cloudflare.GetFlowsGetReply.Result {
    public enum Flows: Hashable, Sendable, JSON.Coded {
        indirect case provider(Cloudflare.GetFlowsGetReply.Result.Flows.Provider)
        indirect case custom(Cloudflare.GetFlowsGetReply.Result.Flows.Custom)
        case other(JSON)
    }
}

extension Cloudflare.GetFlowsGetReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var flows: [Cloudflare.GetFlowsGetReply.Result.Flows]
        public var version: Double
        public var etag: String?

        public init(flows: [Cloudflare.GetFlowsGetReply.Result.Flows], version: Double, etag: String? = nil) {
            self.flows = flows
            self.version = version
            self.etag = etag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesIngressSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSinkholesIngressSingleResponse.Success
        public var result: Cloudflare.IntelSinkholesIngressItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IntelSinkholesIngressItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelSinkholesIngressSingleResponse.Success, result: Cloudflare.IntelSinkholesIngressItem?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSinkholesIngressSingleResponse.Success {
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

extension Cloudflare.IntelSinkholesIngressSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
