public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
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

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Psk: Psk.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.CreateQuery,
                _ request: CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicIpsecTunnelsPskResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/ipsec_tunnels/psk"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicIpsecTunnelsPskResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicIpsecTunnelsPskResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var validateOnly: Bool?

        public init(validateOnly: Bool? = nil) {
            self.validateOnly = validateOnly
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var psks: [Cloudflare.MagicIpsecTunnelPskEntry]

        public init(psks: [Cloudflare.MagicIpsecTunnelPskEntry]) {
            self.psks = psks
        }
    }
}
