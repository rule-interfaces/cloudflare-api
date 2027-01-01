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
    public struct CfInterconnects: CfInterconnects.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse
            func replace(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdHeaders,
                _ request: JSON
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse
            func get(
                accountId: String,
                cfInterconnectId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdCfInterconnectIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelSingleResponse
            func replace(
                accountId: String,
                cfInterconnectId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectIdHeaders,
                _ request: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicComponentsSchemasTunnelModifiedResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf_interconnects"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicComponentsSchemasTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/cf_interconnects"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdHeaders.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicComponentsSchemasModifiedTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdCfInterconnectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf_interconnects"
        \.cfInterconnectId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdCfInterconnectIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicComponentsSchemasTunnelSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicComponentsSchemasTunnelSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdCfInterconnectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/cf_interconnects"
        \.cfInterconnectId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectIdHeaders.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicComponentsSchemasTunnelModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request {
    public struct GetAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request {
    public struct ReplaceAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request {
    public struct GetAccountIdCfInterconnectIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request {
    public struct ReplaceAccountIdCfInterconnectIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdCfInterconnectId: Hashable, Sendable, JSON.Coded {
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicInterconnectBgpConfig?
        public var description: String?
        public var gre: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId.Gre?
        public var healthCheck: Cloudflare.MagicInterconnectHealthCheck?
        public var interfaceAddress: String?
        public var interfaceAddress6: String?
        public var mtu: Int64?
        public var name: String?

        public init(
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicInterconnectBgpConfig? = nil,
            description: String? = nil,
            gre: CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId.Gre? = nil,
            healthCheck: Cloudflare.MagicInterconnectHealthCheck? = nil,
            interfaceAddress: String? = nil,
            interfaceAddress6: String? = nil,
            mtu: Int64? = nil,
            name: String? = nil
        ) {
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.description = description
            self.gre = gre
            self.healthCheck = healthCheck
            self.interfaceAddress = interfaceAddress
            self.interfaceAddress6 = interfaceAddress6
            self.mtu = mtu
            self.name = name
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdCfInterconnectIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.GetAccountIdCfInterconnectIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.CfInterconnects.Request.ReplaceAccountIdCfInterconnectId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gre: Hashable, Sendable, JSON.Coded {
        public var cloudflareEndpoint: String?

        public init(cloudflareEndpoint: String? = nil) {
            self.cloudflareEndpoint = cloudflareEndpoint
        }
    }
}
