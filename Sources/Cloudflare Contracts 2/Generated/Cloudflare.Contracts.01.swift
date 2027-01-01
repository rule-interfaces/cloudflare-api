public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts2.Accounts.Access.SamlCertificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pem: Pem.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                samlCertSetId: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/saml_certificates"
        \.samlCertSetId
        "pem"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-pem-file"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "x-pem-file")),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders {
    public static var names: [String] { ["Content-Disposition"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition)
    }

    public var values: Values { .init(contentDisposition: contentDisposition) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension CloudflareContracts2.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlCertificates: SamlCertificates.Interface, Sendable {
        public protocol Interface {
            var pem: CloudflareContracts2.Accounts.Access.SamlCertificates.Pem { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts2.Accounts.Access.SamlCertificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetListResponse
            func get(accountId: String, samlCertSetId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetResponse
            func rotate(accountId: String, samlCertSetId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/saml_certificates"
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.SamlCertificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCertificateSetListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCertificateSetListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/saml_certificates"
        \.samlCertSetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCertificateSetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCertificateSetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/saml_certificates"
        \.samlCertSetId
        "rotate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCertificateSetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCertificateSetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.Access.SamlCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var id: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, id: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.id = id
        }
    }
}

extension CloudflareContracts2.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Seats: Seats.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, _ request: [Cloudflare.AccessSeat]) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection13
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Seats: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Seats.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "access/seats"
        HTTP.Body.json([Cloudflare.AccessSeat].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection13.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection13.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceTokens: ServiceTokens.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts2.Accounts.Access.ServiceTokens.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection4
            func create(accountId: String, _ request: CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse
            func get(accountId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func replace(
                accountId: String,
                serviceTokenId: String,
                _ request: CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func delete(accountId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func refresh(accountId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2
            func rotate(
                accountId: String,
                serviceTokenId: String,
                _ request: CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Rotate
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.ServiceTokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        \.serviceTokenId
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        \.serviceTokenId
        "refresh"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/service_tokens"
        \.serviceTokenId
        "rotate"
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Rotate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Request {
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

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Request {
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

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Request {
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

extension CloudflareContracts2.Accounts.Access.ServiceTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rotate: Hashable, Sendable, JSON.Coded {
        public var previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.previousClientSecretExpiresAt = previousClientSecretExpiresAt
        }
    }
}
