public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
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

extension CloudflareContracts2.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserPopulations: UserPopulations.Interface, Sendable {
        public protocol Interface {
            var users: CloudflareContracts2.Accounts.Access.UserPopulations.Users { get }
            func list(accountId: String, _ query: CloudflareContracts2.Accounts.Access.UserPopulations.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection3
            func create(accountId: String, _ request: CloudflareContracts2.Accounts.Access.UserPopulations.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5
            func get(accountId: String, userPopulationId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5
            func replace(
                accountId: String,
                userPopulationId: String,
                _ request: CloudflareContracts2.Accounts.Access.UserPopulations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5
            func delete(accountId: String, userPopulationId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.UserPopulations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.UserPopulations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.UserPopulations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.UserPopulations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/user_populations"
        \.userPopulationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Request {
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

extension CloudflareContracts2.Accounts.Access.UserPopulations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.Access.UserPopulations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveSessions: ActiveSessions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessActiveSessionsResponse
            func get(accountId: String, userId: String, nonce: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessActiveSessionResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.ActiveSessions: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.ActiveSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "active_sessions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessActiveSessionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessActiveSessionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users.ActiveSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "active_sessions"
        \.nonce
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessActiveSessionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessActiveSessionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FailedLogins: FailedLogins.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessFailedLoginResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.FailedLogins: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.FailedLogins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "failed_logins"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessFailedLoginResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessFailedLoginResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LastSeenIdentity: LastSeenIdentity.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessLastSeenIdentityResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.LastSeenIdentity: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.LastSeenIdentity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "last_seen_identity"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessLastSeenIdentityResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessLastSeenIdentityResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MfaAuthenticators: MfaAuthenticators.Interface, Sendable {
        public protocol Interface {
            func delete(accountId: String, userId: String, authenticatorId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteAuthenticatorResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.MfaAuthenticators: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.MfaAuthenticators.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "mfa_authenticators"
        \.authenticatorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessDeleteAuthenticatorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessDeleteAuthenticatorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Passkeys: Passkeys.Interface, Sendable {
        public protocol Interface {
            func delete(accountId: String, userId: String, authenticatorId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteAuthenticatorResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Passkeys: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.Passkeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        "passkeys"
        \.authenticatorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessDeleteAuthenticatorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessDeleteAuthenticatorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
