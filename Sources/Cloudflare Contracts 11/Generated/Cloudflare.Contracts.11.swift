public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelAliases: ModelAliases.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply
            func replace(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "model_aliases"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "model_aliases"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateModelAliasReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateModelAliasReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "model_aliases"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateModelAliasReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateModelAliasReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "model_aliases"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateModelAliasReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateModelAliasReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "model_aliases"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateModelAliasReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateModelAliasReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var models: [Cloudflare.Models]
        public var name: String
        public var routing: Cloudflare.Routing?

        public init(models: [Cloudflare.Models], name: String, routing: Cloudflare.Routing? = nil) {
            self.models = models
            self.name = name
            self.routing = routing
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var models: [Cloudflare.Models]
        public var name: String
        public var routing: Cloudflare.Routing?

        public init(models: [Cloudflare.Models], name: String, routing: Cloudflare.Routing? = nil) {
            self.models = models
            self.name = name
            self.routing = routing
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result16]
        public var resultInfo: Cloudflare.ResultInfo5
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List.Success

        public init(result: [Cloudflare.Result16], resultInfo: Cloudflare.ResultInfo5) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(result: [Cloudflare.Result16], resultInfo: Cloudflare.ResultInfo5, success: CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List.Success) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "policies/simulate"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identity: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity
        public var model: String
        public var provider: String
        public var draftIds: [String]?
        public var spent: [String: Double]?

        public init(
            identity: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity,
            model: String,
            provider: String,
            draftIds: [String]? = nil,
            spent: [String: Double]? = nil
        ) {
            self.identity = identity
            self.model = model
            self.provider = provider
            self.draftIds = draftIds
            self.spent = spent
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result
        public let success: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Success

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result,
            success: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf.Custom {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf {
    public enum Custom: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([String])
        case other(JSON)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String?
        public var groups: [String]?

        public init(id: String, email: String? = nil, groups: [String]? = nil) {
            self.id = id
            self.email = email
            self.groups = groups
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Metadata {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cf: Hashable, Sendable, JSON.Coded {
        public var commonName: String?
        public var country: String?
        public var custom: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf.Custom]?
        public var scriptName: String?
        public var user: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf.User?

        public init(
            commonName: String? = nil,
            country: String? = nil,
            custom: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf.Custom]? = nil,
            scriptName: String? = nil,
            user: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf.User? = nil
        ) {
            self.commonName = commonName
            self.country = country
            self.custom = custom
            self.scriptName = scriptName
            self.user = user
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var cf: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf?
        public var metadata: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Metadata]?

        public init(
            cf: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Cf? = nil,
            metadata: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity.Metadata]? = nil
        ) {
            self.cf = cf
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked": .blocked
            case "limit_exceeded": .limitExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "blocked"
        case .limitExceeded: "limit_exceeded"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budgets: Hashable, Sendable, JSON.Coded {
        public var actor: String
        public var exceeded: Bool
        public var limit: Int64
        public var policyName: String
        public var spent: Double

        public init(actor: String, exceeded: Bool, limit: Int64, policyName: String, spent: Double) {
            self.actor = actor
            self.exceeded = exceeded
            self.limit = limit
            self.policyName = policyName
            self.spent = spent
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case limitExceeded
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Success {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool
        public var budgets: [CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result.Budgets]
        public var reason: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result.Reason?

        public init(
            allowed: Bool,
            budgets: [CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result.Budgets],
            reason: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create.Result.Reason? = nil
        ) {
            self.allowed = allowed
            self.budgets = budgets
            self.reason = reason
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
