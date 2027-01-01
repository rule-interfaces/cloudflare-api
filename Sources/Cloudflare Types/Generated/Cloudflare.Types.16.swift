public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    public enum FlagshipCondition2: Hashable, Sendable, JSON.Coded {
        indirect case flagshipBaseCondition(Cloudflare.FlagshipBaseCondition)
        indirect case flagshipLogicalCondition2(Cloudflare.FlagshipLogicalCondition2)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipCondition2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["attribute", "operator", "value"]) { return .flagshipBaseCondition(try Cloudflare.FlagshipBaseCondition.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["logical_operator", "clauses"]) { return .flagshipLogicalCondition2(try Cloudflare.FlagshipLogicalCondition2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipBaseCondition(let value): try Cloudflare.FlagshipBaseCondition.coder.json(value)
                case .flagshipLogicalCondition2(let value): try Cloudflare.FlagshipLogicalCondition2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipLogicalCondition2: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.FlagshipCondition3]
        public var logicalOperator: Cloudflare.FlagshipLogicalCondition2.LogicalOperator

        public init(clauses: [Cloudflare.FlagshipCondition3], logicalOperator: Cloudflare.FlagshipLogicalCondition2.LogicalOperator) {
            self.clauses = clauses
            self.logicalOperator = logicalOperator
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition2.LogicalOperator {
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

extension Cloudflare.FlagshipLogicalCondition2 {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare {
    public enum FlagshipCondition3: Hashable, Sendable, JSON.Coded {
        indirect case flagshipBaseCondition(Cloudflare.FlagshipBaseCondition)
        indirect case flagshipLogicalCondition3(Cloudflare.FlagshipLogicalCondition3)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipCondition3 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["attribute", "operator", "value"]) { return .flagshipBaseCondition(try Cloudflare.FlagshipBaseCondition.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["logical_operator", "clauses"]) { return .flagshipLogicalCondition3(try Cloudflare.FlagshipLogicalCondition3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipBaseCondition(let value): try Cloudflare.FlagshipBaseCondition.coder.json(value)
                case .flagshipLogicalCondition3(let value): try Cloudflare.FlagshipLogicalCondition3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
