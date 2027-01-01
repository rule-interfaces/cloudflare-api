public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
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
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var references: CloudflareContracts20.Accounts.Gateway.Profiles.References { get }
            func list(accountId: String, _ query: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection11
            func create(accountId: String, _ request: CloudflareContracts20.Accounts.Gateway.Profiles.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8
            func get(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8
            func replace(
                accountId: String,
                profileId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Profiles.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8
            func delete(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Profiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection11.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection11.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Profiles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        \.profileId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Profiles.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: [String]?
        public var search: String?
        public var orderBy: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.Direction?

        public init(
            filter: [String]? = nil,
            search: String? = nil,
            orderBy: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.Direction? = nil
        ) {
            self.filter = filter
            self.search = search
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String
        public var description: String?

        public init(expression: String, name: String, description: String? = nil) {
            self.expression = expression
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String
        public var description: String?

        public init(expression: String, name: String, description: String? = nil) {
            self.expression = expression
            self.name = name
            self.description = description
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProxyEndpoints: ProxyEndpoints.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection9
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5
            func get(accountId: String, proxyEndpointId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5
            func update(
                accountId: String,
                proxyEndpointId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5
            func delete(accountId: String, proxyEndpointId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/proxy_endpoints"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection9.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection9.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/proxy_endpoints"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/proxy_endpoints"
        \.proxyEndpointId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "gateway/proxy_endpoints"
        \.proxyEndpointId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse5.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse5.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/proxy_endpoints"
        \.proxyEndpointId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: [String]?
        public var search: String?
        public var orderBy: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.OrderBy?
        public var direction: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.Direction?

        public init(
            filter: [String]? = nil,
            search: String? = nil,
            orderBy: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.OrderBy? = nil,
            direction: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.Direction? = nil
        ) {
            self.filter = filter
            self.search = search
            self.orderBy = orderBy
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var kind: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create.Kind?

        public init(name: String, kind: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create.Kind? = nil) {
            self.name = name
            self.kind = kind
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ips: [String]?
        public var name: String?

        public init(ips: [String]? = nil, name: String? = nil) {
            self.ips = ips
            self.name = name
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "identity": .identity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .identity: "identity"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case identity
        case other(String)
    }
}
