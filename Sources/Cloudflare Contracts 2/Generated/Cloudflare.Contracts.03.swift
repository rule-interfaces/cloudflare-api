public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
import Coder_Macros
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

extension CloudflareContracts2.Accounts.Access.UserPopulations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                userPopulationId: String,
                _ query: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserCollectionResponse
            func create(
                accountId: String,
                userPopulationId: String,
                _ request: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse
            func get(
                accountId: String,
                userPopulationId: String,
                userId: String,
                _ query: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdUserIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse
            func replace(
                accountId: String,
                userPopulationId: String,
                userId: String,
                _ request: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse
            func update(
                accountId: String,
                userPopulationId: String,
                userId: String,
                _ request: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse
            func delete(accountId: String, userPopulationId: String, userId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        \.userId
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdUserIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        \.userId
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        \.userId
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        "users"
        \.userId
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdUserPopulationIdQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("startIndex")
        public var startIndex: Int64?
        public var count: Int64?
        public var attributes: String?
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(filter: String? = nil, startIndex: Int64? = nil, count: Int64? = nil, attributes: String? = nil, excludedAttributes: String? = nil) {
            self.filter = filter
            self.startIndex = startIndex
            self.count = count
            self.attributes = attributes
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.AccessScimEmail]?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var meta: Cloudflare.AccessScimMeta?
        public var name: Cloudflare.AccessScimName?
        public var schemas: [String]?
        @Named("userName")
        public var userName: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            active: Bool? = nil,
            displayName: String? = nil,
            emails: [Cloudflare.AccessScimEmail]? = nil,
            externalId: String? = nil,
            id: String? = nil,
            meta: Cloudflare.AccessScimMeta? = nil,
            name: Cloudflare.AccessScimName? = nil,
            schemas: [String]? = nil,
            userName: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.active = active
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.id = id
            self.meta = meta
            self.name = name
            self.schemas = schemas
            self.userName = userName
            self.additional = additional
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdUserPopulationIdUserIdQuery: Hashable, Sendable, Form.Coded {
        public var attributes: String?
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(attributes: String? = nil, excludedAttributes: String? = nil) {
            self.attributes = attributes
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.AccessScimEmail]?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var meta: Cloudflare.AccessScimMeta?
        public var name: Cloudflare.AccessScimName?
        public var schemas: [String]?
        @Named("userName")
        public var userName: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            active: Bool? = nil,
            displayName: String? = nil,
            emails: [Cloudflare.AccessScimEmail]? = nil,
            externalId: String? = nil,
            id: String? = nil,
            meta: Cloudflare.AccessScimMeta? = nil,
            name: Cloudflare.AccessScimName? = nil,
            schemas: [String]? = nil,
            userName: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.active = active
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.id = id
            self.meta = meta
            self.name = name
            self.schemas = schemas
            self.userName = userName
            self.additional = additional
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Operations")
        public var operations: [CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations]
        public var schemas: [String]?

        public init(operations: [CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations], schemas: [String]? = nil) {
            self.operations = operations
            self.schemas = schemas
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value.List.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case other(String)
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value.List])
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var op: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Op
        public var path: String?
        public var value: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value?

        public init(
            op: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Op,
            path: String? = nil,
            value: CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations.Value? = nil
        ) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}
