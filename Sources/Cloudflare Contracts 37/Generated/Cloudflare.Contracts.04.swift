public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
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

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomCsrs: CustomCsrs.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.CustomCsrs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.CustomCsrs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle
            func get(zoneId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle
            func delete(zoneId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly
        }
    }
}

extension CloudflareContracts37.Zones.CustomCsrs: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomCsrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_csrs"
        HTTP.Query.form(CloudflareContracts37.Zones.CustomCsrs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCsrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "custom_csrs"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomCsrs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCsrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCsrs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCsrs {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomCsrs.Request {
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

extension CloudflareContracts37.Zones.CustomCsrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commonName: String
        public var country: String
        public var locality: String
        public var organization: String
        public var sans: [String]
        public var state: String
        public var keyType: CloudflareContracts37.Zones.CustomCsrs.Request.Create.KeyType?
        public var organizationalUnit: String?

        public init(
            commonName: String,
            country: String,
            locality: String,
            organization: String,
            sans: [String],
            state: String,
            keyType: CloudflareContracts37.Zones.CustomCsrs.Request.Create.KeyType? = nil,
            organizationalUnit: String? = nil
        ) {
            self.commonName = commonName
            self.country = country
            self.locality = locality
            self.organization = organization
            self.sans = sans
            self.state = state
            self.keyType = keyType
            self.organizationalUnit = organizationalUnit
        }
    }
}

extension CloudflareContracts37.Zones.CustomCsrs.Request.Create.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rsa2048": .rsa2048
            case "p256v1": .p256v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "rsa2048"
        case .p256v1: "p256v1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomCsrs.Request.Create {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case p256v1
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FallbackOrigin: FallbackOrigin.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse
            func replace(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_hostnames/fallback_origin"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_hostnames/fallback_origin"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "custom_hostnames/fallback_origin"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesFallbackOriginResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var origin: String

        public init(origin: String) {
            self.origin = origin
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Quota: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomHostnames.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_hostnames/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameQuotaResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                customHostnameId: String,
                certificatePackId: String,
                certificateId: String,
                _ request: CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle
            func delete(
                zoneId: String,
                customHostnameId: String,
                certificatePackId: String,
                certificateId: String
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomHostnameForAZoneDeleteCustomHostnameAndAnyIssuedSslCertificatesReply
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        \.customHostnameId
        "certificate_pack"
        \.certificatePackId
        "certificates"
        \.certificateId
        HTTP.Body.json(CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        \.customHostnameId
        "certificate_pack"
        \.certificatePackId
        "certificates"
        \.certificateId
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var customCertificate: String
        public var customKey: String

        public init(customCertificate: String, customKey: String) {
            self.customCertificate = customCertificate
            self.customKey = customKey
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "customCertificate": customCertificate as Any,
                "customKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
