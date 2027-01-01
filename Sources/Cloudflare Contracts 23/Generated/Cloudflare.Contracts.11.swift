public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MtlsCertificates: MtlsCertificates.Interface, Sendable {
        public protocol Interface {
            var associations: CloudflareContracts23.Accounts.MtlsCertificates.Associations { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5
            func create(
                accountId: String,
                _ request: CloudflareContracts23.Accounts.MtlsCertificates.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost
            func get(accountId: String, mtlsCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5
            func delete(accountId: String, mtlsCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5
        }
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates: HTTP.Interface {}

extension CloudflareContracts23.Accounts.MtlsCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mtls_certificates"
        HTTP.Query.form(CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "mtls_certificates"
        HTTP.Body.json(CloudflareContracts23.Accounts.MtlsCertificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mtls_certificates"
        \.mtlsCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "mtls_certificates"
        \.mtlsCertificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var type: Cloudflare.Joined<CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery.TypeValue>?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            type: Cloudflare.Joined<CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery.TypeValue>? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
            self.type = type
        }
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ca: Bool
        public var certificates: String
        public var geoKeyPolicy: Cloudflare.TlsCertificatesAndHostnamesGeoKeyPolicy?
        public var name: String?
        public var privateKey: String?

        public init(ca: Bool, certificates: String, geoKeyPolicy: Cloudflare.TlsCertificatesAndHostnamesGeoKeyPolicy? = nil, name: String? = nil, privateKey: String? = nil) {
            self.ca = ca
            self.certificates = certificates
            self.geoKeyPolicy = geoKeyPolicy
            self.name = name
            self.privateKey = privateKey
        }
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case gatewayManaged = "gateway_managed"
        case accessManaged = "access_managed"
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ca": ca as Any,
                "certificates": certificates as Any,
                "geoKeyPolicy": geoKeyPolicy as Any,
                "name": name as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts23.Accounts.Networkquality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualitySettingsSuccess
            func replace(
                accountId: String,
                _ request: CloudflareContracts23.Accounts.Networkquality.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualitySettingsSuccess
        }
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Settings: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Networkquality.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "networkquality/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.NetworkqualitySettingsSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.NetworkqualitySettingsSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "networkquality/settings"
        HTTP.Body.json(CloudflareContracts23.Accounts.Networkquality.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.NetworkqualitySettingsSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.NetworkqualitySettingsSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Settings {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Networkquality.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts23.Accounts.Networkquality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.Networkquality.Token.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualityTokenSuccess
        }
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Token: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Networkquality.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "networkquality/token"
        HTTP.Body.json(CloudflareContracts23.Accounts.Networkquality.Token.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.NetworkqualityTokenSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.NetworkqualityTokenSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Token {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Networkquality.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bytes: Int64
        public var eyeballId: String
        public var sourceIps: [CloudflareContracts23.Accounts.Networkquality.Token.Request.Create.SourceIps]?

        public init(bytes: Int64, eyeballId: String, sourceIps: [CloudflareContracts23.Accounts.Networkquality.Token.Request.Create.SourceIps]? = nil) {
            self.bytes = bytes
            self.eyeballId = eyeballId
            self.sourceIps = sourceIps
        }
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Token.Request.Create.SourceIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4Cidr(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6Cidr(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .ipv4Cidr(let value): try String.coder.json(value)
                case .ipv6Cidr(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts23.Accounts.Networkquality.Token.Request.Create {
    public enum SourceIps: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case ipv4Cidr(String)
        indirect case ipv6Cidr(String)
        case other(JSON)
    }
}
