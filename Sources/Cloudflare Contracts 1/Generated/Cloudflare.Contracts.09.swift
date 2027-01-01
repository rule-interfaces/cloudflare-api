public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_14
public import Cloudflare_Types_9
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

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GatewayCa: GatewayCa.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse8
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse8
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.GatewayCa: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.GatewayCa.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/gateway_ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.GatewayCa.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/gateway_ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.GatewayCa.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/gateway_ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Groups.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection2
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Groups.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func get(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func replace(
                accountId: String,
                groupId: String,
                _ request: CloudflareContracts1.Accounts.Access.Groups.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func delete(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Groups: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/groups"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Groups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/groups"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Groups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Groups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Groups {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var search: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(name: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.name = name
            self.search = search
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var exclude: [Cloudflare.AccessRule]?
        public var isDefault: Bool?
        public var require: [Cloudflare.AccessRule]?

        public init(include: [Cloudflare.AccessRule], name: String, exclude: [Cloudflare.AccessRule]? = nil, isDefault: Bool? = nil, require: [Cloudflare.AccessRule]? = nil) {
            self.include = include
            self.name = name
            self.exclude = exclude
            self.isDefault = isDefault
            self.require = require
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var exclude: [Cloudflare.AccessRule]?
        public var isDefault: Bool?
        public var require: [Cloudflare.AccessRule]?

        public init(include: [Cloudflare.AccessRule], name: String, exclude: [Cloudflare.AccessRule]? = nil, isDefault: Bool? = nil, require: [Cloudflare.AccessRule]? = nil) {
            self.include = include
            self.name = name
            self.exclude = exclude
            self.isDefault = isDefault
            self.require = require
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                identityProviderId: String,
                _ query: CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimGroupsResponse
            func get(accountId: String, identityProviderId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimGroupResponse
            func delete(accountId: String, identityProviderId: String, groupId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/groups"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimGroupsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimGroupsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimGroupResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimGroupResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/groups"
        \.groupId
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cfResourceId: [String]?
        public var idpResourceId: [String]?
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(cfResourceId: [String]? = nil, idpResourceId: [String]? = nil, name: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.cfResourceId = cfResourceId
            self.idpResourceId = idpResourceId
            self.name = name
            self.page = page
            self.perPage = perPage
        }
    }
}
