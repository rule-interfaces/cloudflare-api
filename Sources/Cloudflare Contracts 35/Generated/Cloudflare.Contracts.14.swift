public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_9
public import Coder
public import Form
public import Form_Macros
public import HTTP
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

extension CloudflareContracts35.Zones.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceTokens: ServiceTokens.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection19
            func create(zoneId: String, _ request: CloudflareContracts35.Zones.Access.ServiceTokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse2
            func get(zoneId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19
            func replace(
                zoneId: String,
                serviceTokenId: String,
                _ request: CloudflareContracts35.Zones.Access.ServiceTokens.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19
            func delete(zoneId: String, serviceTokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19
        }
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.ServiceTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/service_tokens"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection19.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection19.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/service_tokens"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.ServiceTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessCreateResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessCreateResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse19.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse19.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/service_tokens"
        \.serviceTokenId
        HTTP.Body.json(CloudflareContracts35.Zones.Access.ServiceTokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse19.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse19.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/service_tokens"
        \.serviceTokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse19.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse19.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.ServiceTokens {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.ServiceTokens.Request {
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

extension CloudflareContracts35.Zones.Access.ServiceTokens.Request {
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

extension CloudflareContracts35.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Access: Access.Interface, Sendable {
        public protocol Interface {
            var apps: CloudflareContracts35.Zones.Access.Apps { get }
            var certificates: CloudflareContracts35.Zones.Access.Certificates { get }
            var groups: CloudflareContracts35.Zones.Access.Groups { get }
            var identityProviders: CloudflareContracts35.Zones.Access.IdentityProviders { get }
            var organizations: CloudflareContracts35.Zones.Access.Organizations { get }
            var serviceTokens: CloudflareContracts35.Zones.Access.ServiceTokens { get }
        }
    }
}

extension CloudflareContracts35.Zones.Access: HTTP.Interface {}

extension CloudflareContracts35.Zones.Acm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomTrustStore: CustomTrustStore.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle
            func get(zoneId: String, customOriginTrustStoreId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle
            func delete(zoneId: String, customOriginTrustStoreId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly
        }
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore: HTTP.Interface {}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "acm/custom_trust_store"
        HTTP.Query.form(CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "acm/custom_trust_store"
        HTTP.Body.json(CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "acm/custom_trust_store"
        \.customOriginTrustStoreId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "acm/custom_trust_store"
        \.customOriginTrustStoreId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts35.Zones.Acm.CustomTrustStore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String

        public init(certificate: String) {
            self.certificate = certificate
        }
    }
}

extension CloudflareContracts35.Zones.Acm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TotalTls: TotalTls.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse
            func create(
                zoneId: String,
                _ request: CloudflareContracts35.Zones.Acm.TotalTls.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse
        }
    }
}

extension CloudflareContracts35.Zones.Acm.TotalTls: HTTP.Interface {}

extension CloudflareContracts35.Zones.Acm.TotalTls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "acm/total_tls"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.TotalTls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "acm/total_tls"
        HTTP.Body.json(CloudflareContracts35.Zones.Acm.TotalTls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Acm.TotalTls {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Acm.TotalTls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var certificateAuthority: CloudflareContracts35.Zones.Acm.TotalTls.Request.Create.CertificateAuthority?

        public init(enabled: Bool, certificateAuthority: CloudflareContracts35.Zones.Acm.TotalTls.Request.Create.CertificateAuthority? = nil) {
            self.enabled = enabled
            self.certificateAuthority = certificateAuthority
        }
    }
}

extension CloudflareContracts35.Zones.Acm.TotalTls.Request.Create.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Zones.Acm.TotalTls.Request.Create {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}
