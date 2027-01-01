public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PolicySets: PolicySets.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponsePolicySet
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.PolicySets.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet
            func get(accountId: String, policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet
            func replace(
                accountId: String,
                policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.PolicySets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet
            func delete(accountId: String, policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.PolicySets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/policy-sets"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponsePolicySet.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponsePolicySet.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/policy-sets"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.PolicySets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicySet.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicySet.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/policy-sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicySet.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicySet.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/policy-sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.PolicySets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicySet.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicySet.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/policy-sets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Direction?
        public var name: String?
        public var deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.deploymentId = deploymentId
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var policies: [Cloudflare.CwsPolicySetPolicyInput]?
        public var tags: [String: String]?

        public init(
            name: String,
            description: String? = nil,
            excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            policies: [Cloudflare.CwsPolicySetPolicyInput]? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.description = description
            self.excludeWorkloadIds = excludeWorkloadIds
            self.includeWorkloadIds = includeWorkloadIds
            self.policies = policies
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var policies: [Cloudflare.CwsPolicySetPolicyInput]?
        public var tags: [String: String]?

        public init(
            name: String,
            description: String? = nil,
            excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            policies: [Cloudflare.CwsPolicySetPolicyInput]? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.description = description
            self.excludeWorkloadIds = excludeWorkloadIds
            self.includeWorkloadIds = includeWorkloadIds
            self.policies = policies
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegoMetadata: RegoMetadata.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseRegoMetadata
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata
            func get(accountId: String, regoMetadataId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata
            func replace(
                accountId: String,
                regoMetadataId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata
            func delete(accountId: String, regoMetadataId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/rego-metadata"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseRegoMetadata.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseRegoMetadata.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/rego-metadata"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoMetadata.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoMetadata.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/rego-metadata"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoMetadata.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoMetadata.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/rego-metadata"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseRegoMetadata.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseRegoMetadata.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/rego-metadata"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Direction?
        public var name: String?
        public var importPath: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            importPath: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.importPath = importPath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create.Data
        public var importPath: String
        public var name: String

        public init(data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create.Data, importPath: String, name: String) {
            self.data = data
            self.importPath = importPath
            self.name = name
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace.Data
        public var importPath: String
        public var name: String

        public init(data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace.Data, importPath: String, name: String) {
            self.data = data
            self.importPath = importPath
            self.name = name
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.CwsJSONValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.CwsJSONValue])
        indirect case list([Cloudflare.CwsJSONValue])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.CwsJSONValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.CwsJSONValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.CwsJSONValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.CwsJSONValue])
        indirect case list([Cloudflare.CwsJSONValue])
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
