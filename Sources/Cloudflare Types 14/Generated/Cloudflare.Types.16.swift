public import Cloudflare_Namespace
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamMembershipWithPolicies: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.IamSchemasAccount?
        public var apiAccessEnabled: Bool?
        public var id: String?
        public var permissions: Cloudflare.IamPermissions?
        public var policies: [Cloudflare.IamListMemberPolicy]?
        public var roles: [String]?
        public var status: Cloudflare.IamMembershipWithPolicies.Status?

        public init(
            account: Cloudflare.IamSchemasAccount? = nil,
            apiAccessEnabled: Bool? = nil,
            id: String? = nil,
            permissions: Cloudflare.IamPermissions? = nil,
            policies: [Cloudflare.IamListMemberPolicy]? = nil,
            roles: [String]? = nil,
            status: Cloudflare.IamMembershipWithPolicies.Status? = nil
        ) {
            self.account = account
            self.apiAccessEnabled = apiAccessEnabled
            self.id = id
            self.permissions = permissions
            self.policies = policies
            self.roles = roles
            self.status = status
        }
    }
}

extension Cloudflare.IamMembershipWithPolicies.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamMembershipWithPolicies {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case pending
        case rejected
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipLogicalCondition3: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.FlagshipCondition4]
        public var logicalOperator: Cloudflare.FlagshipLogicalCondition3.LogicalOperator

        public init(clauses: [Cloudflare.FlagshipCondition4], logicalOperator: Cloudflare.FlagshipLogicalCondition3.LogicalOperator) {
            self.clauses = clauses
            self.logicalOperator = logicalOperator
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition3.LogicalOperator {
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

extension Cloudflare.FlagshipLogicalCondition3 {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
