public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_6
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

extension CloudflareContracts43.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddressValidation: AddressValidation.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CloudflareContracts43.Billing.AddressValidation.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAddressValidationResponseSingle
        }
    }
}

extension CloudflareContracts43.Billing.AddressValidation: HTTP.Interface {}

extension CloudflareContracts43.Billing.AddressValidation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/billing/address-validation"
        HTTP.Body.json(CloudflareContracts43.Billing.AddressValidation.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsAddressValidationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsAddressValidationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Billing.AddressValidation {
    public enum Request {}
}

extension CloudflareContracts43.Billing.AddressValidation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var state: String?
        public var zipcode: String?

        public init(address: String? = nil, address2: String? = nil, city: String? = nil, country: String? = nil, state: String? = nil, zipcode: String? = nil) {
            self.address = address
            self.address2 = address2
            self.city = city
            self.country = country
            self.state = state
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts43.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RatePlans: RatePlans.Interface, Sendable {
        public protocol Interface {
            func get(publicKey: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsRatePlanSimpleResponse
        }
    }
}

extension CloudflareContracts43.Billing.RatePlans: HTTP.Interface {}

extension CloudflareContracts43.Billing.RatePlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/billing/rate_plans"
        \.publicKey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsRatePlanSimpleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsRatePlanSimpleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var addressValidation: CloudflareContracts43.Billing.AddressValidation { get }
            var ratePlans: CloudflareContracts43.Billing.RatePlans { get }
        }
    }
}

extension CloudflareContracts43.Billing: HTTP.Interface {}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts43.Certificates.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2
            func create(_ request: CloudflareContracts43.Certificates.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2
            func get(certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2
            func delete(certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateRevokeResponse
        }
    }
}

extension CloudflareContracts43.Certificates: HTTP.Interface {}

extension CloudflareContracts43.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/certificates"
        HTTP.Query.form(CloudflareContracts43.Certificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/certificates"
        HTTP.Body.json(CloudflareContracts43.Certificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/certificates"
        \.certificateId
    }
}

extension CloudflareContracts43.Certificates {
    public enum Request {}
}

extension CloudflareContracts43.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var zoneId: String
        public var page: Int64?
        public var perPage: Int64?

        public init(zoneId: String, page: Int64? = nil, perPage: Int64? = nil) {
            self.zoneId = zoneId
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts43.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var csr: String
        public var hostnames: [String]
        public var requestType: CloudflareContracts43.Certificates.Request.Create.RequestType
        public var requestedValidity: Int64?
        public var zoneId: String?

        public init(csr: String, hostnames: [String], requestType: CloudflareContracts43.Certificates.Request.Create.RequestType, requestedValidity: Int64? = nil, zoneId: String? = nil) {
            self.csr = csr
            self.hostnames = hostnames
            self.requestType = requestType
            self.requestedValidity = requestedValidity
            self.zoneId = zoneId
        }
    }
}

extension CloudflareContracts43.Certificates.Request.Create.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin-rsa": .originRsa
            case "origin-ecc": .originEcc
            case "keyless-certificate": .keylessCertificate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .originRsa: "origin-rsa"
        case .originEcc: "origin-ecc"
        case .keylessCertificate: "keyless-certificate"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Certificates.Request.Create {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case originRsa
        case originEcc
        case keylessCertificate
        case other(String)
    }
}

extension CloudflareContracts43.Cws.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apis: Apis.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts43.Cws.Categories.Apis.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryName
        }
    }
}

extension CloudflareContracts43.Cws.Categories.Apis: HTTP.Interface {}

extension CloudflareContracts43.Cws.Categories.Apis.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/cws/categories/apis"
        HTTP.Query.form(CloudflareContracts43.Cws.Categories.Apis.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseCategoryName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseCategoryName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Cws.Categories.Apis {
    public enum Request {}
}

extension CloudflareContracts43.Cws.Categories.Apis.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var application: String?
        public var name: String?
        public var variants: Bool?

        public init(cursor: String? = nil, perPage: Int64? = nil, application: String? = nil, name: String? = nil, variants: Bool? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.application = application
            self.name = name
            self.variants = variants
        }
    }
}
