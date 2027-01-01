public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_6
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

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OriginTlsClientAuth: OriginTlsClientAuth.Interface, Sendable {
        public protocol Interface {
            var hostnames: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames { get }
            var settings: CloudflareContracts39.Zones.OriginTlsClientAuth.Settings { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.OriginTlsClientAuth.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection3
            func create(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.OriginTlsClientAuth.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3
            func get(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3
            func delete(zoneId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3
        }
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth: HTTP.Interface {}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth"
        HTTP.Query.form(CloudflareContracts39.Zones.OriginTlsClientAuth.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth"
        HTTP.Body.json(CloudflareContracts39.Zones.OriginTlsClientAuth.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/origin_tls_client_auth/hostnames", "client/v4/zones/{}/origin_tls_client_auth/settings")
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "origin_tls_client_auth"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth {
    public enum Request {}
}

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Request {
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

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Request {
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

extension CloudflareContracts39.Zones.OriginTlsClientAuth.Request.Create: Swift.CustomReflectable {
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

extension CloudflareContracts39.Zones.PageShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneConnectionsResponse
            func get(zoneId: String, connectionId: String) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneConnectionResponse
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Connections: HTTP.Interface {}

extension CloudflareContracts39.Zones.PageShield.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/connections"
        HTTP.Query.form(CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityListZoneConnectionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityListZoneConnectionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/connections"
        \.connectionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZoneConnectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZoneConnectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Connections {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PageShield.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var excludeUrls: String?
        public var urls: String?
        public var hosts: String?
        public var page: String?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.Direction?
        public var prioritizeMalicious: Bool?
        public var excludeCdnCgi: Bool?
        public var status: String?
        public var pageUrl: String?
        public var export: String?

        public init(
            excludeUrls: String? = nil,
            urls: String? = nil,
            hosts: String? = nil,
            page: String? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.Direction? = nil,
            prioritizeMalicious: Bool? = nil,
            excludeCdnCgi: Bool? = nil,
            status: String? = nil,
            pageUrl: String? = nil,
            export: String? = nil
        ) {
            self.excludeUrls = excludeUrls
            self.urls = urls
            self.hosts = hosts
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.direction = direction
            self.prioritizeMalicious = prioritizeMalicious
            self.excludeCdnCgi = excludeCdnCgi
            self.status = status
            self.pageUrl = pageUrl
            self.export = export
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case firstSeenAt = "first_seen_at"
        case lastSeenAt = "last_seen_at"
    }
}

extension CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts39.Zones.PageShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cookies: Cookies.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneCookiesResponse
            func get(zoneId: String, cookieId: String) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneCookieResponse
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies: HTTP.Interface {}

extension CloudflareContracts39.Zones.PageShield.Cookies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/cookies"
        HTTP.Query.form(CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityListZoneCookiesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityListZoneCookiesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield/cookies"
        \.cookieId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ClientSideSecurityGetZoneCookieResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ClientSideSecurityGetZoneCookieResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var hosts: String?
        public var page: String?
        public var perPage: Int64?
        public var orderBy: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.Direction?
        public var pageUrl: String?
        public var export: String?
        public var name: String?
        public var secure: Bool?
        public var httpOnly: Bool?
        public var sameSite: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.SameSite?
        public var type: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.TypeValue?
        public var path: String?
        public var domain: String?

        public init(
            hosts: String? = nil,
            page: String? = nil,
            perPage: Int64? = nil,
            orderBy: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.Direction? = nil,
            pageUrl: String? = nil,
            export: String? = nil,
            name: String? = nil,
            secure: Bool? = nil,
            httpOnly: Bool? = nil,
            sameSite: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.SameSite? = nil,
            type: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.TypeValue? = nil,
            path: String? = nil,
            domain: String? = nil
        ) {
            self.hosts = hosts
            self.page = page
            self.perPage = perPage
            self.orderBy = orderBy
            self.direction = direction
            self.pageUrl = pageUrl
            self.export = export
            self.name = name
            self.secure = secure
            self.httpOnly = httpOnly
            self.sameSite = sameSite
            self.type = type
            self.path = path
            self.domain = domain
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.SameSite {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case firstSeenAt = "first_seen_at"
        case lastSeenAt = "last_seen_at"
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery {
    public enum SameSite: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lax
        case strict
        case none
    }
}

extension CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case firstParty = "first_party"
        case unknown
    }
}
