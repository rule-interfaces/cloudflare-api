public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection18
            func create(zoneId: String, _ request: CloudflareContracts35.Zones.Access.Groups.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18
            func get(zoneId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18
            func replace(zoneId: String, groupId: String, _ request: CloudflareContracts35.Zones.Access.Groups.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18
            func delete(zoneId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts35.Zones.Access.Groups: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/groups"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection18.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection18.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/groups"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Groups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse18.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse18.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse18.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse18.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Groups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse18.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse18.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Groups {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var exclude: [Cloudflare.AccessRule]?
        public var require: [Cloudflare.AccessRule]?

        public init(include: [Cloudflare.AccessRule], name: String, exclude: [Cloudflare.AccessRule]? = nil, require: [Cloudflare.AccessRule]? = nil) {
            self.include = include
            self.name = name
            self.exclude = exclude
            self.require = require
        }
    }
}

extension CloudflareContracts35.Zones.Access.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var exclude: [Cloudflare.AccessRule]?
        public var require: [Cloudflare.AccessRule]?

        public init(include: [Cloudflare.AccessRule], name: String, exclude: [Cloudflare.AccessRule]? = nil, require: [Cloudflare.AccessRule]? = nil) {
            self.include = include
            self.name = name
            self.exclude = exclude
            self.require = require
        }
    }
}

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection17
            func create(zoneId: String, _ request: Cloudflare.AccessIdentityProviders2) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17
            func get(zoneId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17
            func replace(zoneId: String, identityProviderId: String, _ request: Cloudflare.AccessIdentityProviders2) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17
            func delete(zoneId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts35.Zones.Access.IdentityProviders: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.IdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/identity_providers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection17.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection17.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.IdentityProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/identity_providers"
        HTTP.Body.json(Cloudflare.AccessIdentityProviders2.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse17.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse17.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.IdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse17.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse17.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.IdentityProviders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/identity_providers"
        \.identityProviderId
        HTTP.Body.json(Cloudflare.AccessIdentityProviders2.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse17.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse17.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.IdentityProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeUser: RevokeUser.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse
        }
    }
}

extension CloudflareContracts35.Zones.Access.Organizations.RevokeUser: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/organizations/revoke_user"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Organizations.RevokeUser {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var revokeUser: CloudflareContracts35.Zones.Access.Organizations.RevokeUser { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse2
            func create(zoneId: String, _ request: CloudflareContracts35.Zones.Access.Organizations.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse16
            func replace(zoneId: String, _ request: CloudflareContracts35.Zones.Access.Organizations.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse16
        }
    }
}

extension CloudflareContracts35.Zones.Access.Organizations: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/organizations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessGetResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessGetResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Organizations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse16.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse16.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/organizations"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Organizations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse16.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse16.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Organizations {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authDomain: String?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var name: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var userSeatExpirationInactiveTime: String?

        public init(
            authDomain: String? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            name: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            userSeatExpirationInactiveTime: String? = nil
        ) {
            self.authDomain = authDomain
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.name = name
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
        }
    }
}

extension CloudflareContracts35.Zones.Access.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authDomain: String?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var name: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var userSeatExpirationInactiveTime: String?

        public init(
            authDomain: String? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            name: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            userSeatExpirationInactiveTime: String? = nil
        ) {
            self.authDomain = authDomain
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.name = name
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
        }
    }
}
