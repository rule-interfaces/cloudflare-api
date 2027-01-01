public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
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

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomCsrs: CustomCsrs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2
            func create(
                accountId: String,
                _ request: CloudflareContracts16.Accounts.CustomCsrs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2
            func get(accountId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2
            func delete(accountId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly
        }
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CustomCsrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_csrs"
        HTTP.Query.form(CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "custom_csrs"
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomCsrs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Order?
        public var direction: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commonName: String
        public var country: String
        public var locality: String
        public var organization: String
        public var sans: [String]
        public var state: String
        public var description: String?
        public var keyType: CloudflareContracts16.Accounts.CustomCsrs.Request.Create.KeyType?
        public var name: String?
        public var organizationalUnit: String?

        public init(
            commonName: String,
            country: String,
            locality: String,
            organization: String,
            sans: [String],
            state: String,
            description: String? = nil,
            keyType: CloudflareContracts16.Accounts.CustomCsrs.Request.Create.KeyType? = nil,
            name: String? = nil,
            organizationalUnit: String? = nil
        ) {
            self.commonName = commonName
            self.country = country
            self.locality = locality
            self.organization = organization
            self.sans = sans
            self.state = state
            self.description = description
            self.keyType = keyType
            self.name = name
            self.organizationalUnit = organizationalUnit
        }
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case accountTag = "account_tag"
        case createdAt = "created_at"
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts16.Accounts.CustomCsrs.Request.Create.KeyType {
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

extension CloudflareContracts16.Accounts.CustomCsrs.Request.Create {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case p256v1
        case other(String)
    }
}
