public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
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
    public struct CustomCertificates: CustomCertificates.Interface, Sendable {
        public protocol Interface {
            var prioritize: CloudflareContracts37.Zones.CustomCertificates.Prioritize { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.CustomCertificates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle
            func get(zoneId: String, customCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle
            func update(
                zoneId: String,
                customCertificateId: String,
                _ request: CloudflareContracts37.Zones.CustomCertificates.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle
            func delete(zoneId: String, customCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_certificates"
        HTTP.Query.form(CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "custom_certificates"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomCertificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_certificates"
        \.customCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "custom_certificates"
        \.customCertificateId
        HTTP.Body.json(CloudflareContracts37.Zones.CustomCertificates.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "custom_certificates"
        \.customCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var match: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Match?
        public var status: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Status?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            match: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Match? = nil,
            status: CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.match = match
            self.status = status
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Create.BundleMethod?
        public var customCsrId: String?
        public var deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Create.Deploy?
        public var geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions?
        public var policy: String?
        public var privateKey: String?
        public var type: CloudflareContracts37.Zones.CustomCertificates.Request.Create.TypeValue?

        public init(
            certificate: String,
            bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Create.BundleMethod? = nil,
            customCsrId: String? = nil,
            deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Create.Deploy? = nil,
            geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions? = nil,
            policy: String? = nil,
            privateKey: String? = nil,
            type: CloudflareContracts37.Zones.CustomCertificates.Request.Create.TypeValue? = nil
        ) {
            self.certificate = certificate
            self.bundleMethod = bundleMethod
            self.customCsrId = customCsrId
            self.deploy = deploy
            self.geoRestrictions = geoRestrictions
            self.policy = policy
            self.privateKey = privateKey
            self.type = type
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Update.BundleMethod?
        public var certificate: String?
        public var customCsrId: String?
        public var deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Update.Deploy?
        public var geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions?
        public var policy: String?
        public var privateKey: String?

        public init(
            bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Update.BundleMethod? = nil,
            certificate: String? = nil,
            customCsrId: String? = nil,
            deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Update.Deploy? = nil,
            geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions? = nil,
            policy: String? = nil,
            privateKey: String? = nil
        ) {
            self.bundleMethod = bundleMethod
            self.certificate = certificate
            self.customCsrId = customCsrId
            self.deploy = deploy
            self.geoRestrictions = geoRestrictions
            self.policy = policy
            self.privateKey = privateKey
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case deleted
        case pending
        case initializing
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create.BundleMethod {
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

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create.Deploy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "staging": .staging
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staging: "staging"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "legacy_custom": .legacyCustom
            case "sni_custom": .sniCustom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legacyCustom: "legacy_custom"
        case .sniCustom: "sni_custom"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create {
    public enum Deploy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacyCustom
        case sniCustom
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "certificate": certificate as Any,
                "bundleMethod": bundleMethod as Any,
                "customCsrId": customCsrId as Any,
                "deploy": deploy as Any,
                "geoRestrictions": geoRestrictions as Any,
                "policy": policy as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Update.BundleMethod {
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

extension CloudflareContracts37.Zones.CustomCertificates.Request.Update.Deploy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "staging": .staging
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staging: "staging"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Update {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Update {
    public enum Deploy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staging
        case production
        case other(String)
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bundleMethod": bundleMethod as Any,
                "certificate": certificate as Any,
                "customCsrId": customCsrId as Any,
                "deploy": deploy as Any,
                "geoRestrictions": geoRestrictions as Any,
                "policy": policy as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
