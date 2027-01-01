public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_9
public import Coder
public import Form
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

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                identityProviderId: String,
                _ query: CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUsersResponse
            func get(accountId: String, identityProviderId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserResponse
            func delete(accountId: String, identityProviderId: String, userId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/users"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUsersResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUsersResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/users"
        \.userId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessScimUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessScimUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "scim/users"
        \.userId
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cfResourceId: [String]?
        public var idpResourceId: [String]?
        public var username: String?
        public var email: String?
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(cfResourceId: [String]? = nil, idpResourceId: [String]? = nil, username: String? = nil, email: String? = nil, name: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.cfResourceId = cfResourceId
            self.idpResourceId = idpResourceId
            self.username = username
            self.email = email
            self.name = name
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var groups: CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups { get }
            var users: CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Scim: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            var scim: CloudflareContracts1.Accounts.Access.IdentityProviders.Scim { get }
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.IdentityProviders.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection
            func create(accountId: String, _ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func get(accountId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func replace(accountId: String, identityProviderId: String, _ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3
            func delete(accountId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
            func samlCertificate(accountId: String, identityProviderId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.AccessSamlCertificateSetResponse>
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.IdentityProviders.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        HTTP.Body.json(Cloudflare.AccessIdentityProviders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        HTTP.Body.json(Cloudflare.AccessIdentityProviders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.SamlCertificate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/identity_providers"
        \.identityProviderId
        "saml_certificate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Cloudflare.AccessSamlCertificateSetResponse.Codec>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Cloudflare.AccessSamlCertificateSetResponse.coder)), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.IdentityProviders.Request {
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

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdpFederationGrants: IdpFederationGrants.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.IdpFederationGrants.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantResponse
            func get(accountId: String, grantId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantResponse
            func delete(accountId: String, grantId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantIdResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/idp_federation_grants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdpFederationGrantListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdpFederationGrantListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/idp_federation_grants"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.IdpFederationGrants.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdpFederationGrantResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdpFederationGrantResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/idp_federation_grants"
        \.grantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdpFederationGrantResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdpFederationGrantResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/idp_federation_grants"
        \.grantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdpFederationGrantIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdpFederationGrantIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.IdpFederationGrants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.idpId = idpId
        }
    }
}
