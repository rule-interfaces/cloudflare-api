public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection
            func create(accountId: String, _ request: CloudflareContracts20.Accounts.Gateway.Certificates.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse
            func get(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse
            func delete(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse
            func activate(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse
            func deactivate(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Certificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        \.certificateId
        "activate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/certificates"
        \.certificateId
        "deactivate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var keyType: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyType?
        public var keyTypeNe: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyTypeNe?

        public init(
            keyType: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyType? = nil,
            keyTypeNe: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyTypeNe? = nil
        ) {
            self.keyType = keyType
            self.keyTypeNe = keyTypeNe
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var region: String?
        public var validityPeriodDays: Int64?

        public init(region: String? = nil, validityPeriodDays: Int64? = nil) {
            self.region = region
            self.validityPeriodDays = validityPeriodDays
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyType {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyTypeNe {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery {
    public enum KeyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rsa
        case ecdsa
        case mldsa
    }
}

extension CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery {
    public enum KeyTypeNe: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rsa
        case ecdsa
        case mldsa
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomCertificate: CustomCertificate.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayCustomCertificateSettings?
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.CustomCertificate: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Configuration.CustomCertificate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/configuration/custom_certificate"
    }
}
