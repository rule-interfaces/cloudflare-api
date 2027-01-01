public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_5
import Coder_Macros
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

extension CloudflareContracts37.Zones.CustomHostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificatePack: CertificatePack.Interface, Sendable {
        public protocol Interface {
            var certificates: CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates { get }
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.CertificatePack: HTTP.Interface {}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomHostnames: CustomHostnames.Interface, Sendable {
        public protocol Interface {
            var fallbackOrigin: CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin { get }
            var quota: CloudflareContracts37.Zones.CustomHostnames.Quota { get }
            var certificatePack: CloudflareContracts37.Zones.CustomHostnames.CertificatePack { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.CustomHostnames.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle
            func get(zoneId: String, customHostnameId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle
            func update(
                zoneId: String,
                customHostnameId: String,
                _ request: CloudflareContracts37.Zones.CustomHostnames.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle
            func delete(zoneId: String, customHostnameId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomHostnameForAZoneDeleteCustomHostnameAndAnyIssuedSslCertificatesReply
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomHostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        HTTP.Query.form(CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomHostnames.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/custom_hostnames/fallback_origin", "client/v4/zones/{}/custom_hostnames/quota")
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        \.customHostnameId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        \.customHostnameId
        HTTP.Body.json(CloudflareContracts37.Zones.CustomHostnames.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/zones/{}/custom_hostnames/fallback_origin")
        "client/v4/zones"
        \.zoneId
        "custom_hostnames"
        \.customHostnameId
    }
}

extension CloudflareContracts37.Zones.CustomHostnames {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomHostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var hostname: String?
        @Named("hostname.exact")
        public var hostnameExact: String?
        @Named("hostname.startsWith")
        public var hostnameStartsWith: String?
        @Named("hostname.contain")
        public var hostnameContain: String?
        public var id: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Order?
        public var direction: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Direction?
        public var sslStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.SslStatus?
        public var hostnameStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.HostnameStatus?
        public var certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.CertificateAuthority?
        public var wildcard: Bool?
        public var customOriginServer: String?
        public var ssl: Int64?

        public init(
            hostname: String? = nil,
            hostnameExact: String? = nil,
            hostnameStartsWith: String? = nil,
            hostnameContain: String? = nil,
            id: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Direction? = nil,
            sslStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.SslStatus? = nil,
            hostnameStatus: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.HostnameStatus? = nil,
            certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.CertificateAuthority? = nil,
            wildcard: Bool? = nil,
            customOriginServer: String? = nil,
            ssl: Int64? = nil
        ) {
            self.hostname = hostname
            self.hostnameExact = hostnameExact
            self.hostnameStartsWith = hostnameStartsWith
            self.hostnameContain = hostnameContain
            self.id = id
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.sslStatus = sslStatus
            self.hostnameStatus = hostnameStatus
            self.certificateAuthority = certificateAuthority
            self.wildcard = wildcard
            self.customOriginServer = customOriginServer
            self.ssl = ssl
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var customMetadata: [String: String]?
        public var customOriginServer: String?
        public var customOriginSni: String?
        public var ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl?

        public init(
            hostname: String,
            customMetadata: [String: String]? = nil,
            customOriginServer: String? = nil,
            customOriginSni: String? = nil,
            ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl? = nil
        ) {
            self.hostname = hostname
            self.customMetadata = customMetadata
            self.customOriginServer = customOriginServer
            self.customOriginSni = customOriginSni
            self.ssl = ssl
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customMetadata: [String: String]?
        public var customOriginServer: String?
        public var customOriginSni: String?
        public var ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl?

        public init(
            customMetadata: [String: String]? = nil,
            customOriginServer: String? = nil,
            customOriginSni: String? = nil,
            ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl? = nil
        ) {
            self.customMetadata = customMetadata
            self.customOriginServer = customOriginServer
            self.customOriginSni = customOriginSni
            self.ssl = ssl
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.SslStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.HostnameStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery.CertificateAuthority {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ssl
        case sslStatus = "ssl_status"
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery {
    public enum SslStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initializing
        case pendingValidation = "pending_validation"
        case deleted
        case pendingIssuance = "pending_issuance"
        case pendingDeployment = "pending_deployment"
        case pendingDeletion = "pending_deletion"
        case pendingExpiration = "pending_expiration"
        case expired
        case active
        case initializingTimedOut = "initializing_timed_out"
        case validationTimedOut = "validation_timed_out"
        case issuanceTimedOut = "issuance_timed_out"
        case deploymentTimedOut = "deployment_timed_out"
        case deletionTimedOut = "deletion_timed_out"
        case pendingCleanup = "pending_cleanup"
        case stagingDeployment = "staging_deployment"
        case stagingActive = "staging_active"
        case deactivating
        case inactive
        case backupIssued = "backup_issued"
        case holdingDeployment = "holding_deployment"
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery {
    public enum HostnameStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case pending
        case activeRedeploying = "active_redeploying"
        case moved
        case pendingDeletion = "pending_deletion"
        case deleted
        case pendingBlocked = "pending_blocked"
        case pendingMigration = "pending_migration"
        case pendingProvisioned = "pending_provisioned"
        case testPending = "test_pending"
        case testActive = "test_active"
        case testActiveApex = "test_active_apex"
        case testBlocked = "test_blocked"
        case testFailed = "test_failed"
        case provisioned
        case blocked
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.ListQuery {
    public enum CertificateAuthority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case google
        case letsEncrypt = "lets_encrypt"
        case sslCom = "ssl_com"
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.BundleMethod {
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

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digicert": .digicert
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digicert: "digicert"
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digicert
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case txt
        case email
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bundleMethod": bundleMethod as Any,
                "certificateAuthority": certificateAuthority as Any,
                "cloudflareBranding": cloudflareBranding as Any,
                "customCertBundle": customCertBundle as Any,
                "customCertificate": customCertificate as Any,
                "customCsrId": customCsrId as Any,
                "customKey": customKey.map { _ in "hidden" } as Any,
                "method": method as Any,
                "settings": settings as Any,
                "type": type as Any,
                "wildcard": wildcard as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssl: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.BundleMethod?
        public var certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.CertificateAuthority?
        public var cloudflareBranding: Bool?
        public var customCertBundle: [Cloudflare.TlsCertificatesAndHostnamesCustomCertAndKey]?
        public var customCertificate: String?
        public var customCsrId: String?
        public var customKey: String?
        public var method: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.Method?
        public var settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings?
        public var type: String?
        public var wildcard: Bool?

        public init(
            bundleMethod: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.BundleMethod? = nil,
            certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.CertificateAuthority? = nil,
            cloudflareBranding: Bool? = nil,
            customCertBundle: [Cloudflare.TlsCertificatesAndHostnamesCustomCertAndKey]? = nil,
            customCertificate: String? = nil,
            customCsrId: String? = nil,
            customKey: String? = nil,
            method: CloudflareContracts37.Zones.CustomHostnames.Request.Create.Ssl.Method? = nil,
            settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings? = nil,
            type: String? = nil,
            wildcard: Bool? = nil
        ) {
            self.bundleMethod = bundleMethod
            self.certificateAuthority = certificateAuthority
            self.cloudflareBranding = cloudflareBranding
            self.customCertBundle = customCertBundle
            self.customCertificate = customCertificate
            self.customCsrId = customCsrId
            self.customKey = customKey
            self.method = method
            self.settings = settings
            self.type = type
            self.wildcard = wildcard
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.BundleMethod {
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

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digicert": .digicert
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digicert: "digicert"
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digicert
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case txt
        case email
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bundleMethod": bundleMethod as Any,
                "certificateAuthority": certificateAuthority as Any,
                "cloudflareBranding": cloudflareBranding as Any,
                "customCertBundle": customCertBundle as Any,
                "customCertificate": customCertificate as Any,
                "customCsrId": customCsrId as Any,
                "customKey": customKey.map { _ in "hidden" } as Any,
                "method": method as Any,
                "settings": settings as Any,
                "type": type as Any,
                "wildcard": wildcard as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts37.Zones.CustomHostnames.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssl: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.BundleMethod?
        public var certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.CertificateAuthority?
        public var cloudflareBranding: Bool?
        public var customCertBundle: [Cloudflare.TlsCertificatesAndHostnamesCustomCertAndKey]?
        public var customCertificate: String?
        public var customCsrId: String?
        public var customKey: String?
        public var method: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.Method?
        public var settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings?
        public var type: String?
        public var wildcard: Bool?

        public init(
            bundleMethod: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.BundleMethod? = nil,
            certificateAuthority: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.CertificateAuthority? = nil,
            cloudflareBranding: Bool? = nil,
            customCertBundle: [Cloudflare.TlsCertificatesAndHostnamesCustomCertAndKey]? = nil,
            customCertificate: String? = nil,
            customCsrId: String? = nil,
            customKey: String? = nil,
            method: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl.Method? = nil,
            settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings? = nil,
            type: String? = nil,
            wildcard: Bool? = nil
        ) {
            self.bundleMethod = bundleMethod
            self.certificateAuthority = certificateAuthority
            self.cloudflareBranding = cloudflareBranding
            self.customCertBundle = customCertBundle
            self.customCertificate = customCertificate
            self.customCsrId = customCsrId
            self.customKey = customKey
            self.method = method
            self.settings = settings
            self.type = type
            self.wildcard = wildcard
        }
    }
}
