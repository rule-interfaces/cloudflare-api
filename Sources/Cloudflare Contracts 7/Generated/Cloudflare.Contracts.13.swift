public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GreTunnels: GreTunnels.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelsCollectionResponse
            func create(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.CreateHeaders,
                _ request: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicCreateGreTunnelResponse
            func replace(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdHeaders,
                _ request: JSON
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicModifiedTunnelsCollectionResponse
            func get(
                accountId: String,
                greTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdGreTunnelIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelSingleResponse
            func replace(
                accountId: String,
                greTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelIdHeaders,
                _ request: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelId
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelModifiedResponse
            func delete(
                accountId: String,
                greTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.GreTunnels.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicTunnelDeletedResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCreateGreTunnelResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCreateGreTunnelResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdHeaders.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicModifiedTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicModifiedTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdGreTunnelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        \.greTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdGreTunnelIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTunnelSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTunnelSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdGreTunnelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        \.greTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelIdHeaders.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTunnelModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTunnelModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/gre_tunnels"
        \.greTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.GreTunnels.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicTunnelDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicTunnelDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct GetAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cloudflareGreEndpoint: String
        public var customerGreEndpoint: String
        public var interfaceAddress: String
        public var name: String
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicBgpConfig?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var mtu: Int64?
        public var ttl: Int64?

        public init(
            cloudflareGreEndpoint: String,
            customerGreEndpoint: String,
            interfaceAddress: String,
            name: String,
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicBgpConfig? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            mtu: Int64? = nil,
            ttl: Int64? = nil
        ) {
            self.cloudflareGreEndpoint = cloudflareGreEndpoint
            self.customerGreEndpoint = customerGreEndpoint
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.mtu = mtu
            self.ttl = ttl
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct ReplaceAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct GetAccountIdGreTunnelIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct ReplaceAccountIdGreTunnelIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdGreTunnelId: Hashable, Sendable, JSON.Coded {
        public var cloudflareGreEndpoint: String
        public var customerGreEndpoint: String
        public var interfaceAddress: String
        public var name: String
        public var automaticReturnRouting: Bool?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var mtu: Int64?
        public var ttl: Int64?

        public init(
            cloudflareGreEndpoint: String,
            customerGreEndpoint: String,
            interfaceAddress: String,
            name: String,
            automaticReturnRouting: Bool? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            mtu: Int64? = nil,
            ttl: Int64? = nil
        ) {
            self.cloudflareGreEndpoint = cloudflareGreEndpoint
            self.customerGreEndpoint = customerGreEndpoint
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.automaticReturnRouting = automaticReturnRouting
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.mtu = mtu
            self.ttl = ttl
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.CreateHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdGreTunnelIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.GetAccountIdGreTunnelIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.ReplaceAccountIdGreTunnelIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.DeleteHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.GreTunnels.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}
