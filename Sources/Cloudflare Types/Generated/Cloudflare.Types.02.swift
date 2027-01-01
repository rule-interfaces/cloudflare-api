public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.EmailAccountRulesPlanResponseSingle.Success
        public var result: Cloudflare.EmailAccountRulesPlan?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailAccountRulesPlan? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.EmailAccountRulesPlanResponseSingle.Success, result: Cloudflare.EmailAccountRulesPlan?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.EmailAccountRulesPlanResponseSingle.Success {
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

extension Cloudflare.EmailAccountRulesPlanResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipFlagDefinitions: Hashable, Sendable, JSON.Coded {
        public var flags: [String: Cloudflare.FlagshipFlagDefinitions.Flags]
        public var metadata: Cloudflare.Metadata
        @Named("eventStreams")
        public var eventStreams: [Cloudflare.EventStreams]?

        public init(flags: [String: Cloudflare.FlagshipFlagDefinitions.Flags], metadata: Cloudflare.Metadata, eventStreams: [Cloudflare.EventStreams]? = nil) {
            self.flags = flags
            self.metadata = metadata
            self.eventStreams = eventStreams
        }
    }
}

extension Cloudflare.FlagshipFlagDefinitions.Flags.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FlagshipFlagDefinitions.Flags {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipFlagDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flags: Hashable, Sendable, JSON.Coded {
        public var defaultVariation: String
        public var enabled: Bool
        public var key: String
        public var rules: [Cloudflare.FlagshipEvaluationRule]
        public var variations: [String: Cloudflare.FlagshipJsonValue]
        public var metadata: [String: Cloudflare.FlagshipFlagDefinitions.Flags.Metadata]?
        public var `public`: Bool?

        public init(
            defaultVariation: String,
            enabled: Bool,
            key: String,
            rules: [Cloudflare.FlagshipEvaluationRule],
            variations: [String: Cloudflare.FlagshipJsonValue],
            metadata: [String: Cloudflare.FlagshipFlagDefinitions.Flags.Metadata]? = nil,
            public: Bool? = nil
        ) {
            self.defaultVariation = defaultVariation
            self.enabled = enabled
            self.key = key
            self.rules = rules
            self.variations = variations
            self.metadata = metadata
            self.`public` = `public`
        }
    }
}
