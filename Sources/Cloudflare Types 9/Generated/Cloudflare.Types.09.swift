public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseToggle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.WadPublicResponseToggle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.WadPublicResponseToggle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseToggle.Success {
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

extension Cloudflare.WadPublicResponseToggle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseCustomScanCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.WadPublicCustomScan]
        public let success: Cloudflare.WadPublicResponseCustomScanCollection.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.WadPublicCustomScan]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.WadPublicCustomScan],
            success: Cloudflare.WadPublicResponseCustomScanCollection.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseCustomScanCollection.Success {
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

extension Cloudflare.WadPublicResponseCustomScanCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseStatus2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.WadPublicStatus2
        public let success: Cloudflare.WadPublicResponseStatus2.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicStatus2) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicStatus2, success: Cloudflare.WadPublicResponseStatus2.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseStatus2.Success {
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

extension Cloudflare.WadPublicResponseStatus2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesRuleGroupResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.WafManagedRulesRuleGroupResponseCollection.Success
        public var result: [Cloudflare.WafManagedRulesSchemasGroup]
        public var resultInfo: Cloudflare.WafManagedRulesResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.WafManagedRulesSchemasGroup], resultInfo: Cloudflare.WafManagedRulesResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.WafManagedRulesRuleGroupResponseCollection.Success,
            result: [Cloudflare.WafManagedRulesSchemasGroup],
            resultInfo: Cloudflare.WafManagedRulesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WafManagedRulesRuleGroupResponseCollection.Success {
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

extension Cloudflare.WafManagedRulesRuleGroupResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesRuleGroupResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.WafManagedRulesRuleGroupResponseSingle.Success
        public var result: JSON

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.WafManagedRulesRuleGroupResponseSingle.Success, result: JSON) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WafManagedRulesRuleGroupResponseSingle.Success {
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

extension Cloudflare.WafManagedRulesRuleGroupResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesRuleResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.WafManagedRulesRuleResponseSingle.Success
        public var result: JSON

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.WafManagedRulesRuleResponseSingle.Success, result: JSON) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WafManagedRulesRuleResponseSingle.Success {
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

extension Cloudflare.WafManagedRulesRuleResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum Trigger2: Hashable, Sendable, JSON.Coded {
        indirect case and(Cloudflare.Trigger2.And)
        indirect case or(Cloudflare.Trigger2.Or)
        indirect case path(Cloudflare.Trigger2.Path)
        indirect case `extension`(Cloudflare.Trigger2.Extension)
        indirect case queryParam(Cloudflare.Trigger2.QueryParam)
        case other(JSON)
    }
}

extension Cloudflare.Trigger2.And.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Trigger2.And {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case and
    }
}

extension Cloudflare.Trigger2.Or.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Trigger2.Or {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case or
    }
}

extension Cloudflare.Trigger2.Path.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Trigger2.Path {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}

extension Cloudflare.Trigger2.Extension.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Trigger2.Extension {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `extension`
    }
}

extension Cloudflare.Trigger2.QueryParam.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Trigger2.QueryParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryParam = "query-param"
    }
}

extension Cloudflare.Trigger2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("and") { return .and(try Cloudflare.Trigger2.And.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("or") { return .or(try Cloudflare.Trigger2.Or.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("path") { return .path(try Cloudflare.Trigger2.Path.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extension") { return .`extension`(try Cloudflare.Trigger2.Extension.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query-param") { return .queryParam(try Cloudflare.Trigger2.QueryParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .and(let value): try Cloudflare.Trigger2.And.coder.json(value)
                case .or(let value): try Cloudflare.Trigger2.Or.coder.json(value)
                case .path(let value): try Cloudflare.Trigger2.Path.coder.json(value)
                case .`extension`(let value): try Cloudflare.Trigger2.Extension.coder.json(value)
                case .queryParam(let value): try Cloudflare.Trigger2.QueryParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Trigger2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct And: Hashable, Sendable, JSON.Coded {
        public var triggers: [JSON]
        public let type: Cloudflare.Trigger2.And.TypeValue

        public init(triggers: [JSON]) {
            self.triggers = triggers
            self.type = .and
        }

        private init(triggers: [JSON], type: Cloudflare.Trigger2.And.TypeValue) {
            self.triggers = triggers
            self.type = type
        }
    }
}

extension Cloudflare.Trigger2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Or: Hashable, Sendable, JSON.Coded {
        public var triggers: [JSON]
        public let type: Cloudflare.Trigger2.Or.TypeValue

        public init(triggers: [JSON]) {
            self.triggers = triggers
            self.type = .or
        }

        private init(triggers: [JSON], type: Cloudflare.Trigger2.Or.TypeValue) {
            self.triggers = triggers
            self.type = type
        }
    }
}

extension Cloudflare.Trigger2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Path: Hashable, Sendable, JSON.Coded {
        public var paths: [String]
        public let type: Cloudflare.Trigger2.Path.TypeValue

        public init(paths: [String]) {
            self.paths = paths
            self.type = .path
        }

        private init(paths: [String], type: Cloudflare.Trigger2.Path.TypeValue) {
            self.paths = paths
            self.type = type
        }
    }
}

extension Cloudflare.Trigger2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Extension: Hashable, Sendable, JSON.Coded {
        public var extensions: [String]
        public let type: Cloudflare.Trigger2.Extension.TypeValue

        public init(extensions: [String]) {
            self.extensions = extensions
            self.type = .`extension`
        }

        private init(extensions: [String], type: Cloudflare.Trigger2.Extension.TypeValue) {
            self.extensions = extensions
            self.type = type
        }
    }
}

extension Cloudflare.Trigger2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParam: Hashable, Sendable, JSON.Coded {
        public var params: [Cloudflare.Transformations]
        public let type: Cloudflare.Trigger2.QueryParam.TypeValue

        public init(params: [Cloudflare.Transformations]) {
            self.params = params
            self.type = .queryParam
        }

        private init(params: [Cloudflare.Transformations], type: Cloudflare.Trigger2.QueryParam.TypeValue) {
            self.params = params
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseCustomDetectionCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.WadPublicCustomDetection]
        public let success: Cloudflare.WadPublicResponseCustomDetectionCollection.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.WadPublicCustomDetection]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.WadPublicCustomDetection],
            success: Cloudflare.WadPublicResponseCustomDetectionCollection.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseCustomDetectionCollection.Success {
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

extension Cloudflare.WadPublicResponseCustomDetectionCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseCustomDetection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.WadPublicCustomDetection
        public let success: Cloudflare.WadPublicResponseCustomDetection.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicCustomDetection) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.WadPublicCustomDetection,
            success: Cloudflare.WadPublicResponseCustomDetection.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseCustomDetection.Success {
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

extension Cloudflare.WadPublicResponseCustomDetection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.WadPublicApiResponseCommon.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.WadPublicApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicApiResponseCommon.Success {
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

extension Cloudflare.WadPublicApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicResponseStatus: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.WadPublicStatus
        public let success: Cloudflare.WadPublicResponseStatus.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicStatus) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.WadPublicStatus, success: Cloudflare.WadPublicResponseStatus.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.WadPublicResponseStatus.Success {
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

extension Cloudflare.WadPublicResponseStatus {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneObservabilityTracingRulesGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.ZoneObservabilityTracingRulesGetReply.Result
        public let success: Cloudflare.ZoneObservabilityTracingRulesGetReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.ZoneObservabilityTracingRulesGetReply.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: Cloudflare.ZoneObservabilityTracingRulesGetReply.Result,
            success: Cloudflare.ZoneObservabilityTracingRulesGetReply.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ZoneObservabilityTracingRulesGetReply.Success {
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

extension Cloudflare.ZoneObservabilityTracingRulesGetReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var rules: [Cloudflare.Rules]

        public init(rules: [Cloudflare.Rules]) {
            self.rules = rules
        }
    }
}

extension Cloudflare.ZoneObservabilityTracingRulesGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneObservabilityTracingSettingsGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result
        public let success: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages4],
            result: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result,
            success: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result.PropagationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "authenticated": .authenticated
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .authenticated: "authenticated"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result {
    public enum PropagationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case authenticated
        case reject
        case other(String)
    }
}

extension Cloudflare.ZoneObservabilityTracingSettingsGetReply.Success {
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

extension Cloudflare.ZoneObservabilityTracingSettingsGetReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]
        public var enabled: Bool
        public var forwardContext: Bool
        public var persist: Bool
        public var propagationPolicy: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result.PropagationPolicy
        public var samplingRatio: Double

        public init(
            destinations: [String],
            enabled: Bool,
            forwardContext: Bool,
            persist: Bool,
            propagationPolicy: Cloudflare.ZoneObservabilityTracingSettingsGetReply.Result.PropagationPolicy,
            samplingRatio: Double
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.forwardContext = forwardContext
            self.persist = persist
            self.propagationPolicy = propagationPolicy
            self.samplingRatio = samplingRatio
        }
    }
}

extension Cloudflare.ZoneObservabilityTracingSettingsGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPageRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.ZonesPageRule.Actions]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var priority: Int64
        public var status: Cloudflare.ZonesPageRule.Status
        public var targets: [Cloudflare.ZonesUrlTarget]

        public init(
            actions: [Cloudflare.ZonesPageRule.Actions],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            priority: Int64,
            status: Cloudflare.ZonesPageRule.Status,
            targets: [Cloudflare.ZonesUrlTarget]
        ) {
            self.actions = actions
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.priority = priority
            self.status = status
            self.targets = targets
        }
    }
}

extension Cloudflare.ZonesPageRule.Actions {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAlwaysUseHttps(try Cloudflare.ZonesAlwaysUseHttps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAutomaticHttpsRewrites(try Cloudflare.ZonesAutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCacheTtl(try Cloudflare.ZonesBrowserCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCheck(try Cloudflare.ZonesBrowserCheck.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBypassCacheOnCookie(try Cloudflare.ZonesBypassCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheByDeviceType(try Cloudflare.ZonesCacheByDeviceType.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheDeceptionArmor(try Cloudflare.ZonesCacheDeceptionArmor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheKeyFields(try Cloudflare.ZonesCacheKeyFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheLevel(try Cloudflare.ZonesCacheLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheOnCookie(try Cloudflare.ZonesCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheTtlByStatus(try Cloudflare.ZonesCacheTtlByStatus.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableApps(try Cloudflare.ZonesDisableApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisablePerformance(try Cloudflare.ZonesDisablePerformance.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableSecurity(try Cloudflare.ZonesDisableSecurity.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableZaraz(try Cloudflare.ZonesDisableZaraz.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEdgeCacheTtl(try Cloudflare.ZonesEdgeCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEmailObfuscation(try Cloudflare.ZonesEmailObfuscation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesExplicitCacheControl(try Cloudflare.ZonesExplicitCacheControl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesForwardingUrl(try Cloudflare.ZonesForwardingUrl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesHostHeaderOverride(try Cloudflare.ZonesHostHeaderOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesIpGeolocation(try Cloudflare.ZonesIpGeolocation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesMirage(try Cloudflare.ZonesMirage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticEncryption(try Cloudflare.ZonesOpportunisticEncryption.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOriginErrorPagePassThru(try Cloudflare.ZonesOriginErrorPagePassThru.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesPolish(try Cloudflare.ZonesPolish.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResolveOverride(try Cloudflare.ZonesResolveOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRespectStrongEtag(try Cloudflare.ZonesRespectStrongEtag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResponseBuffering(try Cloudflare.ZonesResponseBuffering.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRocketLoader(try Cloudflare.ZonesRocketLoader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSecurityLevel(try Cloudflare.ZonesSecurityLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSortQueryStringForCache(try Cloudflare.ZonesSortQueryStringForCache.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSsl(try Cloudflare.ZonesSsl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesTrueClientIpHeader(try Cloudflare.ZonesTrueClientIpHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .zonesWaf(try Cloudflare.ZonesWaf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zonesAlwaysUseHttps(let value): try Cloudflare.ZonesAlwaysUseHttps.coder.json(value)
                case .zonesAutomaticHttpsRewrites(let value): try Cloudflare.ZonesAutomaticHttpsRewrites.coder.json(value)
                case .zonesBrowserCacheTtl(let value): try Cloudflare.ZonesBrowserCacheTtl.coder.json(value)
                case .zonesBrowserCheck(let value): try Cloudflare.ZonesBrowserCheck.coder.json(value)
                case .zonesBypassCacheOnCookie(let value): try Cloudflare.ZonesBypassCacheOnCookie.coder.json(value)
                case .zonesCacheByDeviceType(let value): try Cloudflare.ZonesCacheByDeviceType.coder.json(value)
                case .zonesCacheDeceptionArmor(let value): try Cloudflare.ZonesCacheDeceptionArmor.coder.json(value)
                case .zonesCacheKeyFields(let value): try Cloudflare.ZonesCacheKeyFields.coder.json(value)
                case .zonesCacheLevel(let value): try Cloudflare.ZonesCacheLevel.coder.json(value)
                case .zonesCacheOnCookie(let value): try Cloudflare.ZonesCacheOnCookie.coder.json(value)
                case .zonesCacheTtlByStatus(let value): try Cloudflare.ZonesCacheTtlByStatus.coder.json(value)
                case .zonesDisableApps(let value): try Cloudflare.ZonesDisableApps.coder.json(value)
                case .zonesDisablePerformance(let value): try Cloudflare.ZonesDisablePerformance.coder.json(value)
                case .zonesDisableSecurity(let value): try Cloudflare.ZonesDisableSecurity.coder.json(value)
                case .zonesDisableZaraz(let value): try Cloudflare.ZonesDisableZaraz.coder.json(value)
                case .zonesEdgeCacheTtl(let value): try Cloudflare.ZonesEdgeCacheTtl.coder.json(value)
                case .zonesEmailObfuscation(let value): try Cloudflare.ZonesEmailObfuscation.coder.json(value)
                case .zonesExplicitCacheControl(let value): try Cloudflare.ZonesExplicitCacheControl.coder.json(value)
                case .zonesForwardingUrl(let value): try Cloudflare.ZonesForwardingUrl.coder.json(value)
                case .zonesHostHeaderOverride(let value): try Cloudflare.ZonesHostHeaderOverride.coder.json(value)
                case .zonesIpGeolocation(let value): try Cloudflare.ZonesIpGeolocation.coder.json(value)
                case .zonesMirage(let value): try Cloudflare.ZonesMirage.coder.json(value)
                case .zonesOpportunisticEncryption(let value): try Cloudflare.ZonesOpportunisticEncryption.coder.json(value)
                case .zonesOriginErrorPagePassThru(let value): try Cloudflare.ZonesOriginErrorPagePassThru.coder.json(value)
                case .zonesPolish(let value): try Cloudflare.ZonesPolish.coder.json(value)
                case .zonesResolveOverride(let value): try Cloudflare.ZonesResolveOverride.coder.json(value)
                case .zonesRespectStrongEtag(let value): try Cloudflare.ZonesRespectStrongEtag.coder.json(value)
                case .zonesResponseBuffering(let value): try Cloudflare.ZonesResponseBuffering.coder.json(value)
                case .zonesRocketLoader(let value): try Cloudflare.ZonesRocketLoader.coder.json(value)
                case .zonesSecurityLevel(let value): try Cloudflare.ZonesSecurityLevel.coder.json(value)
                case .zonesSortQueryStringForCache(let value): try Cloudflare.ZonesSortQueryStringForCache.coder.json(value)
                case .zonesSsl(let value): try Cloudflare.ZonesSsl.coder.json(value)
                case .zonesTrueClientIpHeader(let value): try Cloudflare.ZonesTrueClientIpHeader.coder.json(value)
                case .zonesWaf(let value): try Cloudflare.ZonesWaf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesPageRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesPageRule {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case zonesAlwaysUseHttps(Cloudflare.ZonesAlwaysUseHttps)
        indirect case zonesAutomaticHttpsRewrites(Cloudflare.ZonesAutomaticHttpsRewrites)
        indirect case zonesBrowserCacheTtl(Cloudflare.ZonesBrowserCacheTtl)
        indirect case zonesBrowserCheck(Cloudflare.ZonesBrowserCheck)
        indirect case zonesBypassCacheOnCookie(Cloudflare.ZonesBypassCacheOnCookie)
        indirect case zonesCacheByDeviceType(Cloudflare.ZonesCacheByDeviceType)
        indirect case zonesCacheDeceptionArmor(Cloudflare.ZonesCacheDeceptionArmor)
        indirect case zonesCacheKeyFields(Cloudflare.ZonesCacheKeyFields)
        indirect case zonesCacheLevel(Cloudflare.ZonesCacheLevel)
        indirect case zonesCacheOnCookie(Cloudflare.ZonesCacheOnCookie)
        indirect case zonesCacheTtlByStatus(Cloudflare.ZonesCacheTtlByStatus)
        indirect case zonesDisableApps(Cloudflare.ZonesDisableApps)
        indirect case zonesDisablePerformance(Cloudflare.ZonesDisablePerformance)
        indirect case zonesDisableSecurity(Cloudflare.ZonesDisableSecurity)
        indirect case zonesDisableZaraz(Cloudflare.ZonesDisableZaraz)
        indirect case zonesEdgeCacheTtl(Cloudflare.ZonesEdgeCacheTtl)
        indirect case zonesEmailObfuscation(Cloudflare.ZonesEmailObfuscation)
        indirect case zonesExplicitCacheControl(Cloudflare.ZonesExplicitCacheControl)
        indirect case zonesForwardingUrl(Cloudflare.ZonesForwardingUrl)
        indirect case zonesHostHeaderOverride(Cloudflare.ZonesHostHeaderOverride)
        indirect case zonesIpGeolocation(Cloudflare.ZonesIpGeolocation)
        indirect case zonesMirage(Cloudflare.ZonesMirage)
        indirect case zonesOpportunisticEncryption(Cloudflare.ZonesOpportunisticEncryption)
        indirect case zonesOriginErrorPagePassThru(Cloudflare.ZonesOriginErrorPagePassThru)
        indirect case zonesPolish(Cloudflare.ZonesPolish)
        indirect case zonesResolveOverride(Cloudflare.ZonesResolveOverride)
        indirect case zonesRespectStrongEtag(Cloudflare.ZonesRespectStrongEtag)
        indirect case zonesResponseBuffering(Cloudflare.ZonesResponseBuffering)
        indirect case zonesRocketLoader(Cloudflare.ZonesRocketLoader)
        indirect case zonesSecurityLevel(Cloudflare.ZonesSecurityLevel)
        indirect case zonesSortQueryStringForCache(Cloudflare.ZonesSortQueryStringForCache)
        indirect case zonesSsl(Cloudflare.ZonesSsl)
        indirect case zonesTrueClientIpHeader(Cloudflare.ZonesTrueClientIpHeader)
        indirect case zonesWaf(Cloudflare.ZonesWaf)
        case other(JSON)
    }
}

extension Cloudflare.ZonesPageRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}
