public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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
    public struct AddressingSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingSingleResponse.Success
        public var result: Cloudflare.AddressingIpamPrefixes?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingIpamPrefixes? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingSingleResponse.Success, result: Cloudflare.AddressingIpamPrefixes?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingSingleResponse.Success {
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

extension Cloudflare.AddressingSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.AddressingApiResponseSingle.Success {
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

extension Cloudflare.AddressingApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMemoryMemoryGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: Cloudflare.AgentMemoryMemoryGetReply.Result
        public let success: Cloudflare.AgentMemoryMemoryGetReply.Success

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: Cloudflare.AgentMemoryMemoryGetReply.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: Cloudflare.AgentMemoryMemoryGetReply.Result, success: Cloudflare.AgentMemoryMemoryGetReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AgentMemoryMemoryGetReply.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fact": .fact
            case "event": .event
            case "instruction": .instruction
            case "task": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fact: "fact"
        case .event: "event"
        case .instruction: "instruction"
        case .task: "task"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AgentMemoryMemoryGetReply.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fact
        case event
        case instruction
        case task
        case other(String)
    }
}

extension Cloudflare.AgentMemoryMemoryGetReply.Success {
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

extension Cloudflare.AgentMemoryMemoryGetReply {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var summary: String
        public var type: Cloudflare.AgentMemoryMemoryGetReply.Result.TypeValue
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sessionId")
        public var sessionId: String?

        public init(
            content: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            summary: String,
            type: Cloudflare.AgentMemoryMemoryGetReply.Result.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: String? = nil
        ) {
            self.content = content
            self.createdAt = createdAt
            self.id = id
            self.summary = summary
            self.type = type
            self.updatedAt = updatedAt
            self.sessionId = sessionId
        }
    }
}

extension Cloudflare.AgentMemoryMemoryGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct AgentMemoryNamespaceDeleteReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public let success: Cloudflare.AgentMemoryNamespaceDeleteReply.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], success: Cloudflare.AgentMemoryNamespaceDeleteReply.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AgentMemoryNamespaceDeleteReply.Success {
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

extension Cloudflare.AgentMemoryNamespaceDeleteReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMemoryNamespaceCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors7]
        public var messages: [Cloudflare.Errors7]
        public var result: Cloudflare.Result9
        public let success: Cloudflare.AgentMemoryNamespaceCreateReply.Success

        public init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: Cloudflare.Result9) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors7], messages: [Cloudflare.Errors7], result: Cloudflare.Result9, success: Cloudflare.AgentMemoryNamespaceCreateReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AgentMemoryNamespaceCreateReply.Success {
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

extension Cloudflare.AgentMemoryNamespaceCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetInvoiceHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: Cloudflare.AigBillingGetInvoiceHistoryResult
        public let success: Cloudflare.AigBillingGetInvoiceHistoryResponse.Success
        public var resultInfo: Cloudflare.ResultInfo4?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: Cloudflare.AigBillingGetInvoiceHistoryResult, resultInfo: Cloudflare.ResultInfo4? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: Cloudflare.AigBillingGetInvoiceHistoryResult,
            success: Cloudflare.AigBillingGetInvoiceHistoryResponse.Success,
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

extension Cloudflare.AigBillingGetInvoiceHistoryResponse.Success {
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

extension Cloudflare.AigBillingGetInvoiceHistoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateDatasetReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result14
        public var success: Bool

        public init(result: Cloudflare.Result14, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateEvaluationsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result15
        public var success: Bool

        public init(result: Cloudflare.Result15, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateModelAliasReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result16
        public let success: Cloudflare.AigConfigCreateModelAliasReply.Success

        public init(result: Cloudflare.Result16) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result16, success: Cloudflare.AigConfigCreateModelAliasReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigCreateModelAliasReply.Success {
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

extension Cloudflare.AigConfigCreateModelAliasReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigListPoliciesReply: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result17]
        public var resultInfo: Cloudflare.ResultInfo2
        public let success: Cloudflare.AigConfigListPoliciesReply.Success

        public init(result: [Cloudflare.Result17], resultInfo: Cloudflare.ResultInfo2) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(result: [Cloudflare.Result17], resultInfo: Cloudflare.ResultInfo2, success: Cloudflare.AigConfigListPoliciesReply.Success) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigListPoliciesReply.Success {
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

extension Cloudflare.AigConfigListPoliciesReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreatePolicyReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result17
        public let success: Cloudflare.AigConfigCreatePolicyReply.Success

        public init(result: Cloudflare.Result17) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result17, success: Cloudflare.AigConfigCreatePolicyReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigCreatePolicyReply.Success {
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

extension Cloudflare.AigConfigCreatePolicyReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum Elements: Hashable, Sendable, JSON.Coded {
        indirect case start(Cloudflare.Elements.Start)
        indirect case conditional(Cloudflare.Elements.Conditional)
        indirect case percentage(Cloudflare.Elements.Percentage)
        indirect case rate(Cloudflare.Elements.Rate)
        indirect case model(Cloudflare.Elements.Model)
        indirect case end(Cloudflare.Elements.End)
        case other(JSON)
    }
}

extension Cloudflare.Elements.Start.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.Start {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}

extension Cloudflare.Elements.Conditional.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.Conditional {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditional
    }
}

extension Cloudflare.Elements.Percentage.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.Percentage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}

extension Cloudflare.Elements.Rate.Properties.LimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cost": .cost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cost: "cost"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Elements.Rate.Properties {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cost
        case other(String)
    }
}

extension Cloudflare.Elements.Rate.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.Rate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var limit: Int64
        @Named("limitType")
        public var limitType: Cloudflare.Elements.Rate.Properties.LimitType
        public var window: Double

        public init(key: String, limit: Int64, limitType: Cloudflare.Elements.Rate.Properties.LimitType, window: Double) {
            self.key = key
            self.limit = limit
            self.limitType = limitType
            self.window = window
        }
    }
}

extension Cloudflare.Elements.Rate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rate
    }
}

extension Cloudflare.Elements.Model.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.Model {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var provider: String
        public var retries: Double
        public var timeout: Double

        public init(model: String, provider: String, retries: Double, timeout: Double) {
            self.model = model
            self.provider = provider
            self.retries = retries
            self.timeout = timeout
        }
    }
}

extension Cloudflare.Elements.Model {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}

extension Cloudflare.Elements.End.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements.End {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case end
    }
}

extension Cloudflare.Elements {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conditional") { return .conditional(try Cloudflare.Elements.Conditional.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rate") { return .rate(try Cloudflare.Elements.Rate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("model") { return .model(try Cloudflare.Elements.Model.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start") { return .start(try Cloudflare.Elements.Start.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("percentage") { return .percentage(try Cloudflare.Elements.Percentage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("end") { return .end(try Cloudflare.Elements.End.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .start(let value): try Cloudflare.Elements.Start.coder.json(value)
                case .conditional(let value): try Cloudflare.Elements.Conditional.coder.json(value)
                case .percentage(let value): try Cloudflare.Elements.Percentage.coder.json(value)
                case .rate(let value): try Cloudflare.Elements.Rate.coder.json(value)
                case .model(let value): try Cloudflare.Elements.Model.coder.json(value)
                case .end(let value): try Cloudflare.Elements.End.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs
        public let type: Cloudflare.Elements.Start.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs) {
            self.id = id
            self.outputs = outputs
            self.type = .start
        }

        private init(id: String, outputs: Cloudflare.Outputs, type: Cloudflare.Elements.Start.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditional: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs2
        public var properties: Cloudflare.Properties
        public let type: Cloudflare.Elements.Conditional.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs2, properties: Cloudflare.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .conditional
        }

        private init(id: String, outputs: Cloudflare.Outputs2, properties: Cloudflare.Properties, type: Cloudflare.Elements.Conditional.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Percentage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: [String: Cloudflare.Next]
        public let type: Cloudflare.Elements.Percentage.TypeValue

        public init(id: String, outputs: [String: Cloudflare.Next]) {
            self.id = id
            self.outputs = outputs
            self.type = .percentage
        }

        private init(id: String, outputs: [String: Cloudflare.Next], type: Cloudflare.Elements.Percentage.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs3
        public var properties: Cloudflare.Elements.Rate.Properties
        public let type: Cloudflare.Elements.Rate.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements.Rate.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .rate
        }

        private init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements.Rate.Properties, type: Cloudflare.Elements.Rate.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs3
        public var properties: Cloudflare.Elements.Model.Properties
        public let type: Cloudflare.Elements.Model.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements.Model.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .model
        }

        private init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements.Model.Properties, type: Cloudflare.Elements.Model.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements {
    @Coded(keys: .snake, nulls: .omitted)
    public struct End: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: [String: Cloudflare.Next]
        public let type: Cloudflare.Elements.End.TypeValue

        public init(id: String, outputs: [String: Cloudflare.Next]) {
            self.id = id
            self.outputs = outputs
            self.type = .end
        }

        private init(id: String, outputs: [String: Cloudflare.Next], type: Cloudflare.Elements.End.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchInstanceChatCompletionReply: Hashable, Sendable, JSON.Coded {
        public var choices: [Cloudflare.Choices]
        public var chunks: [Cloudflare.Chunks]
        public var id: String?
        public var model: String?
        public var object: String?
        @Rest
        public var additional: [String: JSON]

        public init(choices: [Cloudflare.Choices], chunks: [Cloudflare.Chunks], id: String? = nil, model: String? = nil, object: String? = nil, additional: [String: JSON] = [:]) {
            self.choices = choices
            self.chunks = chunks
            self.id = id
            self.model = model
            self.object = object
            self.additional = additional
        }
    }
}
