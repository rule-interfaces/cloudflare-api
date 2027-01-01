public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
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

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection4
            func create(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4
            func get(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4
            func delete(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates: HTTP.Interface {}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames/certificates"
        HTTP.Query.form(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames/certificates"
        HTTP.Body.json(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates {
    public enum Request {}
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request {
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

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var privateKey: String

        public init(certificate: String, privateKey: String) {
            self.certificate = certificate
            self.privateKey = privateKey
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "certificate": certificate as Any,
                "privateKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            var certificates: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssocResponseCollection
            func replace(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAopResponseCollection
            func get(zoneId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAopSingleResponse
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames: HTTP.Interface {}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames"
        HTTP.Query.form(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesHostnameAssocResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesHostnameAssocResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames"
        HTTP.Body.json(CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesHostnameAopResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesHostnameAopResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/origin_tls_client_auth/hostnames/certificates")
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/hostnames"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesHostnameAopSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesHostnameAopSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames {
    public enum Request {}
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery.Status?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery.Status? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: [Cloudflare.TlsCertificatesAndHostnamesHostnameCertidInput]

        public init(config: [Cloudflare.TlsCertificatesAndHostnamesHostnameCertidInput]) {
            self.config = config
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case pendingDeployment = "pending_deployment"
        case pendingDeletion = "pending_deletion"
        case deleted
        case deploymentTimedOut = "deployment_timed_out"
        case deletionTimedOut = "deletion_timed_out"
        case all
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesEnabledResponse
            func replace(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesEnabledResponse
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Settings: HTTP.Interface {}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesEnabledResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesEnabledResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth/settings"
        HTTP.Body.json(CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesEnabledResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesEnabledResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Settings {
    public enum Request {}
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
