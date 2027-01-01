public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts44.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceTokens: ServiceTokens.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts44.Access.ServiceTokens.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection4
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts44.Access.ServiceTokens.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse
            func get(accountOrZone: String, accountOrZoneId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                serviceTokenId: String,
                _ request: CloudflareContracts44.Access.ServiceTokens.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func delete(accountOrZone: String, accountOrZoneId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
        }
    }
}

extension CloudflareContracts44.Access.ServiceTokens: HTTP.Interface {}

extension CloudflareContracts44.Access.ServiceTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/service_tokens", "client/v4/zones/{}/access/service_tokens")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/service_tokens"
        HTTP.Query.form(CloudflareContracts44.Access.ServiceTokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.ServiceTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/access/service_tokens", "client/v4/zones/{}/access/service_tokens")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/service_tokens"
        HTTP.Body.json(CloudflareContracts44.Access.ServiceTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.ServiceTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/service_tokens/{}", "client/v4/zones/{}/access/service_tokens/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.ServiceTokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/service_tokens/{}", "client/v4/zones/{}/access/service_tokens/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/service_tokens"
        \.serviceTokenId
        HTTP.Body.json(CloudflareContracts44.Access.ServiceTokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.ServiceTokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/access/service_tokens/{}", "client/v4/zones/{}/access/service_tokens/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Access.ServiceTokens {
    public enum Request {}
}

extension CloudflareContracts44.Access.ServiceTokens.Request {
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

extension CloudflareContracts44.Access.ServiceTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var clientSecretVersion: Int64?
        public var duration: String?
        public var enabled: Bool?
        public var previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String: String]?

        public init(
            name: String,
            clientSecretVersion: Int64? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.clientSecretVersion = clientSecretVersion
            self.duration = duration
            self.enabled = enabled
            self.previousClientSecretExpiresAt = previousClientSecretExpiresAt
            self.tags = tags
        }
    }
}

extension CloudflareContracts44.Access.ServiceTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var clientSecretVersion: Int64?
        public var duration: String?
        public var enabled: Bool?
        public var name: String?
        public var previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String: String]?

        public init(
            clientSecretVersion: Int64? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            name: String? = nil,
            previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String: String]? = nil
        ) {
            self.clientSecretVersion = clientSecretVersion
            self.duration = duration
            self.enabled = enabled
            self.name = name
            self.previousClientSecretExpiresAt = previousClientSecretExpiresAt
            self.tags = tags
        }
    }
}

extension CloudflareContracts44 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Access: Access.Interface, Sendable {
        public protocol Interface {
            var apps: CloudflareContracts44.Access.Apps { get }
            var certificates: CloudflareContracts44.Access.Certificates { get }
            var groups: CloudflareContracts44.Access.Groups { get }
            var identityProviders: CloudflareContracts44.Access.IdentityProviders { get }
            var organizations: CloudflareContracts44.Access.Organizations { get }
            var serviceTokens: CloudflareContracts44.Access.ServiceTokens { get }
        }
    }
}

extension CloudflareContracts44.Access: HTTP.Interface {}
