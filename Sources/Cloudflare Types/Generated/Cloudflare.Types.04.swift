public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipFlag: Hashable, Sendable, JSON.Coded {
        public var defaultVariation: String
        public var enabled: Bool
        public var key: String
        public var `public`: Bool
        public var rules: [Cloudflare.FlagshipRule]
        public var type: Cloudflare.FlagshipFlag.TypeValue
        public var variations: [String: Cloudflare.FlagshipJsonValue]
        public var description: String?
        public var metadata: [String: Cloudflare.FlagshipFlag.Metadata]?
        public var updatedAt: String?
        public var updatedBy: String?

        public init(
            defaultVariation: String,
            enabled: Bool,
            key: String,
            public: Bool,
            rules: [Cloudflare.FlagshipRule],
            type: Cloudflare.FlagshipFlag.TypeValue,
            variations: [String: Cloudflare.FlagshipJsonValue],
            description: String? = nil,
            metadata: [String: Cloudflare.FlagshipFlag.Metadata]? = nil,
            updatedAt: String? = nil,
            updatedBy: String? = nil
        ) {
            self.defaultVariation = defaultVariation
            self.enabled = enabled
            self.key = key
            self.`public` = `public`
            self.rules = rules
            self.type = type
            self.variations = variations
            self.description = description
            self.metadata = metadata
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Cloudflare.FlagshipFlag.Metadata {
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

extension Cloudflare.FlagshipFlag.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "number": .number
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .number: "number"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipFlag {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipFlag {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Cloudflare.FlagshipCondition]
        public var priority: Int64
        public var serveVariation: String
        public var rollout: Cloudflare.Rollout?

        public init(conditions: [Cloudflare.FlagshipCondition], priority: Int64, serveVariation: String, rollout: Cloudflare.Rollout? = nil) {
            self.conditions = conditions
            self.priority = priority
            self.serveVariation = serveVariation
            self.rollout = rollout
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipCreateFlagReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: Cloudflare.FlagshipFlag
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: Cloudflare.FlagshipFlag, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResponseCollection5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayResponseCollection5.Success
        public var resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?
        public var result: [Cloudflare.ZeroTrustGatewayLocations]?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo? = nil,
            result: [Cloudflare.ZeroTrustGatewayLocations]? = nil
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
            success: Cloudflare.ZeroTrustGatewayResponseCollection5.Success,
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?,
            result: [Cloudflare.ZeroTrustGatewayLocations]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayResponseCollection5.Success {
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

extension Cloudflare.ZeroTrustGatewayResponseCollection5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
