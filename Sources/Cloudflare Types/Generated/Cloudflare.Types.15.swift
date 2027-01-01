public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipLogicalCondition: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.FlagshipCondition1]
        public var logicalOperator: Cloudflare.FlagshipLogicalCondition.LogicalOperator

        public init(clauses: [Cloudflare.FlagshipCondition1], logicalOperator: Cloudflare.FlagshipLogicalCondition.LogicalOperator) {
            self.clauses = clauses
            self.logicalOperator = logicalOperator
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition.LogicalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare {
    public enum FlagshipCondition1: Hashable, Sendable, JSON.Coded {
        indirect case flagshipBaseCondition(Cloudflare.FlagshipBaseCondition)
        indirect case flagshipLogicalCondition1(Cloudflare.FlagshipLogicalCondition1)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipCondition1 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["attribute", "operator", "value"]) { return .flagshipBaseCondition(try Cloudflare.FlagshipBaseCondition.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["logical_operator", "clauses"]) { return .flagshipLogicalCondition1(try Cloudflare.FlagshipLogicalCondition1.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipBaseCondition(let value): try Cloudflare.FlagshipBaseCondition.coder.json(value)
                case .flagshipLogicalCondition1(let value): try Cloudflare.FlagshipLogicalCondition1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipLogicalCondition1: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.FlagshipCondition2]
        public var logicalOperator: Cloudflare.FlagshipLogicalCondition1.LogicalOperator

        public init(clauses: [Cloudflare.FlagshipCondition2], logicalOperator: Cloudflare.FlagshipLogicalCondition1.LogicalOperator) {
            self.clauses = clauses
            self.logicalOperator = logicalOperator
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition1.LogicalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition1 {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
