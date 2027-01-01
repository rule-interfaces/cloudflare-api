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

extension CloudflareContracts42.Zones.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analyze: Analyze.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.Ssl.Analyze.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Analyze: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.Analyze.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "ssl/analyze"
        HTTP.Body.json(CloudflareContracts42.Zones.Ssl.Analyze.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateAnalyzeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.Analyze {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Ssl.Analyze.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: CloudflareContracts42.Zones.Ssl.Analyze.Request.Create.BundleMethod?
        public var certificate: String?

        public init(bundleMethod: CloudflareContracts42.Zones.Ssl.Analyze.Request.Create.BundleMethod? = nil, certificate: String? = nil) {
            self.bundleMethod = bundleMethod
            self.certificate = certificate
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Analyze.Request.Create.BundleMethod {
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

extension CloudflareContracts42.Zones.Ssl.Analyze.Request.Create {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Order: Order.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs/order"
        HTTP.Body.json(CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrderResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateAuthority: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.CertificateAuthority
        public var hosts: [String]
        public let type: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.TypeValue
        public var validationMethod: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.ValidationMethod
        public var validityDays: Int64
        public var cloudflareBranding: Bool?

        public init(
            certificateAuthority: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.CertificateAuthority,
            hosts: [String],
            validationMethod: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.ValidationMethod,
            validityDays: Int64,
            cloudflareBranding: Bool? = nil
        ) {
            self.certificateAuthority = certificateAuthority
            self.hosts = hosts
            self.validationMethod = validationMethod
            self.validityDays = validityDays
            self.cloudflareBranding = cloudflareBranding
            self.type = .advanced
        }

        private init(
            certificateAuthority: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.CertificateAuthority,
            hosts: [String],
            type: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.TypeValue,
            validationMethod: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.ValidationMethod,
            validityDays: Int64,
            cloudflareBranding: Bool?
        ) {
            self.certificateAuthority = certificateAuthority
            self.hosts = hosts
            self.type = type
            self.validationMethod = validationMethod
            self.validityDays = validityDays
            self.cloudflareBranding = cloudflareBranding
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.CertificateAuthority {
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

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "txt": .txt
            case "http": .http
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .txt: "txt"
        case .http: "http"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advanced
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Order.Request.Create {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case txt
        case http
        case email
        case other(String)
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Quota: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificatePacks: CertificatePacks.Interface, Sendable {
        public protocol Interface {
            var order: CloudflareContracts42.Zones.Ssl.CertificatePacks.Order { get }
            var quota: CloudflareContracts42.Zones.Ssl.CertificatePacks.Quota { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection
            func get(zoneId: String, certificatePackId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle
            func update(
                zoneId: String,
                certificatePackId: String,
                _ request: CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle
            func delete(zoneId: String, certificatePackId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs"
        HTTP.Query.form(CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/ssl/certificate_packs/quota")
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs"
        \.certificatePackId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs"
        \.certificatePackId
        HTTP.Body.json(CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "ssl/certificate_packs"
        \.certificatePackId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: String?
        public var deploy: CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery.Deploy?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: String? = nil, deploy: CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery.Deploy? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
            self.deploy = deploy
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cloudflareBranding: Bool?

        public init(cloudflareBranding: Bool? = nil) {
            self.cloudflareBranding = cloudflareBranding
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery.Deploy {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.ListQuery {
    public enum Deploy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case staging
        case production
    }
}

extension CloudflareContracts42.Zones.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendation: Recommendation.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Recommendation: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.Recommendation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ssl/recommendation"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.Universal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse
            func update(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.Ssl.Universal.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse
        }
    }
}

extension CloudflareContracts42.Zones.Ssl.Universal.Settings: HTTP.Interface {}

extension CloudflareContracts42.Zones.Ssl.Universal.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ssl/universal/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.Universal.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "ssl/universal/settings"
        HTTP.Body.json(CloudflareContracts42.Zones.Ssl.Universal.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.Ssl.Universal.Settings {
    public enum Request {}
}

extension CloudflareContracts42.Zones.Ssl.Universal.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
