public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import Domain
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros

extension CloudflareContracts38.Zones.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinkholes: Sinkholes.Interface, Sendable {
        public protocol Interface {
            var ingresses: CloudflareContracts38.Zones.Intel.Sinkholes.Ingresses { get }
        }
    }
}

extension CloudflareContracts38.Zones.Intel.Sinkholes: HTTP.Interface {}

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Intel: Intel.Interface, Sendable {
        public protocol Interface {
            var sinkholes: CloudflareContracts38.Zones.Intel.Sinkholes { get }
        }
    }
}

extension CloudflareContracts38.Zones.Intel: HTTP.Interface {}

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KeylessCertificates: KeylessCertificates.Interface, Sendable {
        public protocol Interface {
            func list(
                zoneId: String,
                _ query: CloudflareContracts38.Zones.KeylessCertificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.KeylessCertificates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle
            func get(zoneId: String, keylessCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle
            func update(
                zoneId: String,
                keylessCertificateId: String,
                _ request: CloudflareContracts38.Zones.KeylessCertificates.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle
            func delete(zoneId: String, keylessCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingleId
        }
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates: HTTP.Interface {}

extension CloudflareContracts38.Zones.KeylessCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "keyless_certificates"
        HTTP.Query.form(CloudflareContracts38.Zones.KeylessCertificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "keyless_certificates"
        HTTP.Body.json(CloudflareContracts38.Zones.KeylessCertificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "keyless_certificates"
        \.keylessCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "keyless_certificates"
        \.keylessCertificateId
        HTTP.Body.json(CloudflareContracts38.Zones.KeylessCertificates.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "keyless_certificates"
        \.keylessCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates {
    public enum Request {}
}

extension CloudflareContracts38.Zones.KeylessCertificates.Request {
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

extension CloudflareContracts38.Zones.KeylessCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var host: Coder::Coder.Text<Domain::Domain>
        public var port: Int64
        public var bundleMethod: CloudflareContracts38.Zones.KeylessCertificates.Request.Create.BundleMethod?
        public var name: String?
        public var tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel?

        public init(
            certificate: String,
            host: Coder::Coder.Text<Domain::Domain>,
            port: Int64,
            bundleMethod: CloudflareContracts38.Zones.KeylessCertificates.Request.Create.BundleMethod? = nil,
            name: String? = nil,
            tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel? = nil
        ) {
            self.certificate = certificate
            self.host = host
            self.port = port
            self.bundleMethod = bundleMethod
            self.name = name
            self.tunnel = tunnel
        }
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var host: Coder::Coder.Text<Domain::Domain>?
        public var name: String?
        public var port: Int64?
        public var tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel?

        public init(enabled: Bool? = nil, host: Coder::Coder.Text<Domain::Domain>? = nil, name: String? = nil, port: Int64? = nil, tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel? = nil) {
            self.enabled = enabled
            self.host = host
            self.name = name
            self.port = port
            self.tunnel = tunnel
        }
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Request.Create.BundleMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ubiquitous": .ubiquitous
            case "optimal": .optimal
            case "force": .force
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ubiquitous: "ubiquitous"
        case .optimal: "optimal"
        case .force: "force"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.KeylessCertificates.Request.Create {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detections: Detections.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetectionCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection
            func get(zoneId: String, detectionId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection
            func replace(
                zoneId: String,
                detectionId: String,
                _ request: CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomDetection
            func delete(zoneId: String, detectionId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicApiResponseCommon
        }
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections: HTTP.Interface {}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks/detections"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomDetectionCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomDetectionCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks/detections"
        HTTP.Body.json(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomDetection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomDetection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks/detections"
        \.detectionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomDetection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomDetection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks/detections"
        \.detectionId
        HTTP.Body.json(CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomDetection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomDetection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks/detections"
        \.detectionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections {
    public enum Request {}
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var password: String?
        public var username: String?

        public init(id: String? = nil, password: String? = nil, username: String? = nil) {
            self.id = id
            self.password = password
            self.username = username
        }
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Detections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var password: String?
        public var username: String?

        public init(id: String? = nil, password: String? = nil, username: String? = nil) {
            self.id = id
            self.password = password
            self.username = username
        }
    }
}
