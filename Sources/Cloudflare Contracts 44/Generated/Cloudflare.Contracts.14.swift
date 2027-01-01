public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts44.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts44.Access.Groups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection2
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.Groups.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func get(accountOrZone: String, accountOrZoneId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                groupId: String,
                _ request: CloudflareContracts44.Access.Groups.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4
            func delete(accountOrZone: String, accountOrZoneId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts44.Access.Groups: HTTP.Interface {}

extension CloudflareContracts44.Access.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/groups", "client/v4/zones/{}/access/groups")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/groups"
        HTTP.Query.form(CloudflareContracts44.Access.Groups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/groups", "client/v4/zones/{}/access/groups")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/groups"
        HTTP.Body.json(CloudflareContracts44.Access.Groups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/groups/{}", "client/v4/zones/{}/access/groups/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/groups/{}", "client/v4/zones/{}/access/groups/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts44.Access.Groups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/groups/{}", "client/v4/zones/{}/access/groups/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.Groups {
    public enum Request {}
}

extension CloudflareContracts44.Access.Groups.Request {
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

extension CloudflareContracts44.Access.Groups.Request {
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

extension CloudflareContracts44.Access.Groups.Request {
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

extension CloudflareContracts44.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts44.Access.IdentityProviders.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection
            func create(accountOrZone: String, accountOrZoneId: String, _ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func get(accountOrZone: String, accountOrZoneId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                identityProviderId: String,
                _ request: Cloudflare.AccessIdentityProviders
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func delete(accountOrZone: String, accountOrZoneId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts44.Access.IdentityProviders: HTTP.Interface {}

extension CloudflareContracts44.Access.IdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/identity_providers", "client/v4/zones/{}/access/identity_providers")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/identity_providers"
        HTTP.Query.form(CloudflareContracts44.Access.IdentityProviders.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.IdentityProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/identity_providers", "client/v4/zones/{}/access/identity_providers")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/identity_providers"
        HTTP.Body.json(Cloudflare.AccessIdentityProviders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.IdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/identity_providers/{}", "client/v4/zones/{}/access/identity_providers/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.IdentityProviders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/identity_providers/{}", "client/v4/zones/{}/access/identity_providers/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/identity_providers"
        \.identityProviderId
        HTTP.Body.json(Cloudflare.AccessIdentityProviders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.IdentityProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/identity_providers/{}", "client/v4/zones/{}/access/identity_providers/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.IdentityProviders {
    public enum Request {}
}

extension CloudflareContracts44.Access.IdentityProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scimEnabled: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(scimEnabled: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.scimEnabled = scimEnabled
            self.page = page
            self.perPage = perPage
        }
    }
}
