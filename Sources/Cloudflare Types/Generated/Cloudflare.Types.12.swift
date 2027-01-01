public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipEvaluationRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Cloudflare.FlagshipCondition]
        public var serveVariation: String
        public var rollout: Cloudflare.Rollout?

        public init(conditions: [Cloudflare.FlagshipCondition], serveVariation: String, rollout: Cloudflare.Rollout? = nil) {
            self.conditions = conditions
            self.serveVariation = serveVariation
            self.rollout = rollout
        }
    }
}

extension Cloudflare {
    public enum FlagshipCondition: Hashable, Sendable, JSON.Coded {
        indirect case flagshipBaseCondition(Cloudflare.FlagshipBaseCondition)
        indirect case flagshipLogicalCondition(Cloudflare.FlagshipLogicalCondition)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipCondition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["attribute", "operator", "value"]) { return .flagshipBaseCondition(try Cloudflare.FlagshipBaseCondition.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["logical_operator", "clauses"]) { return .flagshipLogicalCondition(try Cloudflare.FlagshipLogicalCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flagshipBaseCondition(let value): try Cloudflare.FlagshipBaseCondition.coder.json(value)
                case .flagshipLogicalCondition(let value): try Cloudflare.FlagshipLogicalCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
