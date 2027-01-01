public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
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

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ip: Ip.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.Intel.Ip.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IntelSchemasResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Ip: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Ip.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/ip"
        HTTP.Query.form(CloudflareContracts21.Accounts.Intel.Ip.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSchemasResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSchemasResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Ip {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Ip.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ipv4: String?
        public var ipv6: String?

        public init(ipv4: String? = nil, ipv6: String? = nil) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpLists: IpLists.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelComponentsSchemasResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IpLists: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IpLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/ip-lists"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelComponentsSchemasResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelComponentsSchemasResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Miscategorization: Miscategorization.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IntelApiResponseSingle
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Miscategorization: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Miscategorization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "intel/miscategorization"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.Miscategorization {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.Miscategorization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contentAdds: [Int64]?
        public var contentRemoves: [Int64]?
        public var indicatorType: CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create.IndicatorType?
        public var ip: String?
        public var securityAdds: [Int64]?
        public var securityRemoves: [Int64]?
        public var url: String?

        public init(
            contentAdds: [Int64]? = nil,
            contentRemoves: [Int64]? = nil,
            indicatorType: CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create.IndicatorType? = nil,
            ip: String? = nil,
            securityAdds: [Int64]? = nil,
            securityRemoves: [Int64]? = nil,
            url: String? = nil
        ) {
            self.contentAdds = contentAdds
            self.contentRemoves = contentRemoves
            self.indicatorType = indicatorType
            self.ip = ip
            self.securityAdds = securityAdds
            self.securityRemoves = securityRemoves
            self.url = url
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create.IndicatorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "domain": .domain
            case "ipv4": .ipv4
            case "ipv6": .ipv6
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .domain: "domain"
        case .ipv4: "ipv4"
        case .ipv6: "ipv6"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create {
    public enum IndicatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domain
        case ipv4
        case ipv6
        case url
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingresses: Ingresses.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, sinkholeId: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressCollectionResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Ingresses: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.Sinkholes.Ingresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/sinkholes"
        \.sinkholeId
        "ingresses"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IntelSinkholesIngressCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IntelSinkholesIngressCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
