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
    public struct IpsecTunnels: IpsecTunnels.Interface, Sendable {
        public protocol Interface {
            var psk: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk { get }
            func get(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelsCollectionResponse
            func create(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.CreateHeaders,
                _ request: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasCreateIpsecTunnelResponse
            func replace(
                accountId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdHeaders,
                _ request: JSON
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse
            func get(
                accountId: String,
                ipsecTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdIpsecTunnelIdHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelSingleResponse
            func replace(
                accountId: String,
                ipsecTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelIdHeaders,
                _ request: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelId
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelModifiedResponse
            func delete(
                accountId: String,
                ipsecTunnelId: String,
                _ headers: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicSchemasTunnelDeletedResponse
            func pskGenerate(accountId: String, ipsecTunnelId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicPskGenerationResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasCreateIpsecTunnelResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasCreateIpsecTunnelResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdHeaders.self)
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasModifiedTunnelsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdIpsecTunnelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        \.ipsecTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdIpsecTunnelIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasTunnelSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasTunnelSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdIpsecTunnelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        \.ipsecTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelIdHeaders.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasTunnelModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasTunnelModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        \.ipsecTunnelId
        HTTP.Header.record(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicSchemasTunnelDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicSchemasTunnelDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.PskGenerate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels"
        \.ipsecTunnelId
        "psk_generate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicPskGenerationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicPskGenerationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct GetAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cloudflareEndpoint: String
        public var interfaceAddress: String
        public var name: String
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicBgpConfig?
        public var customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities?
        public var customerEndpoint: String?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var psk: String?
        public var replayProtection: Bool?

        public init(
            cloudflareEndpoint: String,
            interfaceAddress: String,
            name: String,
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicBgpConfig? = nil,
            customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities? = nil,
            customerEndpoint: String? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            psk: String? = nil,
            replayProtection: Bool? = nil
        ) {
            self.cloudflareEndpoint = cloudflareEndpoint
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.customRemoteIdentities = customRemoteIdentities
            self.customerEndpoint = customerEndpoint
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.psk = psk
            self.replayProtection = replayProtection
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct ReplaceAccountIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct GetAccountIdIpsecTunnelIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct ReplaceAccountIdIpsecTunnelIdHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdIpsecTunnelId: Hashable, Sendable, JSON.Coded {
        public var cloudflareEndpoint: String
        public var interfaceAddress: String
        public var name: String
        public var automaticReturnRouting: Bool?
        public var bgp: Cloudflare.MagicBgpConfig?
        public var customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities?
        public var customerEndpoint: String?
        public var description: String?
        public var healthCheck: Cloudflare.MagicTunnelHealthCheck?
        public var interfaceAddress6: String?
        public var psk: String?
        public var replayProtection: Bool?

        public init(
            cloudflareEndpoint: String,
            interfaceAddress: String,
            name: String,
            automaticReturnRouting: Bool? = nil,
            bgp: Cloudflare.MagicBgpConfig? = nil,
            customRemoteIdentities: Cloudflare.MagicCustomRemoteIdentities? = nil,
            customerEndpoint: String? = nil,
            description: String? = nil,
            healthCheck: Cloudflare.MagicTunnelHealthCheck? = nil,
            interfaceAddress6: String? = nil,
            psk: String? = nil,
            replayProtection: Bool? = nil
        ) {
            self.cloudflareEndpoint = cloudflareEndpoint
            self.interfaceAddress = interfaceAddress
            self.name = name
            self.automaticReturnRouting = automaticReturnRouting
            self.bgp = bgp
            self.customRemoteIdentities = customRemoteIdentities
            self.customerEndpoint = customerEndpoint
            self.description = description
            self.healthCheck = healthCheck
            self.interfaceAddress6 = interfaceAddress6
            self.psk = psk
            self.replayProtection = replayProtection
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.CreateHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cloudflareEndpoint": cloudflareEndpoint as Any,
                "interfaceAddress": interfaceAddress as Any,
                "name": name as Any,
                "automaticReturnRouting": automaticReturnRouting as Any,
                "bgp": bgp as Any,
                "customRemoteIdentities": customRemoteIdentities as Any,
                "customerEndpoint": customerEndpoint as Any,
                "description": description as Any,
                "healthCheck": healthCheck as Any,
                "interfaceAddress6": interfaceAddress6 as Any,
                "psk": psk.map { _ in "hidden" } as Any,
                "replayProtection": replayProtection as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdIpsecTunnelIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.GetAccountIdIpsecTunnelIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelIdHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.ReplaceAccountIdIpsecTunnelId: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cloudflareEndpoint": cloudflareEndpoint as Any,
                "interfaceAddress": interfaceAddress as Any,
                "name": name as Any,
                "automaticReturnRouting": automaticReturnRouting as Any,
                "bgp": bgp as Any,
                "customRemoteIdentities": customRemoteIdentities as Any,
                "customerEndpoint": customerEndpoint as Any,
                "description": description as Any,
                "healthCheck": healthCheck as Any,
                "interfaceAddress6": interfaceAddress6 as Any,
                "psk": psk.map { _ in "hidden" } as Any,
                "replayProtection": replayProtection as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.DeleteHeaders {
    public static var names: [String] { ["x-magic-new-hc-target"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMagicNewHcTarget: values.xMagicNewHcTarget)
    }

    public var values: Values { .init(xMagicNewHcTarget: xMagicNewHcTarget) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-magic-new-hc-target")
        public var xMagicNewHcTarget: Bool?

        public init(xMagicNewHcTarget: Bool? = nil) {
            self.xMagicNewHcTarget = xMagicNewHcTarget
        }
    }
}
